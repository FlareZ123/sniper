#!/usr/bin/env python3
"""Exact finite diagnostic for the unbounded whiskered-cycle formula.
Requires SymPy. No floating-point arithmetic; standard monomial counting.
"""
from itertools import product
from sympy import symbols, groebner

def length(k,n,p):
    x=symbols('x:'+str(n))
    polynomials=[a**k for a in x]+[
        sum(x[i]**j*x[(i+1)%n]**(k-1-j) for j in range(k))
        for i in range(n)]
    G=groebner(polynomials,*x,order='grevlex',modulus=p)
    lm=[g.LM(order=G.order).exponents for g in G.polys]
    return sum(not any(all(a<=b for a,b in zip(m,e)) for m in lm)
               for e in product(range(k),repeat=n))

def expected(k,n,p):
    return (k-1)**n+((k-1) if n%2==0 else int(k%p==0))

if __name__=='__main__':
    cases=0
    for k in range(3,6):
        for n in range(3,7):
            for p in (2,3,5,7):
                got=length(k,n,p)
                assert got==expected(k,n,p),(k,n,p,got,expected(k,n,p))
                cases+=1
    print('PASS',cases,'exact cycle lengths')
