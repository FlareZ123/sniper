"""Exact certificates for the stackable-tree midpoint failure (Agent 5).
Standard library only. Each two-character hexadecimal pair denotes x,y.
Old and new move rows are indexed by target; '-' denotes a certified failure.
"""
from collections import deque
N = 16
def parse(s):
    return None if s == "-" else [(int(p[0],16),int(p[1],16)) for p in s.split()]
G = parse("01 02 06 13 15 24 2a 38 3c 4b 57 69 7d 9e ef")
H = G + [(0,3)]
OLD_PLAYS = [parse(row) for row in """b4 40 a2 21 1d d0 9e e6 6f f0 75 50 38 8c c0
75 5d d1 38 8c c0 0f f1 69 e9 91 24 4a ab b1
a2 b4 60 40 0d d2 ef f9 92 83 c3 37 72 51 12
69 90 08 82 2f f3 c3 57 d7 73 b4 4a a1 1e e3
10 0a ab b6 6d d4 ef f9 92 27 74 38 8c c5 54
d7 01 71 1b b5 83 c3 42 32 2f f5 9e e6 6a a5
9e fe e0 0d d6 24 4a ab b6 83 c3 37 76 51 16
d7 01 12 42 28 8a af f7 9e e6 c3 63 3b b7 57
d7 71 20 04 14 4f f8 3c c8 9e e6 6a a5 5b b8
fe 01 16 e6 6d d9 4b a2 b2 27 79 38 8c c5 59
4b 01 12 b2 2d da fe 96 e6 67 7a 38 8c c5 5a
10 03 37 78 84 4d db fe e6 65 59 9c cb a2 2b
d7 71 20 04 14 4f fc 38 8c 9e e6 6a a5 5b bc
24 40 07 31 18 78 8f fd 9e e6 65 5a ac cb bd
fe 01 16 24 64 b4 4d de 75 53 83 3a ac ce 9e
38 81 20 04 14 7d 4d df 9e e6 6a a5 5b bc cf""".splitlines()]
NEW_PLAYS = [parse(row) for row in """-
-
a2 b4 60 40 0d d2 83 c3 37 72 ef f9 92 51 12
83 c3 57 d7 70 0f f3 69 e9 93 24 4a ab b3 13
10 0a ab b6 6d d4 ef f9 92 27 74 83 35 5c c4
d7 42 21 71 1f f5 03 83 c3 3b b5 9e e6 6a a5
9e fe e0 0d d6 83 c3 37 76 24 4a ab b6 51 16
24 30 40 0d d8 8f f7 9e e6 6a ac cb b7 51 17
01 1c 42 c2 2f f8 57 d7 73 3b b8 9e e6 6a a8
fe 01 16 e6 6d d9 75 53 83 3b b9 42 a2 2c c9
4b 01 12 b2 2d da fe 96 e6 67 7a 83 35 5c ca
02 23 83 15 5d 3d db 9e e6 6c c7 7a af fb 4b
01 18 42 82 2f fc 57 d7 73 3b bc 9e e6 6a ac
03 32 28 51 17 87 7f fd 9e e6 6a ac 4b cb bd
fe 42 26 10 0a 6a ad de 38 8c 75 c5 5b be 9e
02 23 34 48 15 5d 8d df 9e e6 6c ca a7 7b bf""".splitlines()]
WEIGHTS = {0: [0,0,1,1,0,0,0,0,-1,0,-1,0,-1,0,0,0], 1: [0,0,0,1,0,0,0,0,-1,0,0,0,-1,0,0,0]}

def distances(edges):
    assert len(set(edges)) == len(edges)
    adj = [[] for _ in range(N)]
    for x, y in edges:
        assert 0 <= x < y < N
        adj[x].append(y)
        adj[y].append(x)
    out = []
    for t in range(N):
        row = [-1] * N
        row[t] = 0
        queue = deque([t])
        while queue:
            x = queue.popleft()
            for y in adj[x]:
                if row[y] < 0:
                    row[y] = row[x] + 1
                    queue.append(y)
        assert min(row) >= 0
        out.append(row)
    return out

def verify_play(d, t, moves):
    pile = [1] * N
    assert len(moves) == N - 1
    for x, y in moves:
        assert x != y and pile[x] > 0 and pile[y] > 0
        assert pile[x] == d[x][y]
        pile[y] += pile[x]
        pile[x] = 0
    assert pile == [N if v == t else 0 for v in range(N)]

def lower_bounds(d, t, w):
    E = max(d[t])
    B = [[999] * N, [999 if y == t else w[y] for y in range(N)]]
    for m in range(2, E + 1):
        B.append([min([999] + [B[p][x] + B[m-p][y]
                     for p in range(1, m) for x in range(N)
                     if d[x][y] == p]) for y in range(N)])
    return B

def verify_obstruction(d, t, w):
    assert w[t] == 0 and sum(w) < 0
    B = lower_bounds(d, t, w)
    assert all(B[d[y][t]][y] >= 0 for y in range(N) if y != t)
    E = max(d[t])
    for y in range(N):
        if y != t:
            assert B[1][y] <= w[y]
        for p in range(1, E):
            for q in range(1, E + 1 - p):
                for x in range(N):
                    if d[x][y] == p:
                        assert B[p+q][y] <= B[p][x] + B[q][y]
    return B

def main():
    dg, dh = distances(G), distances(H)
    assert len(G) == N - 1 and (0, 3) not in G
    assert dg[0][3] == dg[0][1] + dg[1][3] == 2
    assert dg[1] == dh[1] and max(dh[1]) == 5
    assert max(map(max, dg)) == max(map(max, dh)) == 8
    for t, moves in enumerate(OLD_PLAYS):
        verify_play(dg, t, moves)
    for t, moves in enumerate(NEW_PLAYS):
        if moves is None:
            assert t in WEIGHTS
            verify_obstruction(dh, t, WEIGHTS[t])
        else:
            assert t not in WEIGHTS
            verify_play(dh, t, moves)
    print("PASS: tree G all 16 targets; H exactly targets 0,1 fail;")
    print("old midpoint 1 has unchanged radial distances and eccentricity 5.")

if __name__ == "__main__":
    main()
