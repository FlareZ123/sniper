#!/usr/bin/env python3
"""Exact certificate for consecutive-pair C4 calibration (Agent85).
Uses Agent105's exact local simplex, which checks every returned dual.
The compressed certificate stores only six families of global integer weights.
"""
from fractions import Fraction as Q
from itertools import product
from pathlib import Path
import json,zlib
from c4_common_small105 import simplex

def bins(N,t):
    return [(x,y) for x,y in product(range(N),repeat=2)
            if (N-x-1)*(N-y-1)<=t*N*(2*N-x-y-2)]

def check(N,t,weights):
    E=bins(N,t);M=len(E);assert len(weights)==46*M
    assert all(type(w) is int for w in weights)
    offs=[0,15*M,30*M,34*M,38*M,42*M,46*M]
    FL,FR,DL,DR,WM,PM=[weights[offs[i]:offs[i+1]] for i in range(6)]
    fs=range(1,16);bits=[[f>>i&1 for i in range(4)] for f in range(16)]
    rot=lambda f:(f>>1)|((f&1)<<3)
    cs=list(product(range(2),repeat=2));bestA=None;bestB=None;na=nb=0
    for e,(x,y) in enumerate(E):
        A=[]
        for a,b in cs:
            A.append([int(bits[f][0]==a and bits[f][1]==b) for f in fs]
                     +[-Q((x+p if a else N-x-p)*(y+q if b else N-y-q),N*N) for p,q in cs])
        for a in range(2):
            A.append([int(bits[f][0]==a and bits[f][2]) for f in fs]
                     +[-t*Q(x+p if a else N-x-p,N) for p,q in cs])
        for a in range(2):
            A.append([int(bits[f][1]==a and bits[f][3]) for f in fs]
                     +[-t*Q(y+q if a else N-y-q,N) for p,q in cs])
        A.append([0]*15+[1]*4)
        c=[FL[15*e+f-1]+FR[15*e+f-1] for f in fs]+[DL[4*e+j]+DR[4*e+j] for j in range(4)]
        val=simplex(A,[0]*8+[1],c)
        assert val is not None
        bestA=val if bestA is None else min(bestA,val);na+=1
    for e,(x,y) in enumerate(E):
        for h,(v,w) in enumerate(E):
            for z in range(2):
                if not z and x+w+2<N*(1-t):continue
                F=[f for f in fs if bits[f][1]==z];n=len(F);C=list(product(range(4),repeat=2))
                A=[[1]*n+[-1]*16,
                   [bits[f][0] for f in F]+[-Q(x+cs[j][0],N) for j,k in C],
                   [bits[f][2] for f in F]+[-Q(w+cs[k][1],N) for j,k in C],
                   [bits[f][3] for f in F]+[-t]*16,
                   [0]*n+[1]*16]
                c=[-FL[15*e+f-1]-FR[15*h+rot(f)-1] for f in F]+[
                    -DL[4*e+j]-DR[4*h+k]-WM[4*e+j]*(Q(w+cs[k][1],N)-t)
                    -PM[4*h+k]*(Q(x+cs[j][0],N)-t) for j,k in C]
                val=simplex(A,[0,0,0,0,1],c)
                assert val is not None
                bestB=val if bestB is None else min(bestB,val);nb+=1
    assert (na,nb)==(56,5972)
    assert bestA==Q(96205563807087209,813256000000)
    assert bestB==Q(-59069629913,500000)
    assert bestA+bestB==Q(128101918033753,813256000000)>0
    print('adjacent',na,bestA,'common',nb,bestB,'gap',bestA+bestB)

if __name__=='__main__':
    weights=json.loads(zlib.decompress(Path(__file__).with_name('c4_pair_weights85.zlib').read_bytes()))
    check(8,Q(320029,1000000),weights)
