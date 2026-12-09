"""Exact necessary-profile census and explicit order-46 certificate, no dependencies."""
from itertools import combinations
from collections import Counter


def profiles(limit=46):
    out = []
    counts = Counter()
    for a in range(1, limit - 2):
        for x in range(1, limit - a - 1):
            for y in range(x, limit - a - x):
                n = a + x + y + 1
                assert n <= limit
                B = x + y
                for S in range(1, B):
                    counts['raw'] += 1
                    if (B-a)*(B-S) < x*x+y*y:
                        continue
                    counts['degree'] += 1
                    if a*(S*S//4) < x*y:
                        continue
                    counts['area'] += 1
                    lo = y*max(0, S+a-x)
                    hi = a*S-x*max(0, S+a-y)
                    if lo > hi:
                        continue
                    V = min(hi, max(lo, a*S//2))
                    if V*(a*S-V) < a*x*y:
                        continue
                    counts['balanced_area'] += 1
                    out.append((n,a,x,y,S,lo,hi))
    return out, counts


def graph(universal=False):
    # A = 0..8: rows (i,j); B0 = 9..26; B1 = 27..44.
    a = [0]* (46 if universal else 45)
    def edge(u,v):
        a[u] |= 1<<v
        a[v] |= 1<<u
    for B in (range(9,27),range(27,45)):
        for u,v in combinations(B,2):
            edge(u,v)
    for i in range(3):
        for j in range(3):
            z=3*i+j
            for u in range(9,27):
                if (u-9)//6 != i:
                    edge(z,u)
            for u in range(27,45):
                if (u-27)//6 != j:
                    edge(z,u)
    if universal:
        for u in range(45):
            edge(u,45)
    return a


def dominates(a,D,two=False):
    mask=sum(1<<v for v in D)
    return all((mask>>v)&1 or (a[v]&mask).bit_count() >= (2 if two else 1)
               for v in range(len(a)))


def optimum(a,upper,two=False):
    for k in range(upper+1):
        for D in combinations(range(len(a)),k):
            if dominates(a,D,two):
                return k,D
    raise AssertionError('no witness')


def main():
    out,counts=profiles()
    assert out==[(46,9,18,18,12,54,54)], out
    print('profiles:', dict(counts), 'survivors:', out)
    H=graph()
    G=graph(True)
    assert all(H[v].bit_count()==24 for v in range(9))
    assert all(H[v].bit_count()==23 for v in range(9,45))
    assert all(not(H[u]>>v&1) for u in range(9) for v in range(9))
    assert all((H[u]>>v&1)==(u!=v and (u-9)//18==(v-9)//18)
               for u in range(9,45) for v in range(9,45))
    assert G[-1].bit_count()==45 and all(d.bit_count()<45 for d in G[:-1])
    print('H gamma and gamma2:', optimum(H,3), optimum(H,4,True))
    print('G gamma and gamma2:', optimum(G,1), optimum(G,4,True))
    assert optimum(H,3)[0]==3 and optimum(H,4,True)[0]==4
    assert optimum(G,1)[0]==1 and optimum(G,4,True)[0]==4
    print('PASS; Maxine=2 by strict degree separation')


if __name__=='__main__':
    main()
