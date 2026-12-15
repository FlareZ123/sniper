#!/usr/bin/env python3
"""Exact transfer coefficient generator at four-way A181 ties (two unit core vertices)."""
from itertools import product
from functools import lru_cache
from collections import defaultdict
M=1089;A=181;N=800;MASK=(1<<N)-1

def terms(weights,case,bits):
    loc=(0,0,1,1) if case==0 else (1,0,0,1)
    opts=[]
    for w,b in zip(weights,bits):
        opts.append(((0,1),(-A,-1)) if b else ((0,-1),(-M-w-A,1)))
    opts.append(((0,1),(-M-121,-1)))
    out=defaultdict(int)
    for parts in product(*opts):
        x=y=0;c=1
        for i,(e,s) in enumerate(parts):
            c*=s
            if i==4 or loc[i]==0:x+=e
            else:y+=e
        num=x+y;dx=3266+x;dt=4354+x+y
        if dx==0 or dt==0:raise ValueError((weights,case,bits,dx,dt))
        if dx<0:num-=dx;dx=-dx;c=-c
        if dt<0:num-=dt;dt=-dt;c=-c
        out[(num,*sorted((dx,dt)))]+=c
    return tuple((num,d1,d2,c) for (num,d1,d2),c in out.items() if c)

def div_binom(poly,e):
    while e<N:
        poly^=poly<<e;poly&=MASK;e*=2
    return poly
@lru_cache(maxsize=300000)
def prod_unit(d1,d2):return div_binom(div_binom(1,d1),d2)
def valunit(ts):
    v=min(t[0] for t in ts);p=0
    for n,d1,d2,c in ts:
        if c%2 and n-v<N:p^=prod_unit(d1,d2)<<(n-v)
    p&=MASK
    if not p:raise ValueError('zero precision')
    k=(p&-p).bit_length()-1
    return v+k,p>>k,N-k

def coeff(weights,case):return [valunit(terms(weights,case,bits)) for bits in product(range(2),repeat=4)]
