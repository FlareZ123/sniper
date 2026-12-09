#!/usr/bin/env python3
"""Exact combinatorial diagnostics for the normal boundary layer and short switches.
No external packages; numerical comparisons are not proofs of asymptotics.
"""
from collections import Counter
from math import comb, exp, lgamma, log, pi, sqrt
from fractions import Fraction

def zero_sum(n,k):
    """Probability of zero sum of k independent uniforms on [-r,r], n odd."""
    if k==0: return Fraction(1)
    t=k*(n//2)
    return Fraction(sum((-1)**j*comb(k,j)*comb(t-j*n+k-1,k-1)
                        for j in range(t//n+1)), n**k)

def direct_zero_sum(n,k):
    p=Counter({0:1}); r=n//2
    for _ in range(k):
        q=Counter()
        for a,b in p.items():
            for i in range(-r,r+1):q[a+i]+=b
        p=q
    return Fraction(p[0],n**k)

def normal(n,u):
    # The discarded tail is numerically negligible in the displayed diagnostics.
    # All zero-sum probabilities included below are exact rationals.
    vals=[]
    for m in range(1,int(u+12*sqrt(u+1)+30)+1):
        w=exp(3*(m*log(u)-lgamma(m+1)-u))
        vals.append(w*float(zero_sum(n,3*m)))
    return exp(-3*u),sum(vals)

def normal_est(n,u):
    a=2/((2*pi)**1.5*sqrt(3)*sqrt(n*n-1)*u**1.5)
    correction=29/72-(n*n+1)/(20*(n*n-1))
    return a,a*(1+correction/u)

def matchings(n,m):
    r=n//2
    rows=[[(j,3*r-i-j,1<<(i*n+j)) for j in range(n) if 0<=3*r-i-j<n]
          for i in range(n)]
    def rec(i,b,c,mask,d):
        if d<0 or d>n-i:return
        if i==n:
            yield mask;return
        if d>0:yield from rec(i+1,b,c,mask,d-1)
        if n-i>d:
            for j,k,e in rows[i]:
                if not ((b>>j|c>>k)&1):
                    yield from rec(i+1,b|1<<j,c|1<<k,mask|e,d)
    yield from rec(0,0,0,0,m)

def main():
    for n in range(3,14,2):
        for k in range(1,13):assert zero_sum(n,k)==direct_zero_sum(n,k)
        assert zero_sum(n,3)==Fraction(3*n*n+1,4*n**3)
    print('Exact uniform-sum coefficients: PASS (66 direct convolutions)')
    for n in [3,101,1000001]:
        for u in [5,20,50]:
            atom,b=normal(n,u); lead,corrected=normal_est(n,u)
            print('normal',n,u,'relative leading/corrected errors',round(b/lead-1,8),round(b/corrected-1,8))
    gamma=6/(2*pi)**1.5
    for n in [1001,1000001,1000000001]:
        u=(log(n)+1.5*log(log(n)))/3
        atom,b=normal(n,u)
        print('crossover',n,'u',round(u,5),'nonzero/atom',round(b/atom,6),'limit',round(gamma,6))
    for n in [3,5,7,9]:
        full=list(matchings(n,0)); assert full
        print('n',n,'perfect',len(full))
        for m in range(1,min(4,n)):
            ds=Counter(n-m-max((s&t).bit_count() for t in full) for s in matchings(n,m))
            if m==1:assert ds==Counter({0:n*len(full)})
            for h,count in ds.items():
                assert count<=len(full)*(m+h)**(3*h)*n**(m+h//2)
            print('  deficit',m,'minimum h histogram',sorted(ds.items()))
    print('Exact matching distance diagnostics: PASS')
if __name__=='__main__':main()
