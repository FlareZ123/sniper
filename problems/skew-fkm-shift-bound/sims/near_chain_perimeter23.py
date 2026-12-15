#!/usr/bin/env python3
"""Perimeter-sensitive near-chain exact diagnostic; not the analytic proof."""
from fractions import Fraction as F
from random import Random
from itertools import product
from long_row_quadratic70 import qbase, cofs, shape, reflected, pmul, mul, endpoints
from near_chain_six23 import construct
import argparse

def perim(ls):
    return max(ls)+len(ls)-1 if ls else 0

def side(lam,mu,next_outer,S,L):
    u=sum(a-b for a,b in zip(lam,mu))
    if not u:return 0
    d=max(lam)-min(mu)+len(lam)-1
    base=S[0][0]; gamma=F(L,L-d*u); n=0
    for a,(P,_) in enumerate(S):
        if not a:continue
        s=lam[len(lam)-a]-next_outer
        H=pmul([[1,F(1,L+j)] for j in range(s)])
        HP=mul(H,P)
        for e in range(1,a+1):
            for j,c in enumerate(HP):
                r=base[j+e] if j+e<len(base) else 0
                assert c<=gamma*d**a*u**e*r
                n+=1
    return n

def check(up,down,oa,ob):
    # up and down are straight partitions in their oriented coordinates.
    k=sum(up)+sum(down)
    if k<2:return 0,0,0
    both=bool(up and down)
    d=max(perim(up),perim(down))
    L=(12 if both else 6)*k*d
    A=L//2
    p=len(up)
    low=list(reversed(down))
    ls=up+[L]+low
    ov=[min(a,b) for a,b in zip(ls,ls[1:])]
    if up:ov[p-1]=oa
    if low:ov[p]=ob
    la,mu=shape(ls,ov)
    if up:assert len(set(mu[:p]))==1
    if low:assert len(set(la[p+1:]))==1
    uv=cofs(la,mu,p); uu,vv=uv
    ct=side(la[:p],mu[:p],la[p],uu,L)
    rv,rvm,nxt=reflected(la[p+1:],mu[p+1:],mu[p])
    ct+=side(rv,rvm,nxt,vv,L)
    Q,B=qbase(la,mu,p,L,uv)
    assert all(int(x)==x for x in Q)
    Q=list(map(int,Q))
    assert all(10*(k-j)*B[j]<=13*k*d*B[j+1] for j in range(k))
    if both:
        assert all(2*b<=5*q<=8*b for q,b in zip(Q,B))
        assert all(5*(k-j)*Q[j]<=26*k*d*Q[j+1] for j in range(k))
    else:
        assert all(3*b<=5*q<=6*b for q,b in zip(Q,B))
        assert all(5*(k-j)*Q[j]<=13*k*d*Q[j+1] for j in range(k))
    f=endpoints(Q,A)
    assert Q[0]>=0 and Q[1]>=k*Q[0]
    assert f[0]>=0 and min(f[2:])>=3*k-2
    return ct,construct(Q,A),int(both)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--samples",type=int,default=200)
    args=parser.parse_args()
    rng=Random(2351215)
    n=ct=words=both=0
    def run(up,down,oa=1,ob=1):
        nonlocal n,ct,words,both
        if sum(up)+sum(down)<2:return
        x,y,z=check(up,down,oa,ob)
        n+=1;ct+=x;words+=y;both+=z
    for _ in range(args.samples):
        up=sorted([rng.randint(1,6) for _ in range(rng.randint(0,5))],reverse=True)
        down=sorted([rng.randint(1,6) for _ in range(rng.randint(0,5))],reverse=True)
        oa=rng.randint(1,up[-1]) if up else 1
        ob=rng.randint(1,down[-1]) if down else 1
        run(up,down,oa,ob)
    for a,b in product(range(1,6),repeat=2):
        up=[a]*b
        for oa in set([1,a]):
            run(up,[],oa,1)
            run([],up,1,oa)
            down=[b]*a
            run(up,down,oa,1)
            run(up,down,oa,b)
    for a,b in [(4,5),(5,5),(3,6),(2,8),(1,30),(30,1)]:
        up=[a]*b
        run(up,[],a)
        run([],up,1,a)
        run(up,[1],a,1)
        run([1],up,1,a)
    print("PASS",n,"oriented straight shapes;",both,"two-sided;",ct,
          "perimeter restoration checks;",words,"exact integer word types")
if __name__=="__main__":main()
