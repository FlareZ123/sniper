#!/usr/bin/env python3
"""Exact polynomial certificate for symmetric fringes of bounded size."""
from math import comb, factorial
from sympy.polys.rings import ring
from sympy import ZZ
from functools import lru_cache
import sys
R,p,b,k=ring('p,b,k',ZZ)
S=2*(p+1);L=S+b
@lru_cache(None)
def rising(kind,start,n):
    z={'p':p+1,'S':S,'B':b,'k':k,'Lk':L+k}[kind]+start
    v=R.one
    for j in range(n):v*=z+j
    return v
def certificate(A):
    D=factorial(2*A-2)
    groups={}
    for i in range(A):
      for j in range(A):
        d=2*A-i-j
        for r in range(j+1):
          for t in range(i+1):
            m=r+t
            f=(-1)**m*comb(A,j-r)*comb(A,i-t)*comb(m,r)
            z=f*rising('p',0,r)*rising('p',0,t)*rising('S',m,2*A-2-m)
            groups[d,m]=groups.get((d,m),R.zero)+z
    result=R.zero
    for (d,m),v in groups.items():
        term=R.zero
        for u in range(d,d+m+1):
            f=(-1)**u*comb(d+m,u)*(D//factorial(u-d))
            term+=f*rising('k',d+1,u-d)*rising('B',0,u)*rising('Lk',u,2*A-u)
        result+=v*term
    return result
if __name__=='__main__':
    maxA=int(sys.argv[1]) if len(sys.argv)>1 else 10
    for A in range(1,maxA+1):
        result=certificate(A)
        neg=[(m,c) for m,c in result.items() if c<0]
        print('A=C',A,'terms',len(result),'negative',len(neg),'degree',max(map(sum,result)),flush=True)
        assert not neg and result
