#!/usr/bin/env python3
"""Exact scalar checks for all-rank separated-output mark-budget theorem.
No sampling, no floating-point positivity decisions.
"""
from fractions import Fraction as F
from math import factorial, comb, prod
from itertools import permutations
from functools import lru_cache

@lru_cache(None)
def cmax(n): return F((n+1)**(n-1), factorial(n)**2)
@lru_cache(None)
def dmax(n): return F(n**n, factorial(n)**2)
@lru_cache(None)
def averages(n):
    p = tuple(permutations(range(1,n+1)))
    return (sum(prod(F(l+q,(l+1)*q) for l,q in enumerate(v,1)) for v in p)/len(p),
            sum(prod(F(l+q-1,l*q) for l,q in enumerate(v,1)) for v in p)/len(p))

def c(n): return averages(n)[0] if n<=6 else cmax(n)
def d(n): return averages(n)[1] if n<=6 else dmax(n)

def closed(dg,G,s,ghost):
    H=G+1; A=dg+s; B=(dg-s+1)*(dg-s+2) if s<dg else 0
    q=F(A,H)
    terms=[prod(range(s-i+1,s+1))*F(A,s*H)**i for i in range(1,s+1)]
    reg=sum(c(i)*t for i,t in enumerate(terms,1))
    rep=sum(min(F(comb(i,2)*B*A**(i-2),H**i),F(2**i*prod(range(dg-i+1,dg+1)),H**i)) for i in range(2,dg+1))
    extra=max(((d(i)-c(i))*t for i,t in enumerate(terms,1)),default=F(0)) if ghost else 0
    return min(sum(q**i for i in range(1,dg+1)),reg+rep+extra)

def tail(q):
    return sum(c(i)*q**i for i in range(1,7))+cmax(7)*q**7/(1-F(3,8)*q)

def extra_tail(q):
    return max([(d(i)-c(i))*q**i for i in range(1,7)]+[dmax(7)*q**7])

def rising_bound(dg,G):
    t=F(1);out=F(0)
    for i in range(1,dg+1):
        t*=F(2*(dg-i+1),G+i+1)
        out+=t
    return out

def main():
    cases=0; large=0; low=0
    for ghost, c0, start, M in [(False,F(33,10),65,20),(True,F(17,5),70,50)]:
        mx=F(0)
        for dg in range(2,M):
            G=(c0*dg).__ceil__()
            for s in range(1,dg+1):
                b=closed(dg,G,s,ghost); assert b<=1,(ghost,dg,G,s,b);mx=max(mx,b);cases+=1
        print('ghost=',ghost,'finite max=',float(mx),'through',M-1)
        mx=F(0)
        for i in range(start,100):
            l=F(i,100);u=F(i+1,100);q=(1+u)/c0
            b=(1-l+F(1,M))*(1-l+F(2,M))/c0**2/(1-q)**3
            bound=tail(q)+b+(extra_tail(q) if ghost else 0)
            assert bound<=1,(ghost,i,bound);mx=max(mx,bound);large+=1
        print('ghost=',ghost,'infinite interval max=',float(mx),'from',M)
    for dg in range(3,13):
        G=4*dg-(5 if dg<9 else 6)
        assert rising_bound(dg,G)<=1;low+=1
    assert F(2,5)+F(1,3)+2*F(2,15)==1
    assert 2*F(2,5)+2*F(4,42)<1
    assert 2*F(2,6)+2*F(4,30)<1
    print('finite shape bounds:',cases,'infinite intervals:',large,'small rising bounds:',low,'PASS')
if __name__=='__main__':main()
