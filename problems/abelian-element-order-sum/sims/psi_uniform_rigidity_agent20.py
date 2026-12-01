#!/usr/bin/env python3
"""Uniform across primes, unbounded target exponent, finite source census."""
from psi_allprime_ratio_agent20 import allschemas
from psi_canonical_ratio_agent20 import psi,partitions,materialize
from collections import Counter
from math import gcd,isqrt
import argparse,time

def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def representative(N):
    p=4*N+1
    while not prime(p):p+=1
    return p

def audit(p,N,e0=2,e1=None,lo=0,hi=None):
    assert prime(p) and (p<=4*N or p==representative(N))
    c=Counter();t0=time.monotonic()
    for e in range(e0,(N if e1 is None else e1)+1):
        vals=sorted((psi(h,p),h) for h in partitions(e))
        for i in range(lo,min(len(vals),hi if hi is not None else len(vals))):
            A,x=vals[i]
            for B,y in vals[:i]:
                assert A>B
                M=2*(len(x)+len(y)+1)
                if p!=representative(N) and p>M:continue
                g=gcd(A,B);a,b=A//g,B//g
                c['pairs']+=1
                ranks,term,stats=allschemas(p,a,b)
                assert ranks is not None
                found=set()
                for o,d,K,H,st in stats:
                    c['calls']+=st[1];c['orbitcycles']+=st[3]
                for o,(w,blocks,h) in term:
                    assert not any(per for _,_,per,_ in blocks),(p,e,x,y,'terminal cycle')
                    if w==0:found.add(materialize(p,a,b,o,blocks,h,[0]*len(blocks)))
                assert found=={(x,y)},(p,e,x,y,found)
                c['unique']+=1
    print('PASS',p,N,e0,e1,lo,hi,dict(c),'seconds',round(time.monotonic()-t0,2),flush=True)
    return c

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('N',type=int);ap.add_argument('p',type=int);ap.add_argument('--e0',type=int,default=2);ap.add_argument('--e1',type=int);ap.add_argument('--lo',type=int,default=0);ap.add_argument('--hi',type=int);a=ap.parse_args()
    audit(a.p,a.N,a.e0,a.e1,a.lo,a.hi)
