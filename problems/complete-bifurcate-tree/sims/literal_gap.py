#!/usr/bin/env python3
"""Literal extremal-near-witness checker for a finite insertion invariant.
All words are equality patterns on q colors, with exact (injective) renaming.
The square tests are direct substring equalities, including non-injective halves.
"""
from itertools import permutations
from functools import lru_cache
import sys

Q = int(sys.argv[1]) if len(sys.argv)>1 else 6
P = int(sys.argv[2]) if len(sys.argv)>2 else 6
F = tuple(sys.argv[3:]) if len(sys.argv)>3 else tuple('abacaba abacada abacabda abacdaba abcabdab abcadaca abacbcaba abacbdaba abacdcaba abacdeaba abcadabca abcdaeabcda'.split())
A = 'abcdefghijklmnopqrstuvwxyz'[:Q]

def canon(w):
    seen={}
    return ''.join(seen.setdefault(x,A[len(seen)]) if x not in seen else seen[x] for x in w)

assert all(canon(f)==f and len(set(f))<=Q for f in F)
@lru_cache(maxsize=500000)
def good(w):
    for k in range(1,min(P,len(w)//2)+1):
        if any(w[i:i+k]==w[i+k:i+2*k] for i in range(len(w)-2*k+1)):
            return False
    for f in F:
        h=len(f)
        if any(canon(w[i:i+h])==f for i in range(len(w)-h+1)):
            return False
    return True

def canonical(n,w='',k=0):
    if n==0:
        yield w
        return
    for i in range(min(Q,k+1)):
        yield from canonical(n-1,w+A[i],max(k,i+1))

squares={t+t for k in range(1,P+1) for t in canonical(k)}
near=set()
for f in squares|set(F):
    for i in range(len(f)):
        w=canon(f[:i]+f[i+1:])
        if good(w):
            near.add((w,i))
print('square patterns',len(squares),'additional patterns',len(F),'near witnesses',len(near),flush=True)
assert good('') and good('a')
seen=set(); admissible=0; raw=0; compatible=0
for a,i in sorted(near):
    for b,j in sorted(near):
        if i<j or len(a)-i>len(b)-j:
            continue
        n=len(a)-i+j
        mapping={}; inverse={}
        ok=True
        for x,y in zip(b[:n],a[i-j:]):
            if (x in mapping and mapping[x]!=y) or (y in inverse and inverse[y]!=x):
                ok=False;break
            mapping[x]=y;inverse[y]=x
        if not ok:
            continue
        compatible+=1
        missing=sorted(set(b)-mapping.keys())
        free=[c for c in A if c not in inverse]
        for vals in permutations(free,len(missing)):
            d=mapping|dict(zip(missing,vals))
            w=canon(a+''.join(d[x] for x in b[n:]))
            raw+=1
            key=(w,i)
            if key in seen:
                continue
            seen.add(key)
            if not good(w):
                continue
            admissible+=1
            if not any(good(canon(w[:i]+x+w[i:])) for x in A):
                raise AssertionError('dead gap '+w[:i]+'|'+w[i:])
print('compatible pairs',compatible,'assignments',raw,'canonical unions',len(seen),'admissible',admissible,'dead 0')
