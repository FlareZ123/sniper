#!/usr/bin/env python3
"""Verify upper local cover and lower Kempe gain bounds using exact arithmetic.
Usage: python3 SigmaDegree4Higher105.py /tmp/cover-executable
The executable is SigmaDegree4Cover105.cpp compiled without NDEBUG.
"""
from fractions import Fraction as F
from math import comb,prod
from itertools import product
from functools import lru_cache
from pathlib import Path
import subprocess,sys
from SigmaSubcubic105 import exp_upper,add,mul,scale

PARENT=Path(__file__).resolve().parent
CODES=[0,1,3,7,10,11,14,15,27,29,31,63,78,79,84,85,87,94,95,118,119,127,238,239,255,511]

def get_upper(p,exe):
    table=subprocess.check_output([sys.executable,str(PARENT/'SigmaDegree4CoverTable105.py'),str(p)])
    data=subprocess.check_output([exe],input=table,text=False).decode()
    out={};pr={};D=10**6;y=(p-1)*D
    for line in data.splitlines():
        a=line.split()
        if a[0]=='C':
            C,j=map(int,a[1:]);assert j==C.bit_count();out[C]=F(0);pr[C]=F(0)
        else:
            n,k,m,z=map(int,a);w=F(1,(n+1)*comb(n,k));out[C]+=F(z,6*y**3)*w;pr[C]+=m*w
    assert list(out)==CODES and set(pr.values())=={F(1)}
    return out

def gain(q,C):
    z=F(0);j=C.bit_count();sub=C
    while True:
        for S in range(64):
            paths=[(i,k) for i in range(3) for k in range(3) if sub>>(3*i+k)&1 and S>>i&1 and S>>(3+k)&1]
            k=len(paths)
            if not k:continue
            caps=[]
            for i,l in paths:
                c=F(1)
                for a,b in paths:
                    if (a,b)==(i,l):continue
                    if a==i or b==l:c+=F(1,q-3)
                    else:
                        first=3 if (sub>>(3*a+l)&1 or sub>>(3*i+b)&1) else 4
                        c+=F(1,(q-first)*(q-3))
                caps.append(c)
            J=F(k,(q-1)**2)/max(caps);x=J/(q-1)
            a=S.bit_count()+sub.bit_count();N=6+j
            z+=(x-x*x/2)/((N+1)*comb(N,a))
        if sub==0:break
        sub=(sub-1)&C
    return z

def refined_gain(q,C):
    @lru_cache(None)
    def local(X,S,deg):
        paths=[(i,j) for i in range(3) for j in range(3,6) if X>>(3*i+j-3)&1 and S>>i&1 and S>>j&1]
        if not paths:return F(0)
        caps=[]
        for i,j in paths:
            c=F(1)
            for a,b in paths:
                if (a,b)==(i,j):continue
                if a==i:c+=F(1,q-deg[b]+1)
                elif b==j:c+=F(1,q-deg[a]+1)
                else:
                    x=q-deg[a]+(X>>(3*a+j-3)&1);y=q-deg[b]+(X>>(3*i+b-3)&1)
                    c+=F(1,max(x*(y+1),y*(x+1)))
            caps.append(c)
        J=max(sum(1/c for c in caps),sum(F(3,2)-c/2 for c in caps) if max(caps)<=3 else F(0))/(q-1)**2
        assert 0<=J<=1;x=J/(q-1)
        return x-x*x/2
    cap=[3-(C>>(3*i)&7).bit_count() for i in range(3)]+[3-(C&(73<<j)).bit_count() for j in range(3)]
    j=C.bit_count();out=F(0);X=C
    while True:
        nx=[(X>>(3*i)&7).bit_count() for i in range(3)]+[(X&(73<<j)).bit_count() for j in range(3)]
        for S in range(64):
            Y=[(i,k) for i in range(3) for k in range(3,6) if X>>(3*i+k-3)&1 and S>>i&1 and S>>k&1]
            if not Y:continue
            V=sorted(set(i for pair in Y for i in pair));N=6+j+sum(cap[i] for i in V);a0=X.bit_count()+S.bit_count()
            for ext in product(*(range(cap[i]+1) for i in V)):
                deg=[1+x for x in nx]
                for i,b in zip(V,ext):deg[i]+=b
                a=a0+sum(ext);m=prod(comb(cap[i],b) for i,b in zip(V,ext));out+=m*local(X,S,tuple(deg))/((N+1)*comb(N,a))
        if not X:break
        X=(X-1)&C
    return out

def ppow(p,n):
    r=(1,)
    for _ in range(n):r=mul(r,p)
    return r
def pprod(*p):
    r=(1,)
    for a in p:r=mul(r,a)
    return r
S=[[1],[0,1],[0,1,1],[0,1,3,1],[0,1,7,6,1]]
def NN(p,d):
    r=()
    for j,c in enumerate(S[d]):
        r=add(r,scale(pprod(*(add(p,(-i,)) for i in range(j)),ppow(add(p,(-j,)),4)),c))
    return r

def K44(q):return sum(c*prod(q-i for i in range(j))*(q-j)**4 for j,c in enumerate(S[4]))
if __name__=='__main__':
    exe=sys.argv[1];K={p:get_upper(p,exe) for p in range(6,11)}
    for q in range(7,10):
        E=F((q-1)**3*(q+1),q**3*(q-2));Q2=F(q*q,q*q-1)*E*E
        worst=F(0)
        for C in CODES:
            if C==511:
                assert K44(q)**2>K44(q-1)*K44(q+1)
                continue
            k=refined_gain(q,C) if q==7 and C in [238,239,255] else gain(q,C)
            G=1+2*k+2*k*k
            f=exp_upper(K[q-1][C])*exp_upper(K[q+1][C]);ratio=f*f/(G*G*Q2)
            assert ratio<1,(q,C,float(ratio));worst=max(worst,ratio)
        print(q,'all 25 non-complete cross patterns PASS; worst squared ratio',float(worst),flush=True)
    x=(10,1);y=(9,1);z=(11,1)
    for d in range(5):
        L=pprod(ppow(x,16),ppow(y,9*d),ppow(z,d))
        R=pprod(ppow(x,8*d),ppow(y,4),ppow(z,4),NN(y,d),NN(z,d))
        a=list(add(L,scale(R,-1)))
        while a and a[-1]==0:a.pop()
        assert a and min(a)>0
        print(d,'degree',len(a)-1,'minimum coefficient',min(a))
    print('PASS: all q>=7')
