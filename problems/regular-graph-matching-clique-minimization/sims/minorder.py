#!/usr/bin/env python3
"""Run after compiling minorder.cpp; exact proof certificates, no floating point."""
from fractions import Fraction as F
from math import gcd, comb
from pathlib import Path
from subprocess import Popen, PIPE
import sys

K=(1,15,45,15)
D=(1,35,455,2733,7776,9536,4044,100)
expected={6:(1,1,1),8:(3,3,2),10:(60,51,4),12:(7849,3276,6),14:(3459386,696344,11)}

def mul(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):r[i+j]+=a*b
    return tuple(r)

def power(p,n):
    r=(1,)
    for _ in range(n):r=mul(r,p)
    return r

def q_certificate(coeff):
    """Return nonnegative R,T with coeff=R+(1+3z+9z^2-9z^3)T."""
    r=list(map(F,coeff));t=[F(0)]*max(0,len(r)-3)
    for j in range(len(r)-1,2,-1):
        if r[j]<0:
            a=-r[j]/9;t[j-3]=a;r[j]=0
            for i,b in enumerate((1,3,9)):r[j-3+i]-=a*b
    assert all(a>=0 for a in r+t)
    prod=mul(t,(1,3,9,-9)) if t else (0,)
    assert tuple((r[i] if i<len(r) else 0)+(prod[i] if i<len(prod) else 0) for i in range(len(coeff)))==tuple(coeff)
    return tuple(r),tuple(t)

def compare(P,n):
    g=gcd(n,6);a=power(P,6//g);b=power(K,n//g)
    assert len(a)==len(b)
    delta=tuple(x-y for x,y in zip(a,b))
    assert delta[:3]==(0,0,0)
    return q_certificate(delta[3:])

def main(executable):
    for n,(ng,np,nmin) in expected.items():
        p=Popen([executable,str(n),'5'],stdout=PIPE,text=True)
        assert tuple(map(int,p.stdout.readline().split()))==(n,5,ng,np)
        minima=[];total=distinct=witnesses=0;previous=None
        # Input is sorted lexicographically, so a later vector cannot dominate
        # an earlier distinct one. Keep the coordinatewise-minimal cover.
        for line in p.stdout:
            *P,m=map(int,line.split());P=tuple(P)
            assert len(P)==n//2+1 and m>0 and (previous is None or previous<P)
            assert P[:3]==(1,5*n//2,comb(5*n//2,2)-n*comb(5,2))
            previous=P;total+=m;distinct+=1
            if n==14 and P==D:
                witnesses+=m;continue
            if any(all(a<=b for a,b in zip(Q,P)) for Q in minima):continue
            minima.append(P)
        assert p.wait()==0 and (total,distinct,len(minima))==(ng,np,nmin)
        assert witnesses==(1 if n==14 else 0)
        print(n,ng,np,len(minima),'double-lobe multiplicity',witnesses,flush=True)
        for P in minima:
            r,t=compare(P,n)
            # At order 14 every other graph is strictly above the clique for
            # 0<z<=c5, including the endpoint; the constant R coefficient suffices.
            if n==14:assert r[0]>0
            print(' ',P[3:],'R[0]=',r[0],'T nonzero=',any(t),flush=True)
    print('All exact polynomial certificates passed.',flush=True)
if __name__=='__main__':main(sys.argv[1] if len(sys.argv)>1 else './minorder')
