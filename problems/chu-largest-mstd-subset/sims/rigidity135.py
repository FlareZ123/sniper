#!/usr/bin/env python3
"""Exact regression checks for the refined fringe theory; no asymptotic inference."""
from itertools import combinations, product
from random import Random
from excess135 import sum_mask


def data(n,A):
    E=sum_mask(A,A).bit_count()-sum_mask(A,{n-1-a for a in A}).bit_count()
    return E


def cof_data(lholes,rholes,h):
    M=2*h
    L=set(range(M))-lholes; R=set(range(M))-rholes
    mask=(1<<M)-1
    return tuple(mask ^ (sum_mask(X,Y)&mask) for X,Y in [(L,R),(L,L),(R,R)])


def pad(lholes,rholes,h):
    """Retain zero, no old hole at >=2h, at least one right hole."""
    assert 0 not in lholes|rholes and rholes
    f=len(lholes)+len(rholes);e=h-f
    assert e>=0 and all(0<=x<2*h for x in lholes|rholes)
    old=cof_data(lholes,rholes,h)
    assert old[0]>>h==0
    L=set(range(2*h))-lholes
    extra=set(sorted(L,reverse=True)[:e])
    if extra:
        T=min(extra);q=sum(x>=T for x in lholes)
        assert T==2*h-e-q and T>=h+len(rholes)
        assert all(x in lholes|extra for x in range(T,2*h))
    lhs=lholes|extra
    assert len(lhs)+len(rholes)==h
    assert cof_data(lhs,rholes,h)==old
    return lhs,rholes


def transfer(n,A,h,new_n):
    assert len(A)==n-h and n>=4*h and new_n>=4*h
    oldE=data(n,A)
    if oldE<=0:
        return
    a=min(A); b=max(A); N=b-a+1; B={x-a for x in A};H=N-len(B)
    assert H>0 and N>=4*H
    lh={x for x in range(2*H) if x not in B}
    rh={x for x in range(2*H) if N-1-x not in B}
    assert len(lh)+len(rh)<=H
    assert rh and lh
    P,SL,SR=cof_data(lh,rh,h)
    assert 2*P.bit_count()-SL.bit_count()-SR.bit_count()==oldE
    lh,rh=pad(lh,rh,h)
    C=set(range(new_n))-lh-{new_n-1-x for x in rh}
    assert len(C)==new_n-h and 0 in C and new_n-1 in C
    assert data(new_n,C)==oldE


def refined(n,A):
    n0=n;h=n-len(A);lo=min(A);hi=max(A);N=hi-lo+1;A={x-lo for x in A}
    H=N-len(A);mask=(1<<(2*N-1))-1
    S=sum_mask(A,A); D=sum_mask(A,{N-1-x for x in A});s=(mask^S).bit_count()
    P={N-1-d for d in range(1,N) if not (D>>(N-1+d)&1)};c=len(P)
    if not c:return
    m=max(P);assert m<H
    L={x for x in A if x<=m};R={N-1-x for x in A if N-1-x<=m}
    B=L&R;C=set(range(m+1))-P;U=C-B;u=len(U)
    sL=sum(not (sum_mask(L,L)>>p&1) for p in range(m+1))
    sR=sum(not (sum_mask(R,R)>>p&1) for p in range(m+1))
    assert sL+sR<=s
    I=sum(b<=z for b in B for z in P)
    for X in (L,R):
        XX=sum_mask(X,X)
        for p in range(m+1):
            v=sum(b+p in P for b in B)
            if XX>>p&1: assert v<=u
            else: assert v<=c
    J=u*(m+1)+min(sL,sR)*c
    assert I<=J
    assert J<=(h-2*c+s)*h
    for k in range(c-1):
        Bk={x for x in B if x<=k};Ck={x for x in C if x<=k};Lk={x for x in L if x<=k};Rk={x for x in R if x<=k}
        assert (c-k-1)*len(Bk)<=I
        assert len(Ck)<=u+J//(c-k-1)
        assert 2*len(Ck)-len(Lk)-len(Rk)<=h-2*c


def digit_grid(orders,q):
    """General grid construction for mixed sums of several higher-order bases."""
    D=1
    for r in orders:D*=r
    coords=list(product(*(range(r) for r in orders)))
    Q=q**D
    # Keep tests bounded by modest number of bit positions.
    if Q>100000:return False
    sets=[]
    for i,r in enumerate(orders):
        Ai={0}
        for j in range(r):
            ids=[p for p,v in enumerate(coords) if v[i]==j]
            Ai.update(sum(d*q**p for d,p in zip(ds,ids)) for ds in product(range(q),repeat=len(ids)))
        sets.append(Ai)
    full=(1<<Q)-1
    def addmask(mask,B):
        out=0
        for b in B:out|=mask<<b
        return out&full
    for A,r in zip(sets,orders):
        s=1
        for _ in range(r):s=addmask(s,A)
        assert s==full
    cross=1
    for A in sets:cross=addmask(cross,A)
    absent=1;choices=1
    for r in orders:absent*=r-1;choices*=r
    rank=D-absent
    assert cross.bit_count()<=choices*(len(orders)*q)**rank
    return True


def main():
    rng=Random(135);tests=0;positive=0
    # Exhaust cofinite patterns with at most four holes, including pre-existing tail holes.
    for h in range(1,5):
        M=2*h; universe=list(product(range(2),range(1,M)))
        for f in range(h+1):
            for holes in combinations(universe,f):
                L={x for i,x in holes if i==0};R={x for i,x in holes if i==1}
                if R:pad(L,R,h);tests+=1
    print('exhaustive padding patterns:',tests,flush=True)
    for h in range(1,9):
        for _ in range(100):
            n=4*h+rng.randrange(0,4*h+1);A=set(range(n))-set(rng.sample(range(n),h))
            refined(n,A);transfer(n,A,h,4*h)
    # Known positive-excess pattern from the Critic witness, arbitrary additional
    # holes including omitted endpoints and holes in the long middle.
    X={0,2,3,5,6,9,11,12,14};Y={0,1,3,5};m=295
    lh={i for i in range(m+1) if i%15 not in (8,12) and i not in X}
    rh={i for i in range(m+1) if i%3!=0 and i not in Y}
    for e in range(0,31):
        h=len(lh)+len(rh)+e;n=6*h
        extra=set(rng.sample(range(m+1,n-1-m),e))
        A=set(range(n))-lh-{n-1-x for x in rh}-extra
        assert data(n,A)>0
        transfer(n,A,h,4*h);positive+=1
        # All omitted endpoints as additional holes.
        A0={x+e for x in set(range(n-e))-lh-{n-e-1-x for x in rh}}
        assert data(n,A0)>0
        transfer(n,A0,h,4*h);positive+=1
    print('literal positive transfers:',positive,'random refined checks:',800,flush=True)
    grids=sum(digit_grid(o,q) for o in [(2,2),(2,3),(3,2),(2,2,2),(2,3,2),(3,3),(2,2,2,2)] for q in (2,3,4))
    print('higher-order digit-grid checks:',grids,flush=True)
    print('PASS: padding, refined charging, general digit-grid construction')


if __name__=='__main__':main()
