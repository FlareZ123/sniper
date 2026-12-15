"""Independent exact regression for the common-color even-cycle theorem."""
from itertools import product
import random

def construction(edges):
    n = len(edges)
    h = 2 if n % 2 == 0 else 3
    head = edges[:h]
    pairs = list(zip(edges[h::2], edges[h+1::2]))
    for first in head:
        for losses in product(*[(0,a,b) for a,b in pairs]):
            colors = [x for x in head if x != first]
            for (a,b), z in zip(pairs,losses):
                colors.extend((a,b) if z == 0 else (0,b) if z == a else (0,a))
            assert len(colors) == n-1
            assert all(x in (0,a,b) for x,a,b in zip(colors,edges,edges[1:]))
            full = [0]+colors+[0]
            assert all(a != b for a,b in zip(full,full[1:]))
            assert sum(colors) == sum(edges)-first-sum(losses)
            yield sum(colors)

def direct_run(edges):
    dp = {0:{0}}
    for a,b in zip(edges,edges[1:]):
        dp = {x:{s+x for y,S in dp.items() if y != x for s in S} for x in (0,a,b)}
    return set().union(*(S for x,S in dp.items() if x != 0))

def cycle_sumset(lists):
    out = set()
    for first in lists[0]:
        dp = {first:{first}}
        for L in lists[1:]:
            dp = {x:{s+x for y,S in dp.items() if y != x for s in S} for x in L}
        out.update(s for x,S in dp.items() if x != first for s in S)
    return out

def sequences(n, prefix=()):
    if n == 0:
        yield prefix
    else:
        for x in (-5,-2,1,7):
            if x not in prefix[-2:]:
                yield from sequences(n-1,prefix+(x,))

def main():
    checked = 0
    for n in range(2,12):
        for edges in sequences(n):
            sums = set(construction(edges))
            assert sums <= direct_run(edges)
            assert len(sums) >= n
            checked += 1
    print('Exact run sequences:',checked)
    rng = random.Random(391512)
    for _ in range(2000):
        n = 2*rng.randint(1,12)
        lists = [(0,*rng.sample((-9,-5,-3,-1,2,4,7,11),rng.choice((1,2)))) for _ in range(n)]
        assert len(cycle_sumset(lists)) >= 1+sum(len(L)-2 for L in lists)
    print('Exact cycle sumsets: 2000 random common-color cases')

if __name__ == '__main__':
    main()
