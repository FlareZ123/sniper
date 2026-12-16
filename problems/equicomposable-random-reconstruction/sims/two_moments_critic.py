#!/usr/bin/env python3
"""Exact small-length diagnostics; no finite census is used in the theorem."""
from collections import defaultdict
from itertools import product
import argparse

def keys(s):
    p = [0]
    for x in s:
        p.append(p[-1] + x)
    moments, full = [], []
    for k in range(1, len(s)+1):
        c = [0]*(k+1)
        for i in range(len(s)-k+1):
            c[p[i+k]-p[i]] += 1
        moments.extend((sum(j*v for j,v in enumerate(c)),sum(j*j*v for j,v in enumerate(c))))
        full.extend(c)
    return tuple(moments), tuple(full)

def poly_mod(a, f):
    a = list(a)
    for j in range(len(a)-1,len(f)-2,-1):
        q = a[j]
        if q:
            for k,v in enumerate(f):
                a[j-len(f)+1+k] -= q*v
    return tuple(a[:len(f)-1])

def cyclotomic(n):
    """Independent exact monic division, no floating-point FFT."""
    fs = {}
    for m in range(1,n+1):
        if n%m: continue
        a = [-1]+[0]*(m-1)+[1]
        for d,f in fs.items():
            if m%d: continue
            q = [0]*(len(a)-len(f)+1)
            for j in range(len(q)-1,-1,-1):
                q[j]=a[j+len(f)-1]
                for k,v in enumerate(f):
                    a[j+k]-=q[j]*v
            assert not any(a)
            a=q
        fs[m]=a
    return fs

def verify_pair(s,t,fs):
    n=len(s)+1
    bs=(0,)+s; bt=(0,)+t
    g=tuple(x-y for x,y in zip(bs,bt))
    h=tuple(bs[i]-bt[n-i] if i else 0 for i in range(n))
    assert all(g[i]==-g[n-i] and h[i]==-h[n-i] for i in range(1,n))
    assert all(a*b==0 for a,b in zip(g,h))
    assert all(not any(poly_mod(g,f)) or not any(poly_mod(h,f)) for f in fs.values())

def main(max_l):
    total=0; witnesses=0; example=None
    for L in range(1,max_l+1):
        groups=defaultdict(list)
        fs=cyclotomic(L+1)
        for s in product((0,1), repeat=L):
            if s>s[::-1]: continue
            m,c=keys(s)
            groups[m].append((s,c))
        count=sum(map(len,groups.values())); total+=count
        nc=sum(len(v) for v in groups.values() if len(v)>1)
        extra=0
        for v in groups.values():
            if len(v)<2: continue
            for i,(s,c) in enumerate(v):
                for t,d in v[:i]:
                    verify_pair(s,t,fs); witnesses+=1
                    if c!=d:
                        extra+=1
                        if example is None: example=(s,t)
        print(f'L={L:2d} reversal_orbits={count:6d} moment_classes={len(groups):6d} confusable_orbits={nc:4d} extra_moment_pairs={extra:4d}',flush=True)
    print(f'PASS reversal_orbits={total} moment_equal_pairs={witnesses} first_strict_example={example}')

if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--max-length',type=int,default=16); main(p.parse_args().max_length)
