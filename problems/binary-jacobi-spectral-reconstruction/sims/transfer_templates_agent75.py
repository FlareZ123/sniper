"""Exact diagnostics for compressed universal collision templates (not completeness)."""
from itertools import product

def words(n):
    return map(''.join,product('01',repeat=n))

def poly(word):
    p,q=(1,),(0,)
    for a in word:
        c=[0]*(len(p)+1)
        for i,b in enumerate(p):
            c[i+1]+=b
            c[i]-=int(a)*b
        for i,b in enumerate(q): c[i]-=b
        p,q=tuple(c),p
    return p

def canon(w): return min(w,w[::-1])

def make(w,S): return '0'+w+''.join(s+w for s in S)+'0'

def separators(m,s):
    if not 1<=s<m: raise ValueError('invalid residue')
    if s==m-1: return ['000']*(s-1)+['010']
    return ['000']*s+['11']*(m-1-s)

N=0; matching=0
for m in range(3,8):
    for s in range(1,m):
        S=separators(m,s)
        for l in range(0,8):
            endpoints=set(); edges=0
            for w in words(l):
                a,b=make(w,S),make(w,S[::-1])
                assert len(a)==len(b)==m*(l+2)+s
                assert poly(a)==poly(b), (m,s,w)
                N+=1
                if w>=w[::-1]:continue
                x,y=canon(a),canon(b)
                assert x!=y and x not in endpoints and y not in endpoints
                endpoints.update((x,y));edges+=1
            assert edges==(2**l-2**((l+1)//2))//2
            matching+=edges
print(f'PASS {N} exact polynomial equalities, {matching} disjoint matching edges')
