#!/usr/bin/env python3
"""Exact entropy phase separation for a deletion-robust 7-ary simple skeleton.
Dependencies: finite_pattern_agent9.py, transpose20_agent9.py, transpose49_agent9.py.
All interval comparisons are rational; deterministic full pattern law to n=10.
"""
from collections import Counter
from functools import lru_cache
from fractions import Fraction as Q
from math import factorial, comb
from finite_pattern_agent9 import laws, standardize
from transpose20_agent9 import S,I,iv,logq,em,L,B,pois,show

SIGMA=(2,5,0,3,6,1,4)

def simple(p):
    n=len(p)
    if n<4:return False
    return all(max(p[i:j])-min(p[i:j])!=j-i-1 for i in range(n) for j in range(i+2,n+1) if j-i<n)

def check_deletions(p):
    assert simple(p)
    deleted=[standardize(p[:i]+p[i+1:]) for i in range(len(p))]
    assert all(simple(x) for x in deleted)
    assert len(set(deleted))==len(p)
    return deleted

@lru_cache(None)
def log_int(w):
    assert isinstance(w,int) and w>0
    k=w.bit_length()-1;a=1<<k
    r=iv(Q(w-a,w+a));rr=r*r;term=r;acc=iv(0)
    for j in range(25):
        n=2*j+1
        acc+=2*I(term.lo//n,-((-term.hi)//n))
        term*=rr
    err=2*term/(51*(1-rr))
    return k*logq(Q(2))+I(acc.lo,acc.hi+err.hi)

def exact_entropies(p,N):
    D,W=laws(p,N,True);H=[iv(0),iv(0)]
    for n in range(2,N+1):
        hist=Counter(W[n].values())
        assert factorial(n)*sum(w*c for w,c in hist.items())==D[n]
        # Compute weighted logarithms in a single integer accumulation to
        # avoid unnecessary rounding of individual probability weights.
        lo=hi=0
        for w,c in hist.items():
            v=log_int(w);lo+=w*c*v.lo;hi+=w*c*v.hi
        k=factorial(n);den=D[n]
        E=I(lo*k//den,-((-hi*k)//den))
        H.append(log_int(den)-log_int(k)-E)
        show('H_'+str(n),H[-1])
    return H

def main():
    print('single deletions:',check_deletions(SIGMA),flush=True)
    d=len(SIGMA);H=exact_entropies(SIGMA,10);u=Q(3);t=Q(5)
    # Upper: exact entropy deficits through length 10, trivial zero thereafter.
    up=2*L(u)+1-logq(u)-sum((pois(u,n)*(log_int(factorial(n))-H[n])/u for n in range(2,11)),iv(0))
    # Lower: exact H_n for n<=10; for n>10 use deletion of n-10 ranks.
    f_low=sum((pois(t,n)*H[n]/t for n in range(2,11)),iv(0))
    for n in range(11,20):
        v=H[10]-log_int(comb(n,10));assert v.lo>0
        f_low+=pois(t,n)*v/t
    blo=B(t)/t+f_low
    tail=8*comb(d,2)*em(2*t)
    lower=blo-tail
    for name,x in [('upper A(3)',up),('lower b(5)',blo),('reconstruction tail',tail),('lower A(5)',lower)]:show(name,x)
    assert up.hi*1000<1348*S
    assert lower.lo*1000>1353*S
    print('PASS: A(3) < 1.348 < 1.353 < A(5).')
if __name__=='__main__':main()
