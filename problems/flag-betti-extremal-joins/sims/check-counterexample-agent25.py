#!/usr/bin/env python3
"""Integer-only F2 regression for the dense flag-Betti counterexample."""
from itertools import combinations
from math import comb

def rank(rows):
    p = {}
    for r in rows:
        while r:
            i = r.bit_length() - 1
            if i in p:
                r ^= p[i]
            else:
                p[i] = r
                break
    return len(p)

def components(n, edges):
    p = list(range(n))
    def root(x):
        while p[x] != x:
            p[x] = p[p[x]]
            x = p[x]
        return x
    for u,v in edges:
        p[root(u)] = root(v)
    return len({root(v) for v in range(n)})

def beta(n, H):
    E = [e for e in combinations(range(n),2) if e not in H]
    ei = {e:i for i,e in enumerate(E)}
    rows = (sum(1 << ei[e] for e in ((a,b),(a,c),(b,c)))
            for a,b,c in combinations(range(n),3)
            if all(e in ei for e in ((a,b),(a,c),(b,c))))
    return len(E)-n+components(n,E)-rank(rows)

def witness(n):
    return {(0,1),(0,2),(1,2),(0,3),(3,4)} | {(4,i) for i in range(5,n)}

def min_missing(a,x):
    return x*a - x*(x+1)//2

def main():
    for n in range(7,36):
        H=witness(n)
        assert len(H)==n and components(n,H)==1 and beta(n,H)==2
        assert comb(n,2)-n>n*n//4
        vals=[x*y for a in range(1,n) for x in range(a)
              for y in range(n-a)
              if min_missing(a,x)+min_missing(n-a,y)<=n]
        assert max(vals)==2
    counts=[0,0,0]
    nonjoin=[0,0,0]
    n=7
    for H in combinations(combinations(range(n),2),n):
        b=beta(n,set(H))
        assert 0<=b<=2
        counts[b]+=1
        if components(n,H)==1:nonjoin[b]+=1
    assert sum(counts)==comb(21,7)
    assert nonjoin[2]>0
    print('PASS n=7..35 construction and join bounds; n=7 census:',counts,'connected complement:',nonjoin)

if __name__=='__main__':main()
