#!/usr/bin/env python3
"""Exact diagnostics for the equal-block theorem (not the analytic proof)."""
from math import comb, factorial, prod
from functools import lru_cache

@lru_cache(None)
def choose(n,k):
    return comb(n,k)

def scaled_ehrhart(r,b,X,d):
    """Return (rb)! d^(rb) E_(r^b)(X/d-1), exact integer recurrence."""
    D=[1]+[prod(j*r*X-d*k for k in range(j*r)) for j in range(1,b+1)]
    C=[1]
    for i in range(1,b+1):
        num=sum(choose(r*i,r*j)*D[j]*C[i-j] for j in range(1,i+1))
        q,rem=divmod(num,i)
        assert rem==0,(r,b,X,d,i)
        C.append(q)
    return C[-1]

def literal(r,b,t):
    a=[1]
    for i in range(1,b+1):
        nxt=[0]*(i*r*t+1)
        for s,w in enumerate(a):
            for k in range(s+r*t+1):
                nxt[s+r*t-k]+=w*choose(k+r-1,r-1)
        a=nxt
    return sum(a)

def main(R=16,B=16):
    count=0
    for r in range(1,min(R,8)+1):
        for b in range(1,min(B,8)+1):
            for t in range(4):
                assert scaled_ehrhart(r,b,t+1,1)==factorial(r*b)*literal(r,b,t)
                count+=1
    grids=0; coarse=0
    for r in range(1,R+1):
        for b in range(1,B+1):
            for l in range(r):
                for s in range(1,b):
                    # y=l+s/b; u=1-y/r=(rb-bl-s)/(rb).
                    C=scaled_ehrhart(r,b,r*b-b*l-s,r*b)
                    assert C*(-1)**(b*l+s+1)>0,(r,b,l,s,C)
                    grids+=1
                assert scaled_ehrhart(r,b,l,r)==0,(r,b,l)
                coarse+=1
            assert scaled_ehrhart(r,b,1,1)==factorial(r*b)
        print(f'r={r}: {grids} strict signs, {coarse} coarse zeros',flush=True)
    print(f'PASS {count} independent literal lattice counts, {grids} strict signs, {coarse} coarse zeros')

if __name__=='__main__':
    import sys
    main(*(int(x) for x in sys.argv[1:]))
