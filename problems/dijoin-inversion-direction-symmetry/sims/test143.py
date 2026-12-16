#!/usr/bin/env python3
"""Independent small-instance tests of the rank-update nullity interval."""
from itertools import product
from random import Random
from polar import rank, null_basis
from check61 import symp, dot, lagrangians, all_forms
from update143 import restriction, rank_count, rank_update_total
from collections import Counter

def adjoint_rows(Z,m):
    return [((z&((1<<m)-1))<<m)|(z>>m) for z in Z]

def apply(M,x):
    return sum(dot(r,x)<<i for i,r in enumerate(M))

def J(x,m):
    return ((x&((1<<m)-1))<<m)|(x>>m)

def run(m,nsamp):
    rng=Random(14300+m);d=2*m;checked=0;counts=0
    Bs=lagrangians(m)
    for h in all_forms(m,random_count=nsamp):
        H=h[m:]+h[:m] # J h
        E=null_basis(H,d); Ep=null_basis([row^(1<<i) for i,row in enumerate(H)],d)
        a=len(E)
        assert len(Ep)==a and rank(E+Ep)==2*a
        # Exact restriction count for literal Lagrangians.
        observed=Counter(rank([sum(dot(x,apply(h,y))<<j for j,y in enumerate(K)) for x in K]) for K in Bs)
        for c in range(m+1):
            assert sum(v for r,v in observed.items() if r<=c)<=restriction(m,c,a,a)
        counts+=1
        for j in range(1,min(3,m+1)+1):
            if m==1: tuples=product(range(1<<d),repeat=j)
            else: tuples=([rng.randrange(1<<d) for _ in range(j)] for _ in range(12))
            for Z in tuples:
                R=adjoint_rows(Z,m)
                u=rank([apply(R,x) for x in E]);v=rank([apply(R,x) for x in Ep])
                # Identity B and each invertible alternating rank-2 form.
                forms=[list(range(j))]
                if j==2:forms.append([1,0])
                for perm in forms:
                    upd=H.copy()
                    for i in range(d):
                        for k in range(j):
                            if Z[k]>>i&1:upd[i]^=R[perm[k]]
                    ap=d-rank(upd)
                    assert max(a-u,a-v)<=ap<=min(m,a+j-u-v),(m,h,Z,perm,a,u,v,ap)
                    checked+=1
    print(m,counts,checked,'PASS',flush=True)

if __name__=='__main__':
    for m in (1,2,3):run(m,300)
    # Count formula for every literal matrix of at most 3x3.
    for a in range(4):
        for j in range(4):
            observed=Counter(rank(list(rows)) for rows in product(range(1<<a),repeat=j))
            assert all(observed[u]==rank_count(a,j,u) for u in range(min(a,j)+1))
    print('rank_count PASS')
