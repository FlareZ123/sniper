#!/usr/bin/env python3
"""Exact rank, gap-moment and C2 checks for rank-coupling-c2-agent6.md."""
from functools import lru_cache
from random import Random
import argparse

def moments(pred,x):
    n=len(pred); full=((1<<n)-1)^(1<<x)
    D=pred[x]; U=sum(1<<i for i in range(n) if pred[i]>>x&1)
    qp=[p&full for p in pred]
    def nxt(s):
        rem=full^s
        while rem:
            b=rem&-rem; rem^=b; j=b.bit_length()-1
            if qp[j]&s==qp[j]: yield s|b
    def ok(s): return s&D==D and not s&U
    @lru_cache(None)
    def suff(s):
        if s==full: return 1,int(ok(s))
        q=r=0
        for t in nxt(s):
            a,b=suff(t); q+=a; r+=b
        return q,(r+q if ok(s) else 0)
    layer={0:(1,0)}; out=[]
    for k in range(n):
        N=L=R=LR=0; nl={}
        for s,(p,l0) in layer.items():
            l=l0+p if ok(s) else 0
            if ok(s):
                q,r=suff(s)
                N+=p*q; L+=l*q; R+=p*r; LR+=l*r
            for t in nxt(s):
                p0,l1=nl.get(t,(0,0))
                nl[t]=p0+p,l1+l
        out.append((N,L,R,LR)); layer=nl
    return out

def posets(n):
    if not n: yield (); return
    for p in posets(n-1):
        for m in range(1<<(n-1)):
            if all(not(m>>j&1) or p[j]&m==p[j] for j in range(n-1)):
                yield p+(m,)

def randpos(n,rng):
    p=rng.random()*.5; pred=[0]*n
    for j in range(n):
        for i in range(j):
            if rng.random()<p: pred[j]|=(1<<i)|pred[i]
    return pred

def check(pred,x):
    o=moments(pred,x); n=len(o); E=sum(z[0] for z in o)
    M1=sum(j*z[0] for j,z in enumerate(o,1))
    c=sum(z[1]+z[2]-2*z[0] for z in o); acc=0
    assert sum(z[1] for z in o)==sum(z[2] for z in o)
    positive_cov=0
    for j,(N,L,R,LR) in enumerate(o,1):
        old=acc; acc+=(M1-E*j)*N
        d=c*N*j*(n+1-j)-2*((n+1-j)*acc+j*old)
        assert d>=0,(pred,x,j,'C2',d)
        if LR*N>L*R: positive_cov+=1
        if j>1:
            N0,L0,R0,_=o[j-2]
            assert L*N0*(j-1)>=L0*N*j,(pred,x,j,'A')
            assert R*N0*(n+2-j)<=R0*N*(n+1-j),(pred,x,j,'B')
    assert acc==0
    return positive_cov

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--exhaustive',type=int,default=6)
    ap.add_argument('--random',type=int,default=1000)
    args=ap.parse_args()
    witness=moments((0,0,1,1,7),2)
    assert witness==[(0,0,0,0),(3,3,8,8),(5,8,8,13),(3,8,3,8),(0,0,0,0)]
    assert witness[2][0]*witness[2][3]-witness[2][1]*witness[2][2]==1
    rng=Random(777); total=positive=0
    for n in range(1,args.exhaustive+1):
        count=0
        for p in posets(n):
            for x in range(n):
                positive+=check(p,x); count+=1
        total+=count
        print('n',n,'pointed posets',count,flush=True)
    for _ in range(args.random):
        n=rng.randrange(8,15); p=randpos(n,rng); x=rng.randrange(n)
        positive+=check(p,x)
    print('PASS',total,'exhaustive and',args.random,'random; positive covariance ranks',positive)
if __name__=='__main__': main()
