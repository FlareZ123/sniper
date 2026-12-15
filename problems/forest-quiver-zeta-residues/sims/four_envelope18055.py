#!/usr/bin/env python3
"""Exact real and 2-adic envelopes for the two-core-vertex A180 transfer."""
from four_transfer18055 import *
from itertools import product
import time,sys,json,collections
Q=1<<64
I0=(0,0);I1=(Q,Q)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    z=(a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]);return min(z)//Q,-(-max(z)//Q)
def inv(a):
    assert a[0]*a[1]>0
    return Q*Q//a[1],-(-Q*Q//a[0])
def div(a,b):return mul(a,inv(b))
def times(a,c):return (a[0]*c,a[1]*c) if c>=0 else (a[1]*c,a[0]*c)
def iprod(xs):
    a=I1
    for b in xs:a=mul(a,b)
    return a
# Enclose rho=2^(1/1089) by consecutive dyadics, exact integer powers.
l=Q;r=Q+Q//512
while r-l>1:
    m=(l+r)//2
    if pow(m,M)<=2*pow(Q,M):l=m
    else:r=m
assert pow(l,M)<2*pow(Q,M)<pow(r,M)
RHO=(l,r)
POW={0:I1,1:RHO}
for i in range(2,7001):POW[i]=mul(POW[i-1],RHO)
for i in range(1,7001):POW[-i]=inv(POW[i])
@lru_cache(maxsize=300000)
def cterm(n,d1,d2):return div(POW[n],mul(sub(I1,POW[d1]),sub(I1,POW[d2])))
def real_coeff(w,case):
    vals=[]
    for bits in product(range(2),repeat=4):
        acc=I0
        for n,d1,d2,c in terms(w,case,bits):acc=add(acc,times(cterm(n,d1,d2),c))
        vals.append(acc)
    return vals
# count class k=1..6 exact; 7/8 odd/even tails; include compulsory121, forbid242-w.
IK={};PK={};FACT={};BASE={};ALLOWED={}
for w in range(1,122):
    allowed=[s for s in range(1,A) if s!=242-w or w==121]
    fs={s:div(sub(I1,POW[-w-s]),sub(POW[M-s],I1)) for s in allowed}
    assert all(0<a<=b<Q for a,b in fs.values())
    assert all(fs[s][1]<fs[t][0] for s,t in zip(allowed,allowed[1:]))
    b=div(sub(POW[M+w+A],I1),sub(POW[A],I1));FACT[w]=fs;BASE[w]=b;ALLOWED[w]=allowed
    if w==121:continue
    rest=[s for s in allowed if s!=121];must=mul(b,fs[121])
    for k in range(1,9):
        if k==1:low=hi=must
        else:
            low=iprod([must,*[fs[s] for s in rest[:k-1]]])
            hi=iprod([must,*[fs[s] for s in rest[-(k-1):]]])
        mag=(low[0] if k<=6 else 0,hi[1]);IK[w,k]=neg(mag) if k%2 else mag
        PK[w,k]=(121+sum(w+s for s in rest[:k-1]),121+sum(w+s for s in (rest[-(k-1):] if k<=6 and k>1 else [] if k==1 else rest)))
TMAX=iprod([BASE[121],*[FACT[121][s] for s in [s for s in range(1,A) if s%11][-9:]]])[1]
XINT=(-TMAX,TMAX)
LOWX=neg(mul(BASE[121],FACT[121][59]))

def horner(cs,v):
    t=list(cs)
    for x in reversed(v):t=[add(t[j],mul(t[j+1],x)) for j in range(0,len(t),2)]
    return t[0]
def valid_interval(cs,v):
    z=horner(cs,v)
    if z[0]>0 or z[1]<0:return False
    # All corners of the multiaffine box; coefficient uncertainty enclosed.
    lo=10**100;hi=-lo
    for x in product(*v):
        a,b=horner(cs,[(i,i) for i in x]);lo=min(lo,a);hi=max(hi,b)
    return lo<=0<=hi

def class_trop(case,w,ks):
    p=[PK[wi,k] for wi,k in zip(w,ks)]
    z=[]
    for bits in product(range(2),repeat=3):
        delta=1210 if not any(bits) else 605-w[2] if case==1 and bits==(0,0,1) else 0
        z.append((delta+sum(1089-q[1] for q,i in zip(p,bits) if i),delta+sum(1089-q[0] for q,i in zip(p,bits) if i)))
    minhi=min(x[1] for x in z)
    if sum(x[0]<=minhi for x in z)<2:return False
    if case==0:
        # All p_i<1089: repeated largest, strictly above the third.
        for i,j,k in ((0,1,2),(0,2,1),(1,2,0)):
            if max(p[i][0],p[j][0],p[k][0]+1)<=min(p[i][1],p[j][1],1088):return True
        # Some p_i>1089: another must equal1089.
        for i,j in product(range(3),repeat=2):
            if i!=j and p[i][1]>=1090 and p[j][0]<=1089<=p[j][1]:return True
        return False
    return True

def boxes(case,w,cs,mode):
    xint=XINT if mode=='high' else LOWX
    eff=[add(a,mul(xint,b)) for a,b in zip(cs[:8],cs[8:])]
    hull=[(min(IK[wi,k][0] for k in range(1,9)),max(IK[wi,k][1] for k in range(1,9))) for wi in w]
    for ka in range(1,9):
        ia=IK[w[0],ka]
        if not (lambda z:z[0]<=0<=z[1])(horner(eff,[ia,*hull[1:]])):continue
        for kb in range(1,9):
            ib=IK[w[1],kb]
            if not (lambda z:z[0]<=0<=z[1])(horner(eff,[ia,ib,hull[2]])):continue
            for kc in range(1,9):
                ks=ka,kb,kc
                if mode=='high' and not class_trop(case,w,ks):continue
                if valid_interval(eff,[ia,ib,IK[w[2],kc]]):yield ks
