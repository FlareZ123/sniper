#!/usr/bin/env python3
"""Seeded exact checks of the rank-packing improvement, prime fields.
The analytic theorem does not depend on these tests.
"""
from collections import defaultdict
from itertools import combinations, combinations_with_replacement
from random import Random
from rectangular_extension_agent17 import rank, mask, masked, prod, mul


def basis(cols, ids, p):
    out = []
    for i in sorted(ids):
        if rank([cols[j] for j in out+[i]],p)>len(out):
            out.append(i)
    return out


def pack(cols, ids, b, p):
    """Exhaustive max-excess + packing; diagnostic only."""
    ids=sorted(ids)
    best=[]; key=(-1,0)
    for t in range(1,len(ids)+1):
        for J in combinations(ids,t):
            r=rank([cols[j] for j in J],p)
            z=(t-b*r,t)
            if z>key:
                best=list(J); key=z
    assert best and key[0]>=0
    r=rank([cols[j] for j in best],p)
    def rec(J,t):
        if not t:
            return []
        for B in combinations(J,r):
            if rank([cols[j] for j in B],p)!=r:
                continue
            other=rec([j for j in J if j not in B],t-1)
            if other is not None:
                return [list(B)]+other
        return None
    result=rec(best,b)
    assert result is not None
    return result


def null_basis(cols, ids, p):
    ids=sorted(ids); h=len(cols[0]); n=len(ids)
    a=[[cols[j][i] for j in ids] for i in range(h)]
    piv=[]; t=0
    for j in range(n):
        s=next((i for i in range(t,h) if a[i][j]),None)
        if s is None:
            continue
        a[t],a[s]=a[s],a[t]
        a[t]=[x*pow(a[t][j],-1,p)%p for x in a[t]]
        for i in range(h):
            if i!=t:
                c=a[i][j];a[i]=[(x-c*y)%p for x,y in zip(a[i],a[t])]
        piv.append(j);t+=1
    out=[]
    for j in range(n):
        if j in piv:
            continue
        v=[0]*len(cols); v[ids[j]]=1
        for i,s in enumerate(piv):
            v[ids[s]]=-a[i][j]%p
        out.append(v)
    return out


def fill(cols, ids, p, rng):
    ids=sorted(ids); n=len(ids)
    if n==0:
        return []
    W=null_basis(cols,ids,p); d=len(W); m=mask(ids)
    assert W
    # Seeded search for a concrete tuple, with exact exhaustive fallback.
    for _ in range(80):
        a=sorted(rng.randrange(d) for _ in range(n))
        if any(a.count(i)>=p for i in set(a)):
            continue
        w=[W[i] for i in a]
        if prod(w,p).get(m,0):
            return w
    for a in combinations_with_replacement(range(d),n):
        if any(a.count(i)>=p for i in set(a)):
            continue
        w=[W[i] for i in a]
        if prod(w,p).get(m,0):
            return w
    raise AssertionError('packed restriction is permanull')


def trial(p,k,h,rng):
    while True:
        pool=[tuple(rng.randrange(p) for _ in range(h)) for _ in range(rng.randrange(1,k+1))]
        cols=[tuple(a*x%p for x in rng.choice(pool)) for a in (rng.randrange(1,p) for _ in range(k))]
        if rank(cols,p)==h:
            break
    b=2+h//(p-1); B=b*h
    d=rng.randrange(1,h+1); I=set(rng.sample(range(k),d))
    E={j for j in range(k) if j not in I and any(cols[j])}
    blocks=[]
    while len(E)>=B:
        bases=pack(cols,E,b,p)
        block=set(j for A in bases for j in A)
        E-=block; blocks.append((block,bases))
        # Independently certify the entire block is fillable.
        assert prod(fill(cols,block,p,rng),p).get(mask(block),0)
    C=I|E; O=set(range(k))-C; c=mask(C); o=mask(O)
    assert len(C)<=d+B
    m=((1<<k)-1)^mask(I)
    while True:
        rows=[[rng.randrange(p) for _ in range(k)] for _ in range(k-d)]
        if prod(rows,p).get(m,0):
            break
    D=list(range(len(rows)))
    U=next((set(J) for J in combinations(D,len(C)) if prod([masked(rows[i],c) for i in J],p).get(c,0)),None)
    if U is None:
        U=set()
        for j in sorted(C):
            v=[rng.randrange(p) for _ in range(k)]
            for i in C:
                v[i]=int(i==j)
            U.add(len(rows)); rows.append(v)
    a=len(U)
    J=next(set(J) for J in combinations(D,len(O)) if prod([masked(rows[i],o) for i in J],p).get(o,0))
    J0=J-U; D1=J0|U
    target=prod([masked(rows[i],o) for i in J0],p)
    scalar=prod([masked(rows[i],c) for i in U],p)[c]
    target={m:v*scalar%p for m,v in target.items()}
    total=defaultdict(int); candidates=[]
    for t in range(len(U)+1):
        for T in combinations(sorted(U),t):
            F=D1-set(T)
            Q={m^c:v for m,v in prod([rows[i] for i in F],p).items() if m&c==c}
            if Q:
                candidates.append((F,Q))
            for i in T:
                Q=mul(Q,masked(rows[i],o),p)
            for m,v in Q.items():
                total[m]+=(-1)**t*v
    assert {m:v%p for m,v in total.items() if v%p}==target
    F,Q=candidates[0]; N=next(iter(Q)); missing={j for j in O if not(N>>j&1)}
    assert len(missing)<=2*a
    A=[bases for block,bases in blocks if block&missing]
    reservoir=set()
    if A:
        for t in range(b):
            reservoir.update(basis(cols,[j for bases in A for j in bases[t]],p))
    assert len(reservoir)<=B
    for j in sorted(reservoir-missing):
        new=N^(1<<j)
        for i in F:
            if rows[i][j] and prod([rows[t] for t in F-{i}],p).get(c|new,0):
                F.remove(i);N=new;missing.add(j);break
        else:
            raise AssertionError('expansion repair failed')
    nonzero={j for j in missing if any(cols[j])}
    w=fill(cols,nonzero,p,rng)
    for j in missing-nonzero:
        v=[0]*k;v[j]=1;w.append(v)
    assert len(F)+len(w)==k
    assert len(w)<=2*a+B
    assert prod([rows[i] for i in F]+w,p).get((1<<k)-1,0)
    assert all(all(sum(x*col[t] for x,col in zip(v,cols))%p==0 for t in range(h)) for v in w)
    return len(blocks),len(reservoir),len(C),len(w)


def main():
    rng=Random(20261203)
    for p in (3,5,7):
        n=packed=repaired=maxL=0
        for k in range(3,10):
            for h in range(1,min(k,4)):
                for _ in range(7):
                    blocks,res,C,L=trial(p,k,h,rng)
                    n+=1;packed+=int(blocks>0);repaired+=int(res>0);maxL=max(maxL,L)
        print(f'F_{p}: {n} exact rank-packing extension checks PASS; {packed} packed, {repaired} reservoir repairs; max L={maxL}')

if __name__=='__main__':
    main()
