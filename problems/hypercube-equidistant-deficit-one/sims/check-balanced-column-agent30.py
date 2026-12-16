#!/usr/bin/env python3
"""Exact diagnostics for balanced-column residual support. Standard Python 3."""
from itertools import product, combinations
from math import comb, prod
import random

def count_grouped(sizes, rows):
    count=0
    for k in product(*(range(h+1) for h in sizes)):
        if sum(k)%2: continue
        s=[h-2*a for h,a in zip(sizes,k)]
        if all(sum(a*b for a,b in zip(s,r)) for r in rows):
            count+=prod(comb(h,a) for h,a in zip(sizes,k))
    assert count%2==0
    return count//2

def certificate(sizes,rows,L):
    N=sizes[0]
    t=sum(h%2 for h in sizes[1:])
    assert N>=L+4
    odd=[j for j in range(1,len(sizes)) if sizes[j]%2]
    central=prod(comb(h,h//2) for h in sizes[1:])
    good=exact=0
    for signs in product((-1,1),repeat=t):
        sums=[0]*len(sizes)
        for j,s in zip(odd,signs): sums[j]=s
        if max(abs(sum(r[j]*sums[j] for j in odd)) for r in rows)>L: continue
        good+=1
        outside_neg=sum((sizes[j]-sums[j])//2 for j in range(1,len(sizes)))
        S=next(s for s in range(L+1,L+5) if (s-N+2*outside_neg)%4==0)
        assert S<=N and (N-S)%2==0
        sums[0]=S
        assert sum((h-s)//2 for h,s in zip(sizes,sums))%2==0
        assert all(sum(a*b for a,b in zip(sums,r)) for r in rows)
        exact+=central*comb(N,(N-S)//2)
    k0=(N-L-4)//2
    lower=good*central*comb(N,k0)
    assert exact>=lower
    assert comb(N,k0)*(N+1)>=2**(2*k0)
    assert (2**t*central)**2>=2**(sum(sizes[1:])+t)
    return (lower+1)//2,good,t

def random_rows(sizes,rng,b):
    candidates=[(1,)+r for r in product((-1,1),repeat=len(sizes)-1)
                if sum(h for h,a in zip(sizes[1:],r) if a<0)%2==0]
    rng.shuffle(candidates)
    chosen=[(1,)*len(sizes)]
    chosen += [x for x in candidates if x not in chosen][:max(0,b-1)]
    return chosen

def main():
    rng=random.Random(301201)
    cases=positive=assignments=0
    for sizes in [(8,3,3,2),(8,3,3,2,2,2),(9,3,3,3,2),(10,1,1,3,3,2),
                  (12,1,1,1,1,2,2),(8,2,2,2,2),(7,1,1,1,2),(12,3,3,1,1,2,2),
                  (8,1,1,1,1,2,2),(8,1,1,1,1,1,1,2)]:
        n=sum(sizes)
        assert n%4==0
        for _ in range(8):
            rows=random_rows(sizes,rng,min(n//2-1,8))
            exact=count_grouped(sizes,rows)
            for L in range(sizes[0]-3):
                lb,good,t=certificate(sizes,rows,L)
                assert lb<=exact,(sizes,rows,L,lb,exact)
                assignments+=2**t
                cases+=1
                positive+=lb>0
    g=8; N=3
    columns=[0]+[1<<i for i in range(g-2)]+[(1<<(g-2))-1]
    assert len(set(columns))==g
    assert not any(a^b^c^d==0 for a,b,c,d in combinations(columns,4))
    rows=[tuple(1-2*((a&c).bit_count()%2) for c in columns) for a in (0,1,2,3,4,8,16,32)]
    q=lambda r: sum(N for a in r if a<0)//2%2
    assert q(rows[1])^q(rows[2])^q(rows[3])==1
    print(dict(cases=cases,positive=positive,odd_sign_assignments=assignments,affine_plane_free=True))
if __name__=='__main__': main()
