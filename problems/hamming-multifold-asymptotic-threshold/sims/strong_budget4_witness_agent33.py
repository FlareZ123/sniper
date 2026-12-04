#!/usr/bin/env python3
"""Exact strong packing witnesses; standard library only. No optimizer required."""
from collections import Counter
from itertools import product

REPS_4 = '''
0 0 0
0 1 7
0 2 9
0 4 11
0 5 4
0 6 14
0 7 16
0 8 18
0 9 19
0 10 15
0 11 17
0 12 10
0 13 8
0 14 1
0 15 12
0 17 12
0 18 2
0 19 13
1 1 1
1 2 12
1 4 16
1 5 5
1 10 12
1 11 13
1 12 8
1 12 14
1 13 19
1 18 15
1 19 11
2 5 12
2 8 17
2 11 16
2 12 15
2 17 13
16 12 17
'''
REPS_5 = '''
0 0 0
0 1 20
0 2 12
0 3 26
0 4 24
0 5 23
0 6 13
0 7 6
0 9 3
0 10 20
0 11 2
0 12 9
0 13 11
0 14 15
0 15 19
0 16 25
0 18 14
0 19 29
0 20 5
0 20 27
0 22 28
0 23 22
0 24 18
0 25 1
0 26 7
0 27 17
0 29 21
1 1 9
1 2 19
1 3 25
1 5 26
1 6 5
1 7 20
1 10 27
1 11 24
1 14 28
1 18 11
1 20 3
1 21 22
1 22 15
1 23 7
1 24 10
1 26 6
1 28 21
1 29 18
2 2 7
2 6 15
2 10 26
2 14 23
2 21 29
2 22 24
2 23 28
2 26 22
2 27 21
2 29 19
3 3 3
3 11 22
3 15 24
3 19 28
3 22 26
3 23 21
3 28 23
'''

def alphabet(B, i):
    return ([('P', i, h, r) for h in range(B) for r in range(B-1)]
            + [('N', j, h, 0) for j in range(3) if j != i for h in range(B)])

def pair_degree(i, a, j, b):
    if a[0] == 'P' and b[0] == 'N':
        return 2 if a[1] == b[1] and a[2] == b[2] else 1
    if b[0] == 'P' and a[0] == 'N':
        return pair_degree(j, b, i, a)
    if a[0] == b[0] == 'N':
        if (a[1] == j and b[1] == i) or (a[1] == b[1] and a[2] == b[2]):
            return 0
    return 1

def words(B, reps):
    V = [alphabet(B, i) for i in range(3)]
    idx = [{v: x for x, v in enumerate(vs)} for vs in V]
    W = set()
    for line in reps.strip().splitlines():
        rep = tuple(map(int, line.split()))
        assert len(rep) == 3
        orbit = set()
        for k, shift in product(range(B), range(3)):
            w = [None] * 3
            for i, x in enumerate(rep):
                typ, j, h, r = V[i][x]
                ni = (i + shift) % 3
                w[ni] = idx[ni][typ, (j+shift)%3, (h+k)%B, r]
            orbit.add(tuple(w))
        assert W.isdisjoint(orbit), ('duplicate orbit', rep)
        W.update(orbit)
    return W

def verify(B, reps, size):
    q = B*(B+1)
    W = words(B, reps)
    assert len(W) == size
    pairs = [(0, 1), (0, 2), (1, 2)]
    C = [Counter((w[i], w[j]) for w in W) for i,j in pairs]
    V = [alphabet(B, i) for i in range(3)]
    for k,(i,j) in enumerate(pairs):
        for a,b in product(range(q), repeat=2):
            assert C[k][a,b] == pair_degree(i,V[i][a],j,V[j][b]), (i,a,j,b)
    sums = Counter()
    balls = Counter()
    for a,b,c in product(range(q), repeat=3):
        s = C[0][a,b]+C[1][a,c]+C[2][b,c]
        sums[s] += 1
        assert s <= 4, ('strong violation', a,b,c,s)
        radius_one = s - 2*int((a,b,c) in W)
        balls[radius_one] += 1
        assert 0 <= radius_one <= 4
    print('PASS q',q,'words',len(W),'pair counts',dict(sorted(Counter(C[0][a,b] for a,b in product(range(q),repeat=2)).items())), 'strong sums',dict(sorted(sums.items())), 'balls',dict(sorted(balls.items())))

if __name__ == '__main__':
    verify(4, REPS_4, 404)
    verify(5, REPS_5, 910)
