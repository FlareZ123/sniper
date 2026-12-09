#!/usr/bin/env python3
"""Exact alternating-basis certificate, no numerical sampling.

Usage: python overlap-one-schur-agent2.py [maximum insertion order, default 5]
All polynomial arithmetic uses Python integers via balanced Kronecker encoding.
"""
from collections import defaultdict
from itertools import product
from math import factorial
import sys


def run(limit):
    bound = factorial(limit + 1) * 12 ** (limit * limit) * 2 ** limit
    bits = bound.bit_length() + 3
    radix = 1 << bits
    mask = radix - 1
    half = radix >> 1
    def enc(co):
        return sum(c << (bits*i) for i,c in enumerate(co))
    def digits(p):
        while p:
            x=p & mask
            if x >= half:
                x -= radix
            yield x
            p=(p-x) >> bits
    C=enc([1,3,3]); E=enc([1,6,9,9]); F=enc([1,3,12,9,9])
    hbase=[-C,-E,-F,F,E,C]
    hfinal=[enc([0,1]),enc([1,1,3]),enc([1,4,3,3]),C]

    def lift(old, h):
        k=len(next(iter(old)))
        d=len(h)-1
        types={}; shifts=[]
        for sh in product(range(d+1),repeat=k):
            c=tuple(sh.count(i) for i in range(d+1))
            if c not in types:
                w=1
                for i,j in enumerate(c):w *= h[i]**j
                types[c]=(len(types),w)
            shifts.append((sh,d*k-sum(sh),types[c][0]))
        ws=[w for _,w in types.values()]
        new=defaultdict(int)
        for e,p in old.items():
            if not p:continue
            pw=[p*w for w in ws]
            for sh,x,t in shifts:
                f=(x,)+tuple(a+b for a,b in zip(e,sh))
                g=tuple(sorted(f))
                if any(a==b for a,b in zip(g,g[1:])):continue
                inv=sum(a>b for i,a in enumerate(f) for b in f[i+1:])
                new[g]+=(-pw[t] if inv&1 else pw[t])
        return {e:p for e,p in new.items() if p}

    base={(0,):1}
    for m in range(1,limit+1):
        final=lift(base,hfinal)
        pos=neg=0; minpos=None; degree=0
        for p in final.values():
            for i,c in enumerate(digits(p)):
                if c>0:
                    pos+=1;minpos=c if minpos is None else min(minpos,c);degree=max(degree,i)
                elif c<0:
                    neg+=1
        print(f'm={m} base={len(base)} output={len(final)} degree={degree} positive={pos} negative={neg} minimum={minpos}',flush=True)
        assert neg==0 and pos>0
        if m==limit:break
        raw=lift(base,hbase)
        assert all(p%(m+1)==0 for p in raw.values())
        base={e:p//(m+1) for e,p in raw.items()}

if __name__=='__main__':
    run(int(sys.argv[1]) if len(sys.argv)>1 else 5)
