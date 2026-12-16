"""Exact finite scalar comparisons for the n<=4t DMP proof.
The graph-theoretic bounds and the infinite-case reduction are in the manuscript.
"""
from math import comb, isqrt, prod
from fractions import Fraction as F

def p(n,t):
    return prod((n+j)//t for j in range(t)) if t else 1

def density(h):
    assert h>=0
    return F(1) if h==0 else min(F(1,2*h+1), F(2,2**h))

def B(m,l,M):
    if l==0:
        return 1
    if l==1:
        return min(3,M)
    return min(M,comb(m,l),comb(m,l).bit_length()*3**l,
               p(m,l) if l<=4 else M)

def bound(m,k,M):
    L0=max(k,0)
    best=M*density(L0-k)
    prefix=F(0)
    for l in range(L0,(m+2)//3+1):
        prefix+=B(m,l,M)*density(l-k)
        best=min(best,prefix+M*density(l+1-k))
    return best

def main():
    assert 64*11*F(243,512)**10+F(4,2**10)<F(1,2)
    assert 2*F(81,128)**2<1 and F(729,1024)<1
    assert F(1,3)<F(64,81)
    assert 5*3**5>4**5
    assert 2**5>5**2
    counts={}
    for m in range(1,160):
        M=isqrt(2**m)
        for k in range(-m-1,(m-1)//4+1):
            s=m-3*k
            Q=F(4**s,3**(s-k))
            if M<Q:
                route='count'
            elif 0<=k<=4 and F(2*B(m,k,M)+M,3)<Q:
                route='parity lift'
            elif bound(m,k,M)<Q:
                route='rank and mod'
            elif (k<0 or 2**(5*k)*5**(m-2*k)<Q**5) and F(M,2)<Q:
                route='edge parity'
            else:
                raise AssertionError((m,k,s,M,Q,bound(m,k,M)))
            counts[route]=counts.get(route,0)+1
    assert counts=={'rank and mod':15991,'count':4,'parity lift':87,'edge parity':37}
    print('PASS',sum(counts.values()),counts)
if __name__=='__main__':
    main()
