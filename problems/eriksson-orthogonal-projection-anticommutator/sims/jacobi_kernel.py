"""Exact rational check of the weighted Jacobi kernel for Haar-O projections.
The all-order proof is analytic; this script checks finite examples independently.
"""
from math import factorial
from functools import lru_cache
import sympy as sp
from orth_proj import expectation
import argparse

x,u=sp.symbols('x u')

@lru_cache(None)
def kernel(m,alpha,beta):
    n=m+1
    lam=lambda j:j*(j+alpha+beta+1)
    Q=sp.Poly(u**2-(1+2*x)*u+x*x,u)
    total=sp.Poly(0,x,domain=sp.QQ)
    for j in range(m+1):
        P=sp.Poly(sp.jacobi(j,beta,alpha,2*u-1),u,domain=sp.QQ)
        # Q monic, resultant(Q,P)=P(z)P(w) for z+w=1+2x, zw=x^2.
        product=sp.Poly(sp.resultant(Q.as_expr(),P.as_expr(),u),x,domain=sp.QQ)
        h=sp.Rational(factorial(j+alpha)*factorial(j+beta),(2*j+alpha+beta+1)*factorial(j)*factorial(j+alpha+beta))
        total+=(lam(n)-lam(j))*product/h
    return total.monic()

def check(p,m):
    assert p.degree()==2*m and p.LC()==1
    assert p.eval(-sp.Rational(1,4)) and p.eval(0) and p.eval(2)
    assert p.gcd(p.diff()).degree()==0
    assert p.count_roots(-sp.Rational(1,4),0)==m
    assert p.count_roots(0,2)==m

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--dmax',type=int,default=16);parser.add_argument('--pf-mmax',type=int,default=6);args=parser.parse_args()
    count=0
    for m in range(1,args.pf_mmax+1):
        for a in range(3):
            for b in range(3):
                f=expectation(m,a,b)
                g=kernel(m,2*a+1,2*b+1)
                assert f==g,(m,a,b,f,g)
                check(g,m);count+=1
    print('independent exact Pfaffian/kernel matches:',count,flush=True)
    seen=set();triples=0
    for d in range(2,args.dmax+1):
        for r in range(1,d):
            for s in range(1,d):
                m=min(r,s,d-r,d-s);a=abs(r-s);b=abs(d-r-s);key=m,a,b
                if key not in seen:
                    p=kernel(*key);check(p,m);seen.add(key)
                triples+=1
        print('d',d,'cumulative triples',triples,'distinct',len(seen),flush=True)
    print('all exact Sturm checks passed:',triples,'rank triples;',len(seen),'distinct (m,alpha,beta)',flush=True)
if __name__=='__main__':main()
