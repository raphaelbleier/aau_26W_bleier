import itertools
import re
import sys
from dataclasses import dataclass
from pathlib import Path

import clingo


ENCODING = Path(__file__).with_name('encoding.lp')
Coord = tuple[int, int]
BONUS = {'cherry': 3, 'golden_apple': 10, 'bees': -5}


@dataclass
class Board:
    horse: Coord
    budget: int
    grass: set[Coord]
    wallable: set[Coord]
    edge: set[Coord]
    neighbours: dict[Coord, set[Coord]]
    value: dict[Coord, int]


def board_from_facts(source: str) -> Board:
    # Die Faktendateien hier verwenden nur Intervalle oder einzelne Zahlen.
    axes = {'row': set(), 'col': set()}
    points = {'water': set(), 'horse': set(), **{name: set() for name in BONUS}}
    portals = {}
    budgets = []
    source = re.sub(r'%[^\n]*', '', source)
    cursor = 0
    for term in re.finditer(r'([a-z_]+)\(([^()]*)\)\s*\.', source):
        if source[cursor:term.start()].strip():
            raise ValueError('Nur Instanzfakten werden unterstützt')
        cursor = term.end()
        name, args = term.groups()
        fields = [arg.strip() for arg in args.split(',')]
        if name in axes and len(fields) == 1:
            first, _, last = fields[0].partition('..')
            axes[name].update(range(int(first), int(last or first) + 1))
        elif name == 'walls' and len(fields) == 1:
            budgets.append(int(fields[0]))
        elif name == 'portal' and len(fields) == 3:
            portals.setdefault(fields[2], set()).add((int(fields[0]), int(fields[1])))
        elif name in points and len(fields) == 2:
            points[name].add(tuple(map(int, fields)))
        else:
            raise ValueError(f'Unbekannter Instanzfakt: {term[0]}')
    if source[cursor:].strip() or len(budgets) != 1 or len(points['horse']) != 1:
        raise ValueError('Genau ein Pferd und ein Mauerlimit sind nötig')
    cells = set(itertools.product(axes['row'], axes['col']))
    grass = cells - points['water']
    horse, = points['horse']
    special = set().union(*(points[name] for name in BONUS), {horse}, *portals.values())
    if not special <= grass or budgets[0] < 0:
        raise ValueError('Ungültiges Sonderfeld oder Mauerlimit')
    neighbours, edge = {}, set()
    for r, c in grass:
        near = {(r + 1, c), (r - 1, c), (r, c + 1), (r, c - 1)}
        neighbours[r, c] = near & grass
        if near - cells:
            edge.add((r, c))
    for pair in portals.values():
        for p in pair:
            neighbours[p].update(pair - {p})
    value = {p: 1 + sum(BONUS[t] for t in BONUS if p in points[t]) for p in grass}
    return Board(horse, budgets[0], grass, grass - special, edge, neighbours, value)


def flood(start, neighbours, blocked):
    seen, todo = {start}, [start]
    while todo:
        fresh = neighbours[todo.pop()] - blocked - seen
        seen.update(fresh)
        todo.extend(fresh)
    return seen


def score(board, walls):
    if not walls <= board.wallable or len(walls) > board.budget:
        raise ValueError('Unzulässige Mauerpositionen oder zu viele Mauern')
    inside = flood(board.horse, board.neighbours, walls)
    if inside & board.edge:
        return None
    return sum(board.value[p] for p in inside)


def brute_force(board):
    best = None
    for count in range(board.budget + 1):
        for walls in itertools.combinations(board.wallable, count):
            value = score(board, set(walls))
            if value is not None and (best is None or value > best):
                best = value
    return best


def solve(source, board):
    control = clingo.Control(['--opt-mode=opt', '-t', '4'])
    control.load(str(ENCODING))
    control.add('base', [], source)
    control.ground([('base', [])])
    best = None

    def check_model(model):
        nonlocal best
        walls = set()
        for atom in model.symbols(shown=True):
            if not atom.match('wall', 2):
                raise AssertionError(f'Unerwartete Ausgabe: {atom}')
            walls.add(tuple(arg.number for arg in atom.arguments))
        best = score(board, walls)
        if best is None or model.cost != [-best]:
            raise AssertionError(f'Falscher clingo-Zielwert: {model.cost}, Python: {best}')

    result = control.solve(on_model=check_model)
    if not result.exhausted or (best is None) != result.unsatisfiable:
        raise AssertionError(f'Optimierung nicht abgeschlossen: {result}')
    return best


def grid(rows, budget):
    facts = [f'row(1..{len(rows)}). col(1..{len(rows[0])}). walls({budget}).']
    types = {'~': 'water', 'H': 'horse', 'C': 'cherry', 'G': 'golden_apple', 'B': 'bees'}
    for r, line in enumerate(rows, 1):
        for c, char in enumerate(line, 1):
            if char in types:
                facts.append(f'{types[char]}({r},{c}).')
            elif char.islower():
                facts.append(f'portal({r},{c},{char}).')
    return '\n'.join(facts)


EXPECTED = dict(zip(
    [f'instance{kind}-{i:02}.lp' for kind in ('', '-with-items') for i in range(1, 6)],
    [96, 25, 80, 48, 55, 34, 64, 36, 36, 96],
))


def main(paths):
    cases = [
        ('Wasser und abgetrennte Wiese', ['~~~~~~~', '~H~GGG~', '~~~~~~~'], 0, 1),
        ('Rand offen ohne Budget', ['~~~', '~H.', '~~~'], 0, None),
        ('Mauer am Rand', ['~~~', '~H.', '~~~'], 1, 1),
        ('Nur diagonal frei', ['.~~', '~H~', '~~~'], 0, 1),
        ('Mehrfachbonus und Startfeld', ['~~~~~~', '~HCCG~', '~~~~~~'], 3, 20),
        ('Bienen mit negativem Gesamtscore', ['~~~~', '~HB~', '~~~~'], 1, -3),
        ('Bienen über Zwischenfeld aussperren', ['~~~~~', '~H.B~', '~~~~~'], 1, 1),
        ('Portal in getrennte Wiese', ['~~~~~~~~', '~Ha~aG~~', '~~~~~~~~'], 1, 14),
        ('Portal kann nicht zugemauert werden', ['~~a~~', '~Ha~~', '~~~~~'], 1, None),
        ('Fremde Portalfarbe führt nicht zum Rand', ['~~~~b', '~Ha~~', '~~~~~'], 0, 2),
    ]
    for name, tiles, budget, expected in cases:
        source = grid(tiles, budget)
        board = board_from_facts(source)
        exhaustive = brute_force(board)
        actual = solve(source, board)
        if actual != expected or exhaustive != expected:
            raise AssertionError(f'{name}: clingo={actual}, Python={exhaustive}, Soll={expected}')
        print(f'{name}: {actual}')
    for path in map(Path, paths):
        source = path.read_text(encoding='utf-8')
        actual = solve(source, board_from_facts(source))
        if path.name in EXPECTED and actual != EXPECTED[path.name]:
            raise AssertionError(f'{path.name}: {actual}, Soll={EXPECTED[path.name]}')
        print(f'{path.name}: {actual}')


if __name__ == '__main__':
    main(sys.argv[1:])
