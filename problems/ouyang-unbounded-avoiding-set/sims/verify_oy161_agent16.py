#!/usr/bin/env python3
"""Exact replay of cyclic order-161 mass-five exclusion.
Numerical DFT is used ONLY to propose an integer Gram factor. The sole PSD
acceptance criterion is exact integer diagonal dominance of its residual.
No solver or floating-point comparison is used for any exclusion decision.
"""
from base64 import b64decode
from collections import Counter
from fractions import Fraction
from itertools import permutations
from math import cos, pi, sqrt, fsum
from pathlib import Path
import gzip, json, subprocess, sys

N=161
SCALE=10**6

def psd_zero_sum(C):
    n=len(C)
    assert all(type(c) is int for c in C)
    assert all(C[i]==C[-i%n] for i in range(n))
    # The following DFT only proposes a certificate. No approximate
    # eigenvalue is a premise of the exact integer test below.
    def dft(v):
        return [fsum(v[t]*cos(2*pi*((t*j)%n)/n) for t in range(n))
                for j in range(n)]
    ev=dft(C)
    d=max(1,int(min(ev[1:])))
    row=sum(C)
    A=[n*c-row+d for c in C] # n*C on the zero-sum subspace
    e=dft(A)
    margin=min(e)/2
    assert margin>0, 'factor discovery failed (not a mathematical decision)'
    roots=[sqrt(v-margin) for v in e]
    rt=[v/n for v in dft(roots)]
    for scale in (1000,10000,100000,1000000):
        R=[round(scale*rt[min(i,n-i)]) for i in range(n)]
        # Gram convolution is exact, with arbitrary-size Python integers.
        residual=[scale*scale*A[h]-sum(R[i]*R[(i+h)%n] for i in range(n))
                  for h in range(n)]
        slack=residual[0]-sum(abs(v) for v in residual[1:])
        if slack>0:return slack
    raise AssertionError('no integer Gram certificate found')

def shifted_min(a,b):
    # Necessary coupled shifted-pair incidence inequalities for k=6.
    qa=[];qb=[]
    for x in range(max(0,2*a-N),a+1):
        e=N-2*a+x
        for y in range(max(0,2*b-N),b+1):
            f=N-2*b+y
            if 4*y<=e*((e-1)//3) and 4*x<=f*((f-1)//3):
                qa.append(x);qb.append(y)
    return (min(qa),min(qb)) if qa else None

SHIFTS={x:shifted_min(x,N+1-x) for x in range(6,(N+1)//2+1)}

def verify_case(z):
    S=z['S'];L=z['L'];T=z['T'];P=z['P'];Q=z['Q'];E=z['E']
    assert len(S)==6 and len(set(S))==6 and all(0<=s<N for s in S)
    assert any((2*a+2*b+c-2*d-2*e-f)%N==0 for a,b,c,d,e,f in permutations(S))
    assert len({(a-b)%N for a in S for b in S if a!=b})==30
    assert type(L) is int
    # M = L*I + triangle terms - pair terms - uniform shift terms
    # - odd-polynomial squares - label-operator square (weights / SCALE).
    C=[0]*N;C[0]=2*L
    for a,b,sg,w in T:
        assert 0<=a<N and 0<=b<N and sg in (-1,1) and type(w) is int and w>0
        for h in (a,b):C[h]+=sg*w;C[-h%N]+=sg*w
        C[(a+b)%N]-=w;C[-(a+b)%N]-=w
    deg=[0]*6
    for i,j,w in P:
        assert 0<=i<j<6 and type(w) is int and w>0
        h=(S[i]-S[j])%N;C[h]-=w;C[-h%N]-=w
        deg[i]+=w;deg[j]+=w
    for h,w in Q:
        assert 0<h<N and type(w) is int and w>0
        C[h]-=w;C[-h%N]-=w
    for terms,w in E:
        assert type(w) is int and w>0 and sum(c for h,c in terms)%2==1
        assert all(type(c) is int and 0<=h<N for h,c in terms)
        for h,c in terms:
            for t,d in terms:C[(h-t)%N]-=2*w*c*d
    for a in S:
        for b in S:C[(a-b)%N]-=2*SCALE
    cert_slack=psd_zero_sum(C)
    # Also certify 20I-L_S^*L_S on centered functions, without trig tests.
    K=[0]*N;K[0]=20
    for a in S:
        for b in S:K[(a-b)%N]-=1
    mix_slack=psd_zero_sum(K)
    ps=sum(w for *_,w in P);qs=sum(w for *_,w in Q)
    U=L+sum(w for *_,w in T)-ps-qs-sum(w for _,w in E)
    assert sum(C)%2==0
    V=-sum(C)//2
    counts=Counter();min_gap=None
    # Delete surplus until x+y=N+1. Reversing sides and negating labels
    # does not change any squared operator or sign correlation.
    for x in range(6,(N+1)//2+1):
        y=N+1-x
        # Centered mixing, m<=x, all terms positive.
        if (6*x*y-N*x)**2>20*x*y*(N-x)*(N-y):
            counts['mixing']+=1;continue
        qq=SHIFTS[x]
        if qq is None:counts['shifted-pair']+=1;continue
        lower=36*N-40*x+120 # integer degree-square lower, both orientations
        rmax=sum(deg)+(x-6)*max(deg) # each r_i>=1, sum r_i=m<=x
        gaps=[]
        for b,q in ((x,qq[0]),(y,qq[1])):
            upper=Fraction(N*U-4*ps+4*rmax+4*(b-q)*qs,SCALE)+Fraction(V*(2*b-N)**2,SCALE*N)
            gaps.append(lower-upper)
        gap=max(gaps)
        assert gap>0,(S,x,y,gaps)
        min_gap=gap if min_gap is None else min(min_gap,gap)
        counts['moment']+=1
    assert sum(counts.values())==76
    print('PASS',S,dict(counts),'min moment gap',min_gap,'Gram slacks',cert_slack,mix_slack)
    return counts,min_gap

def main():
    here=Path(__file__).parent
    path=Path(sys.argv[1]) if len(sys.argv)>1 else here/'oy_weights161_agent16.b64'
    if path.suffix=='.json':data=json.loads(path.read_text())
    else:data=json.loads(gzip.decompress(b64decode(path.read_text())))
    binary=sys.argv[2] if len(sys.argv)>2 else None
    if binary:
        out=subprocess.check_output([binary,str(N),str(N)],text=True).splitlines()
        assert out[0]=='161 2866029 218 34'
        census=[list(map(int,l.split()[2:])) for l in out[1:]]
        assert census==[z['S'] for z in data]
    else:raise SystemExit('Supply exact census executable as second argument')
    assert len(data)==34
    total=Counter();mins=[]
    for z in data:
        c,g=verify_case(z);total.update(c)
        if g is not None:mins.append(g)
    print('EXACT PASS: 34 classes,',sum(total.values()),'side-size pairs;',dict(total),'minimum moment gap',min(mins))
if __name__=='__main__':main()
