#!/usr/bin/env python3
"""Independent exact bitmask parking counts, integer chain Mobius differences."""
from itertools import product
from math import comb, factorial
from functools import lru_cache

@lru_cache(None)
def transitions(n, mask, r):
    out = {}
    for a in range(n):
        p = next((p for p in range(a, max(-1, a-r-1), -1)
                  if not mask & (1 << p)), None)
        if p is None:
            p = next((p for p in range(a+1, n) if not mask & (1 << p)), None)
        if p is not None:
            q = mask | (1 << p)
            out[q] = out.get(q, 0) + 1
    return tuple(out.items())

def count(b):
    n = len(b)
    d = {0: 1}
    for r in b:
        e = {}
        for mask, w in d.items():
            for q, mult in transitions(n, mask, r):
                e[q] = e.get(q, 0) + w*mult
        d = e
    return d.get((1 << n)-1, 0)

def contained(d):
    return (d+1)**(d-1) if d else 1

def cubic(b):
    n = len(b)
    prev = [1]
    for i, r in enumerate(b, 1):
        cur = [1]
        for j in range(1, i+1):
            cur.append((prev[j] if j<i else 0)+sum(
                min(j,p+r)*contained(j-p)*comb(i-p,j-p)*prev[p-1]
                for p in range(1,j+1)))
        prev = cur
    return prev[n]

def one_special(n,j,r):
    def P(m,t):
        assert 0<=t<=m
        return (t+1)*(m+1)**(m-t-1) if t<m else 1
    return (n+1)**(n-1)+sum(comb(j-1,l)*contained(l)*min(r,l)*sum(
        comb(n-j,t)*(l+1)**t*P(n-l-1,t) for t in range(n-j+1))
        for l in range(1,j))

def support(b):
    h=0
    for t in b:
        h += 1 if not t else -t
        if h<0:
            return False
    return True

def main():
    M=[1,1]
    for n in range(2,11):
        M.append(M[-1]+sum(M[j]*M[n-2-j] for j in range(n-1)))
    total=0
    for n in range(1,9):
        strides=[factorial(i) for i in range(n)]
        bs=list(product(*(range(i) for i in range(1,n+1))))
        vals=[0]*factorial(n)
        for b in bs:
            ix=sum(t*s for t,s in zip(b,strides))
            v=count(b)
            assert v==cubic(b), (n,b,v,cubic(b))
            vals[ix]=v
        for i,s in enumerate(strides):
            for ix in range(len(vals)-1,-1,-1):
                if ix//s%(i+1):
                    vals[ix]-=vals[ix-s]
        pos=binary=0
        for b in bs:
            v=vals[sum(t*s for t,s in zip(b,strides))]
            assert v>=0 and (v>0)==support(b), (n,b,v)
            pos+=v>0
            binary+=(v>0 and max(b)<=1)
        assert pos==M[n] and binary==comb(n,n//2), (n,pos,binary)
        total+=len(bs)
        print(n,len(bs),pos,binary,flush=True)
    one=0
    for n in range(2,11):
        for j in range(2,n+1):
            for r in range(1,j):
                b=[0]*n
                b[j-1]=r
                assert count(b)==one_special(n,j,r), (n,j,r)
                one+=1
    print('PASS',total,'strategy counts and mixed coefficients;',one,'one-special counts')

if __name__=='__main__':
    main()
