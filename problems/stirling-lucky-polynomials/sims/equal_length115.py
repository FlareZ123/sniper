#!/usr/bin/env python3
"""Structural diagnostics for the all-order equal-adjusted-length theorem."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import factorial, comb
from random import Random
from timing_classes115 import carries,moves,large_layouts,count,random_history


def intervals(c,D):
    q=carries(c);R=[v-int(j<len(c) and c[j]==2) for j,v in enumerate(q)]
    m=[]
    for j,v in enumerate(R):m.append(v-(R[j-1] if j else 0)+(m[j-D] if j>=D else 0))
    assert all(v in (0,1) for v in m),(c,D,m)
    S=[j for j,v in enumerate(m) if v]
    assert all(s+D<len(R) for s in S)
    return S


def component_tiles(c,D):
    S=intervals(c,D);C=[]
    for s in S:
        if not C or s-C[-1][-1]>D:C.append([])
        C[-1].append(s)
    out=[]
    for U in C:
        V=U[:];fixed={};r=u=0
        while len(V)>1:
            gap=V[-1]-V[-2]
            if gap==D:
                fixed[V.pop()]=0;u+=1
            else:
                assert gap==1 and len(V)>=3,(c,D,U,V)
                fixed[V.pop()]=1;fixed[V.pop()]=0;r+=1
        a=V[0]-1;b=U[-1]+D
        t=sum(c[j]==2 for j in range(a,min(b+1,len(c))))
        assert c[a:a+2]==(2,2)
        assert 2*t==b-a+1
        assert t>=r+(u+1)*(D//2)+1
        out.append((U,fixed,r,u,t))
    return out


def scalar_cap(t,blocks,K):
    C=len(blocks);r=sum(z[2] for z in blocks);u=sum(z[3] for z in blocks)
    x=K-r;B=r+u+C-x;z=t-B;o=t-K
    assert 0<=x<=C
    total=Fraction(0)
    for S in combinations(range(C),x):
        S=set(S);d0=2**x;d1=2**(C-x)
        for i,(_,_,r,u,s) in enumerate(blocks):
            d0*=factorial(r+u+(i not in S));d1*=factorial(r+(i in S))
        total+=min(Fraction(factorial(B)*factorial(z),d0),Fraction(factorial(K)*factorial(o),d1))
    return total


def check_word(c,w,all_layout=True,exact=False):
    large=tuple(d for d in w if d>=2);Ds={d-d%2 for d in large}
    if len(Ds)!=1:return None
    D=next(iter(Ds));e=carries(c)[len(c)-1];f=e//2;t=sum(c)//2
    if e<2:return None
    blocks=component_tiles(c,D);C=len(blocks);E=e-1
    assert len(large)==sum(len(U) for U,*_ in blocks)
    assert D//2>=f and blocks[-1][2]>=E//2
    K=sum(d%2 for d in large);B=len(large)-K;x=K-sum(z[2] for z in blocks)
    assert B==sum(z[2]+z[3] for z in blocks)+C-x
    cap=scalar_cap(t,blocks,K);assert cap<=factorial(t-f),(c,w,cap)
    H=large_layouts(c,large) if all_layout else ()
    for h in H:
        by_start={j+d%2:d%2 for j,d in zip(h,large)}
        assert len(by_start)==len(large)
        for U,F,r,u,ti in blocks:
            ordered=[j+d%2 for j,d in zip(h,large) if j+d%2 in U]
            assert ordered==U[::-1]
            assert all(by_start[s]==p for s,p in F.items())
    if exact:assert count(c,w)<=cap
    return len(H),C,sum(z[2] for z in blocks),sum(z[3] for z in blocks),t


def sample_pure(t,e,rng):
    n=2*t-e
    while True:
        twos=set(rng.sample(range(n),t));c=tuple(2 if j in twos else 0 for j in range(n))
        if carries(c)[n-1]==e:return c


def sample_equal(c,D,rng):
    w=[]
    while any(c):
        opts=[(d,j,u) for d,j,u in moves(c) if d<2 or d-d%2==D]
        if not opts:return None
        d,j,c=rng.choice(opts);w.append(d)
    return tuple(w)


def closed(D,k):
    assert k%2==1 and D>=k+1
    return (2,)*(k+1)+(0,2)*((D-k-1)//2)+(0,)*(k+1)


def comb_chain(D,k):
    return (2,2)+(0,2)*(D*k//2-1)+(0,0)


def check():
    rng=Random(1154169);small=0;wide=0;layouts=0;paired=0;singles=0;max_t=0;max_e=0
    for _ in range(12000):
        e=rng.randrange(2,7);t=rng.randrange(e,13);c=sample_pure(t,e,rng);w=random_history(c,rng)
        v=check_word(c,w,True,small<150)
        if v is not None:
            n,C,r,u,t=v;small+=1;layouts+=n;paired+=r;singles+=u;max_t=max(max_t,t);max_e=max(max_e,e)
    for _ in range(600):
        e=2*rng.randrange(1,7);D=e+2*rng.randrange(4)
        # Terminal R staircase, then equal-length comb plateau, with all
        # exterior endpoints paired except possibly the final one.
        c=(2,)*e+(0,2)*((D-e)//2)
        P=[]
        for j in range(rng.randrange(4)):
            if rng.randrange(2):P.append(closed(D,2*rng.randrange(D//2)+1))
            else:P.append(comb_chain(D,rng.randrange(1,4)))
        c=tuple(x for p in P for x in p)+c
        w=sample_equal(c,D,rng)
        if w is None:continue
        L=sum(d>=2 for d in w)
        v=check_word(c,w,L<=10 and sum(c)<=60,wide<20 and L<=6 and sum(c)<=40)
        assert v is not None
        n,C,r,u,t=v;wide+=1;layouts+=n;paired+=r;singles+=u;max_t=max(max_t,t);max_e=max(max_e,e)
    # The universal algebraic inequality, finite diagnostics only; its
    # actual proof is the termwise product inequality in the manuscript.
    scalar=0
    for f in range(1,13):
        for C in range(1,60):
            for j in range(C):
                y=C-1-j;s=f*C+y
                assert comb(C-1,j)*factorial(f+j)*factorial(s)<=factorial(f)*factorial(s+j)
                scalar+=1
    print('small equal-length common words',small,'wide constructed words',wide,'layouts',layouts)
    print('paired tiles',paired,'forced even singletons',singles,'max t',max_t,'max e',max_e,'scalar diagnostics',scalar)
    print('PASS')

if __name__=='__main__':check()
