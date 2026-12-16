"""Finite local integral certificates for triangle-free A5 grade 4v-8.
Uses only the Python standard library. Entries are integer and all pivots units.
A surviving zero matrix with r-pivots rows certifies a free cokernel of that rank.
"""
from itertools import combinations, product
from collections import Counter


def eliminate(M):
    M = [r[:] for r in M]
    pivots = 0
    while True:
        hit = next(((i,j) for i,r in enumerate(M) for j,x in enumerate(r) if abs(x)==1),None)
        if hit is None:
            assert all(x==0 for r in M for x in r), M
            return pivots,len(M)
        i,j=hit
        r=M.pop(i); u=r[j]
        M=[[x-s[j]*u*y for k,(x,y) in enumerate(zip(s,r)) if k!=j] for s in M]
        pivots+=1


def certificate(n):
    pairs=list(combinations(range(n),2)); counts=Counter()
    for mask in range(1<<len(pairs)):
        g={e for k,e in enumerate(pairs) if mask>>k&1}
        if any(set(combinations(T,2))<=g for T in combinations(range(n),3)):
            continue
        rows=[(e,b) for e in sorted(g) for b in product(range(1,5),repeat=n-2) if sum(b)<=4]
        cols=[a for a in product(range(1,5),repeat=n) if sum(a)==8]
        M=[[int(a[e[0]]+a[e[1]]>=4 and tuple(a[i] for i in range(n) if i not in e)==b) for a in cols] for e,b in rows]
        p,r=eliminate(M)
        matching=sum(not(set(e)&set(f)) for e,f in combinations(g,2))
        squares=0
        if n==4:
            for cyc in [(0,1,2,3),(0,2,1,3),(0,1,3,2)]:
                squares+=all(tuple(sorted((cyc[i],cyc[(i+1)%4]))) in g for i in range(4))
        expect=matching+squares if n==4 else int(n==3 and len(g)==2)
        assert p+r==len(rows) and r==expect,(n,g,p,r,expect)
        counts[(len(g),p,r)]+=1
    return counts

if __name__=='__main__':
    for n in (2,3,4):
        c=certificate(n)
        print(n, 'graphs', sum(c.values()), 'edge-count,pivots,free-rank -> multiplicity', sorted(c.items()))
