#!/usr/bin/env python3
"""Exact diagnostics for complete histogram decoding and mixed-prime constructions."""
from itertools import product
from collections import defaultdict, Counter
from math import prod, isqrt
from check_universal_tree_agent15 import (groups, order_hist, cut_data,
    divs_from_factors, verify_identification)


def budget_vectors(C, n):
    if n == 0:
        yield ()
    else:
        for a in range(C+1):
            for b in budget_vectors(C-a,n-1):
                yield (a,)+b


def negbase(z,C):
    out=[]
    while z:
        a=z%C; out.append(a); z=(a-z)//C
    return out


def decode(z,h,D,w):
    C=h-1; ds=negbase(z,C)
    while len(ds)<len(w)+1: ds.append(0)
    if len(ds)>len(w)+1:
        # The canonical alternative can be two positions above a maximal real bin.
        pass
    nz=[i for i,a in enumerate(ds) if a]
    if len(nz)==2 and nz[1]==nz[0]+1 and nz[0]>=1 and ds[nz[0]]==C-1 and ds[nz[1]]==1:
        j=nz[1]
        if h%2 or D%2 or j!=sum(x%2==0 for x in w):
            ds=[0]*max(len(ds),len(w)+1); ds[nz[0]-1]=C
    return tuple(ds[:len(w)+1])


def check_budget():
    total=collisions=0
    for C in range(2,9):
        n=8; seen=defaultdict(list)
        for v in budget_vectors(C,n):
            z=sum(a*(-C)**i for i,a in enumerate(v)); total+=1
            for u in seen[z]:
                nonzero=[i for i in range(n) if u[i]!=v[i]]
                assert len(nonzero)==3 and nonzero==list(range(nonzero[0],nonzero[0]+3))
                i=nonzero[0]; a,b=u,v
                if a[i]!=C:a,b=b,a
                assert a[i:i+3]==(C,0,0) and b[i:i+3]==(0,C-1,1)
                assert sum(a)==sum(b)==C
                collisions+=1
            seen[z].append(v)
    return total,collisions


def isprime(p): return p>=2 and all(p%d for d in range(2,isqrt(p)+1))


def choices(p,a):return [p**i for i in range(1,a+1)]


def bins(fs):
    remain=list(fs); out=[]
    while remain:
        selected=[]; sums={0}; rest=[]
        for p,a in remain:
            news={s+x for s in sums for x in choices(p,a)}
            if len(news)==len(sums)*a:
                selected.append((p,a)); sums=news
            else: rest.append((p,a))
        assert selected
        s=len(selected); assert len(remain)<=4*7**s
        # All rejected additions remain impossible by monotonicity of collision.
        for p,a in rest:
            assert len({u+x for u in sums for x in choices(p,a)})<len(sums)*a
        out.append(selected); remain=rest
    return out


def compressed(fs):
    B=bins(fs); K=len(B); marks=sorted(p for k,ps in enumerate(B,1) for p,a in ps for _ in range(k))
    L=len(marks); J=max(marks); E=[(i,i+1) for i in range(2*L-1)]; v=2*L; prev=0
    for i,d in enumerate(marks):
        for u,ell in ((2*i,1+d-prev),(2*i+1,1 if i<L-1 else J+1)):
            for _ in range(ell): E.append((u,v)); v+=1
        prev=d
    assert v==2*J+4*L
    D,w,_=cut_data(E); assert D==0
    for k,ps in enumerate(B,1):
        for p,a in ps: assert sum(x%p==0 for x in w)==2*k-(p==J)
    assert all(abs(x) in [1]+marks for x in w)
    return E


def twoprime(p,q):
    # First half positive imbalance q; second half a star with negative imbalance q.
    v=1; E=[]
    markers=[q-1] if (q-1)%p==0 and (q-1)%(p*p)!=0 else [p,q-1-p]
    for m in markers:
        assert m>=1
        u=v; E.append((0,u)); v+=1
        for _ in range(m+1): E.append((u,v)); v+=1
    # For equality use a leaf of the first star (root 0 is also a leaf).
    E.extend([(0,v),(v,v+1)]); u=v+1; v+=2
    for _ in range(q): E.append((u,v)); v+=1
    assert len(E)+1==2*q+2+2*len(markers)
    D,w,_=cut_data(E); assert D==0
    return E


def main():
    import random
    rng=random.Random(408516)
    bv,collisions=check_budget()
    hc=0
    for fs in [[(2,a)] for a in range(2,8)]+[[(2,a),(3,b)] for a in range(1,5) for b in range(1,4)]+[[(3,3),(5,2)]]:
        h=prod(p**a for p,a in fs); ds=divs_from_factors(fs)
        for n in range(2,18):
            for _ in range(5):
                E=[(rng.randrange(v),v) for v in range(1,n)]
                D,w,_=cut_data(E); exps={d:sum(x%d==0 for x in w) for d in ds if d>1 and D%d==0}
                seen={}
                for g in groups(fs):
                    a=order_hist(g,ds); u=[0]*n
                    for d,j in exps.items():u[j]+=a[d]
                    z=sum(v*(1-h)**j for j,v in enumerate(u))
                    assert tuple(u)==decode(z,h,D,w),(fs,E,u,z)
                    assert z not in seen or seen[z]==u
                    seen[z]=u; hc+=1
    pc=pt=0; primes=[p for p in range(2,130) if isprime(p)]
    for i,p in enumerate(primes):
        for q in primes[i+1:]:
            E=twoprime(p,q)
            for a,c in product([2,3],repeat=2):
                pt+=verify_identification([(p,a),(q,c)],E); pc+=1
    bc=bt=0
    # Bin selection and geometry at scale; group-type census only for small t.
    for t in range(1,12):
        for _ in range(5):
            fs=[(p,rng.choice([2,3])) for p in sorted(rng.sample(primes,t))]
            E=compressed(fs); bc+=1
            if t<=5: bt+=verify_identification(fs,E)
    for t in (20,40,70):
        P=[p for p in range(200,1500) if isprime(p)][:t]
        fs=[(p,rng.choice([2,3])) for p in P]; compressed(fs); bc+=1
    print(f'PASS {bv} budget vectors ({collisions} exceptional collision pairs); {hc} exact histogram decodes; {pc} two-prime cases ({pt} types); {bc} compressed trees ({bt} type counts)')

if __name__=='__main__':main()
