#!/usr/bin/env python3
"""Independent exact W4 check of manuscript tables; no solver dependency."""
from collections import Counter
from itertools import product

# Rows and columns numbered 1,...,6. Copied from the manuscript,
# independently of the author's Python and Lean encodings.
T = tuple(tuple(tuple(map(int, row.split())) for row in block.splitlines()) for block in ('''2 5 4 6 6 5
4 1 1 3 1 3
4 1 4 6 1 1
6 6 6 6 6 5
6 6 4 6 6 3
2 5 1 2 2 2''','''5 4 5 5 6 5
3 3 1 3 3 5
6 4 6 1 6 5
2 6 6 6 6 2
3 6 6 3 2 1
2 1 1 2 2 2''','''5 6 6 2 3 2
3 4 5 3 3 1
5 5 6 5 6 5
5 1 2 3 3 3
2 4 6 2 3 2
2 1 1 2 4 1''','''4 3 4 2 6 4
5 4 1 3 4 4
5 5 2 1 4 1
5 5 2 5 2 2
4 1 2 1 3 2
3 3 2 3 3 1'''))
Q = range(7)


def guess(i, x, u, v):
    p, q = (u-x)%7, (v-x)%7
    assert p and q
    return (x + T[i][p-1][q-1]) % 7


def rimwins(x, a, b, c, d):
    return (guess(0,x,b,d)==a or guess(1,x,a,c)==b or
            guess(2,x,b,d)==c or guess(3,x,a,c)==d)


def verify():
    for i,p,q in product(range(4),range(1,7),range(1,7)):
        t = T[i][p-1][q-1]
        assert 1 <= t <= 6 and t not in (p,q), (i,p,q,t)
    rim_count = colorings = pairs = 0
    dist = Counter()
    for a,b,c,d in product(Q, repeat=4):
        if a==b or b==c or c==d or d==a:
            continue
        rim_count += 1
        allowed = [x for x in Q if x not in (a,b,c,d)]
        fails = [x for x in allowed if not rimwins(x,a,b,c,d)]
        assert len(fails)<=1, (a,b,c,d,fails)
        center = (fails or allowed)[0]
        assert center in allowed
        for x in allowed:
            assert rimwins(x,a,b,c,d) or center==x
        colorings += len(allowed)
        pairs += len(allowed)*(len(allowed)-1)//2
        dist[len(set((a,b,c,d))),len(fails)] += 1
    assert (rim_count,colorings,pairs)==(1302,4410,5460)
    assert dist == {(2,1):42,(3,1):406,(3,0):14,(4,1):630,(4,0):210}
    assert sum(count for (_,miss),count in dist.items() if miss)==1078
    print('PASS:',rim_count,'proper rims;',colorings,'proper full assignments;',pairs,'hub pairs;',dict(sorted(dist.items())))


if __name__ == '__main__':
    verify()
