#!/usr/bin/env python3
"""Exact low-prime arithmetic for the cubic-density cardinality theorem."""
from math import isqrt

def need(m):
    return (m+1)**2//4+1

def tri(n):
    return n*(n+1)//2

def check():
    count=0
    for p in range(5,25,2):
        r=(isqrt(4*p-3)-1)//2
        for m in range(2*p-1,p*p+1):
            if need(m)>(p**3+1)//2:
                break
            for a in range(1,isqrt(4*p)+1):
                b=max((p+1)//2,need(a))
                if b>=p or 2**a<(p+1)//2:
                    continue
                q,s=divmod(m-a,p-2)
                assert q+int(s>0)<=p-r,(p,m,a,'layer size')
                z=1+(p-2-s)*tri(q)+s*tri(q+1)
                assert b*z>=need(m),(p,m,a,'layer product')
                count+=1
    assert count==1947
    print('PASS cubic-density small scalar rows:',count)

if __name__=='__main__':
    check()
