#!/usr/bin/env python3
"""Replay the complete common-group three-clique census, plus positive control."""
import itertools
import json
from pathlib import Path
import re
import subprocess
import tempfile

COUNTS = {
    '2': (13, 0), '3': (33, 0), '4': (115, 0), '2,2': (183, 21),
    '5': (273, 11), '6': (1443, 99), 'D3': (8625, 216), '7': (4161, 111),
    '8': (23905, 1200), '4,2': (32721, 3488), '2,2,2': (49635, 10668),
    'D4': (241878, 5635), 'Dic2': (179676, 1518), '9': (109681, 2853),
    '3,3': (132993, 4707), '10': (635473, 28512), 'D5': (7433097, 92307),
    '11': (3339633, 49245), '12': (21868353, 739136), '6,2': (23783763, 1921483),
    'D6': (299630211, 4090440), 'A4': (278097553, 1046479),
    'Dic3': (257367711, 682012),
}

def check(ok, msg):
    if not ok:
        raise RuntimeError(msg)

def bits(mask):
    while mask:
        b = mask & -mask
        yield b.bit_length() - 1
        mask ^= b

def verify_positive(path):
    d = json.loads(path.read_text())
    n = d['order']
    check(n == 39 and d['group_factors'] == [13], 'positive control group')
    A, B, C = d['relations']
    check((A, B, C) == (83, 101, 83), 'positive control relation')
    N = d['adjacency_closed']
    check(len(N) == n and d['clique_parts'] == [i//13 for i in range(n)], 'graph shape')
    for i in range(n):
        for j in range(n):
            c, x = divmod(i, 13)
            e, y = divmod(j, 13)
            if c == e:
                expected = True
            elif c < e:
                R = {(0, 1): A, (0, 2): B, (1, 2): C}[c, e]
                expected = bool(R >> ((y-x) % 13) & 1)
            else:
                R = {(0, 1): A, (0, 2): B, (1, 2): C}[e, c]
                expected = bool(R >> ((x-y) % 13) & 1)
            check(bool(N[i] >> j & 1) == expected, 'adjacency formula')
    full = (1 << n)-1
    check(all(0 <= v <= full for v in N), 'graph mask')
    reached = 1
    while True:
        new = 0
        for i in bits(reached):
            new |= N[i]
        if new == reached:
            break
        reached = new
    check(reached == full, 'connected')
    pairs = list(itertools.combinations_with_replacement(range(n), 2))
    masks = d['losing_robber_masks']
    check(len(masks) == len(pairs), 'certificate size')
    K = dict(zip(pairs, masks))
    R = {}
    for (a, b), k in K.items():
        check(0 < k <= full and not k & (N[a] | N[b]), 'safe nonempty kernel')
        reach = 0
        for v in bits(k):
            reach |= N[v]
        R[a, b] = reach
    moves = 0
    for (a, b), k in K.items():
        for x in bits(N[a]):
            for y in bits(N[b]):
                p = (min(x,y), max(x,y))
                check(not k & ~R[p], 'kernel closure')
                moves += 1
    print('positive control PASS', len(K), 'placements,', moves, 'ordered move pairs')

def main():
    src = Path(__file__).with_name('group_rotation_search_agent50.cpp')
    if not src.exists():  # standalone local development copy
        src = Path(__file__).with_name('group_rotation_search.cpp')
    with tempfile.TemporaryDirectory() as tmp:
        td = Path(tmp)
        exe = td/'search'
        subprocess.run(['g++','-std=c++20','-O3','-DNDEBUG',str(src),'-o',str(exe)],check=True)
        for group, expected in COUNTS.items():
            result = subprocess.run([str(exe),group,'0','12',str(td/'unexpected.json')],
                                    text=True,capture_output=True,check=True)
            lines = [line for line in result.stdout.splitlines() if line.startswith('COMPLETE ')]
            check(len(lines) == 1 and 'selftest PASS' in result.stdout, group+' completion')
            line = lines[0]
            got = tuple(int(re.search(fr'\b{k}=(\d+)',line).group(1)) for k in ('triples','games'))
            check(got == expected, (group, got, expected))
            check(not (td/'unexpected.json').exists(), group+' unexpected witness')
            print(group, *got, 'PASS', flush=True)
        path = td/'positive.json'
        result = subprocess.run([str(exe),'13','4','4',str(path)],text=True,capture_output=True)
        check(result.returncode == 10 and 'FOUND 83 101 83' in result.stdout, 'positive control execution')
        verify_positive(path)
        print('ALL PASS:', len(COUNTS), 'groups,', sum(x[0] for x in COUNTS.values()),
              'normalized units,', sum(x[1] for x in COUNTS.values()), 'game tests')

if __name__ == '__main__':
    main()
