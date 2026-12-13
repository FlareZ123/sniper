from itertools import combinations

N = 13
EDGES = """0,1 0,3 0,4 0,6 0,9 0,11 1,3 1,4 1,7 1,8 1,9 1,12 2,4 2,10 2,11 3,6 3,7 3,8 3,11 3,12 4,8 4,12 5,7 5,8 5,9 5,11 5,12 6,7 6,10 7,9 8,11 9,10 9,12 10,12"""
E = {tuple(map(int, e.split(','))) for e in EDGES.split()}
PAIRS = list(combinations(range(N), 2))

def nets(G):
    for C in combinations(range(N), 3):
        if not all(e in G for e in combinations(C, 2)):
            continue
        options = [[v for v in range(N) if v not in C and
                    all((tuple(sorted((u, v))) in G) == (u == c) for u in C)]
                   for c in C]
        for a in options[0]:
            for b in options[1]:
                for c in options[2]:
                    L = (a, b, c)
                    if len(set(L)) == 3 and all(tuple(sorted(e)) not in G for e in combinations(L, 2)):
                        yield C, L

if __name__ == '__main__':
    assert len(E) == 34 and E <= set(PAIRS)
    assert not list(nets(E))
    W = []
    for p in PAIRS:
        ws = list(nets(E ^ {p}))
        assert ws, p
        W.append((p, *ws[0], len(ws)))
    assert len(W) == 78 and sum(x[-1] for x in W) == 207
    print('PASS', N, len(E), len(W), 'min witnesses', min(x[-1] for x in W), 'sum', sum(x[-1] for x in W))
    for p, C, L, k in W:
        print(p, C, L, k)
