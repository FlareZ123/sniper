#!/usr/bin/env python3
"""Literal multiplication rank and normal-maximum profile diagnostics."""
from itertools import product


def rank_mod(rows, p):
    a = [list(row) for row in rows]
    h = 0
    for j in range(len(a[0])):
        k = next((i for i in range(h, len(a)) if a[i][j] % p), None)
        if k is None:
            continue
        a[h], a[k] = a[k], a[h]
        v = pow(a[h][j], -1, p)
        a[h] = [(x*v) % p for x in a[h]]
        for i in range(h+1, len(a)):
            v = a[i][j] % p
            if v:
                a[i] = [(x-v*y) % p for x,y in zip(a[i],a[h])]
        h += 1
    return h


def colength(p, f):
    """f dict of (x,y) -> coefficient; matrix of multiplication by f."""
    n = p*p
    cols = []
    for i,j in product(range(p), repeat=2):
        v = [0]*n
        for (u,w),c in f.items():
            if i+u<p and j+w<p:
                v[(i+u)*p+j+w] += c
        cols.append(v)
    return n-rank_mod(cols,p)


def bounds(p,s):
    return (s*p-s*s//4, min(p*p,s*p))


def test():
    checks=0
    for p in (2,3,5,7,11,13,17,19):
        n=p*p
        for s in range(1,2*p-1):
            h=[min(j+1,2*p-1-j) for j in range(2*p-1)]
            assert max(sum(h[j:j+s]) for j in range(len(h)-s+1))==bounds(p,s)[0]
            checks+=1
        for i,j in product(range(p),repeat=2):
            r=n-(p-i)*(p-j)
            if i+j:
                lo,hi=bounds(p,i+j)
                assert lo<=r<=hi
            checks+=1
        for r in range(p+1,n):
            a,b=divmod(r,p)
            # staircase module M = all a last x-rows plus b top y-cells
            M={(i,j) for i,j in product(range(p),repeat=2)
               if i>=p-a or (b and i==p-a-1 and j>=p-b)}
            assert len(M)==r
            assert all(i==p-1 or (i+1,j) in M for i,j in M)
            assert all(j==p-1 or (i,j+1) in M for i,j in M)
            socle=lambda S: [(i,j) for i,j in S if (i+1,j) not in S and (i,j+1) not in S]
            assert len(socle(M))==1
            D=set(product(range(p),repeat=2))-M
            assert 1<=len(socle(D))<=2
            if b==0: assert len(socle(D))==1
            for d in range(3,10):
                gain1=(d-1)*((r+p-1)//p)-r//p
                if b: assert gain1>=d
                elif a>=2: assert gain1>=d-1
                for k in range(3,d+1):
                    assert d-k+k*(k-1)//2>=d
                checks+=1
    # Complete literal principal spectrum for p=2,3.
    for p in (2,3):
        terms=list(product(range(p),repeat=2))[1:]
        seen=set()
        for c in product(range(p),repeat=len(terms)):
            f={m:v for m,v in zip(terms,c) if v}
            if not f: continue
            r=colength(p,f)
            lo,hi=bounds(p,min(i+j for i,j in f))
            assert lo<=r<=hi
            seen.add(r); checks+=1
        expected={p*p-(p-i)*(p-j) for i,j in product(range(p),repeat=2)}-{0}
        assert seen==expected,(p,seen,expected)
        print('p=',p,'complete nonzero nonunit principal colengths',sorted(seen))
    witnesses={5:{14:(4,0,0,3),18:(3,2,0,4)},
               7:{26:(5,0,0,4),27:(3,2,0,4),30:(4,1,0,6),
                  32:(4,2,0,5),36:(4,3,0,6),38:(5,3,0,6)}}
    for p in (2,3,5,7):
        mon={p*p-(p-i)*(p-j) for i,j in product(range(p),repeat=2)}-{0}
        allowed={r for s in range(1,2*p-1) for r in range(bounds(p,s)[0],bounds(p,s)[1]+1) if r<p*p}
        excluded={20} if p==7 else set()
        assert allowed-mon == set(witnesses.get(p,{})) | excluded
        for r,(a,v,u,b) in witnesses.get(p,{}).items():
            # Witness X^a Y^v + X^u Y^b; u=0 in this table.
            assert u==0 and b>v
            P,B=p,p-v; bb=b-v; q,c=divmod(P,a)
            formula=p*p-P*B+a*B-(a-c)*max(B-bb*q,0)-c*max(B-bb*(q+1),0)
            assert formula==r==colength(p,{(a,v):1,(u,b):1})
            checks+=1
        print('p=',p,'complete principal colengths',sorted(allowed-excluded))
    print('checks',checks)


if __name__=='__main__':test()
