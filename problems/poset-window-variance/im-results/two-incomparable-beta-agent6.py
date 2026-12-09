#!/usr/bin/env python3
"""Independent exact DP checks of two-incomparable Bernstein theorem."""
from functools import lru_cache
from random import Random
from fractions import Fraction as Q

def counts(pred, x):
    n=len(pred); full=((1<<n)-1)^(1<<x); D=pred[x]
    U=sum(1<<j for j in range(n) if pred[j]>>x&1)
    pp=[p&full for p in pred]
    def ok(s): return s&D==D and not s&U
    def nxt(s):
        rem=full^s
        while rem:
            bit=rem&-rem; rem^=bit; j=bit.bit_length()-1
            if pp[j]&s==pp[j]: yield s|bit
    @lru_cache(None)
    def suf(s): return 1 if s==full else sum(suf(t) for t in nxt(s))
    layer={0:(1,0)}; N=[0]*n; pairs=0
    for k in range(n):
        nn={}
        for s,(e,z) in layer.items():
            if ok(s):
                E=suf(s); N[k]+=e*E; pairs+=z*E; z+=e
            for t in nxt(s):
                ee,zz=nn.get(t,(0,0)); nn[t]=(ee+e,zz+z)
        layer=nn
    return N,pairs,D,U

def extensions(pred, mask):
    @lru_cache(None)
    def rec(s):
        if s==mask:return 1
        total=0; rem=mask^s
        while rem:
            bit=rem&-rem; rem^=bit; j=bit.bit_length()-1
            if pred[j]&mask&s==pred[j]&mask: total+=rec(s|bit)
        return total
    return rec(0)

def check(pred,x):
    N,pairs,D,U=counts(pred,x); n=len(pred); e=sum(N); r=sum((j+1)*N[j] for j in range(n)); tail=[0]
    for j,nj in enumerate(N,1):tail.append(tail[-1]+(r-e*j)*nj)
    assert tail[-1]==0
    for j,nj in enumerate(N,1):
        assert (n+1-j)*tail[j]+j*tail[j-1]<=pairs*nj*j*(n+1-j)
    I=((1<<n)-1)^D^U^(1<<x); bits=[1<<k for k in range(n) if I>>k&1]
    if len(bits)!=2:return
    i,j=bits; ii=i.bit_length()-1;jj=j.bit_length()-1
    a=D.bit_count()+1;b=U.bit_count()+1
    e0=extensions(pred,D);f2=extensions(pred,U);base=e0*f2
    E=Q(extensions(pred,D|I),e0);F=Q(extensions(pred,U|I),f2)
    if pred[jj]&i or pred[ii]&j:
        if pred[ii]&j:i,j=j,i
        r=Q(extensions(pred,D|i),e0);s=Q(extensions(pred,U|j),f2)
        M=r*s; w=r+s+1
        assert E*(a+r)<=(a+1)*r*r
        assert F*(b+s)<=(b+1)*s*s
    else:
        r=[Q(extensions(pred,D|z),e0) for z in bits];s=[Q(extensions(pred,U|z),f2) for z in bits]
        M=r[0]*s[1]+r[1]*s[0];w=sum(r)+sum(s)+2
        assert E*E*(a+r[0])*(a+r[1])<=4*(a+1)**2*r[0]**2*r[1]**2
        assert F*F*(b+s[0])*(b+s[1])<=4*(b+1)**2*s[0]**2*s[1]**2
    assert [Q(N[a-1],base),Q(N[a],base),Q(N[a+1],base)]==[F,M,E]
    assert Q(pairs,base)==w
    assert w*M>=E*(2*F+M)/(a+1)+F*(M+2*E)/(b+1)

def make(d,u,i,chain,rng):
    n=d+u+i+1;x=d;pred=[0]*n;p=rng.random();q=rng.random()
    for j in range(n):
        for k in range(j):
            same=(j<d and k<d) or (j>d+i and k>d+i)
            forced=(j==x and k<d) or (j>d+i and k<=d)
            mixed=(d<j<=d+i and k<d) or (j>d+i and d<k<=d+i)
            if forced or (same and rng.random()<p) or (mixed and rng.random()<q) or (chain and d<k<j<=d+i):
                pred[j]|=(1<<k)|pred[k]
    return pred,x

if __name__=='__main__':
    rng=Random(20261130); total=0
    for n in range(1,15):
        for i in range(min(2,n-1)+1):
            for _ in range(60):
                d=rng.randrange(n-i);u=n-i-1-d
                pred,x=make(d,u,i,rng.randrange(2),rng);check(pred,x);total+=1
        print(n,total,flush=True)
    print('PASS',total,'exact cases')
