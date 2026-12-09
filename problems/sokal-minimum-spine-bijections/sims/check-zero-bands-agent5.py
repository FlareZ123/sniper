#!/usr/bin/env python3
"""Exact recurrence replay; requires SymPy. Not the proof of the unbounded theorem."""
from itertools import combinations
from functools import lru_cache
from sympy import ZZ
from sympy.polys.rings import ring
from fractions import Fraction

def moments(N, g, R, x):
    row=[R.one]; F=[R.one]
    for n in range(1,N+1):
        out=[R.zero]*(n+1)
        for i,v in enumerate(row):
            w=v
            for j in range(i,-1,-1):
                out[j+1]+=w
                if j: w*=g(j)
        row=out
        F.append(sum((v*x**j for j,v in enumerate(row)),R.zero))
    return F

def minor_factory(F,R):
    @lru_cache(None)
    def det(I,J):
        if not I: return R.one
        return sum(((-1)**k*F[I[0]+j]*det(I[1:],J[:k]+J[k+1:]) for k,j in enumerate(J)),R.zero)
    return det

def check_weights():
    R,x=ring('x',ZZ); checks=0; inequalities=0
    for g in [lambda i: 1,lambda i:i,lambda i:i+1,lambda i:i+7,lambda i:i*i,lambda i:2**i]:
        F=moments(12,g,R,x); det=minor_factory(F,R)
        for r in range(1,5):
            lists=list(combinations(range(6),r))
            for I in lists:
                for J in lists:
                    s=I[0]+J[0]; D=det(I,J); low=r-(s==0)
                    for k in range(low,low+2+(s>=2)+(s>=3)):
                        assert D.get((k,),0)>=0,(I,J,k,D)
                        checks+=1
        m=[F[n+1].get((1,),0) for n in range(11)]
        md=minor_factory([R(v) for v in m],R)
        def d(I,J):
            return int(md(I,J).get((0,),0))
        for r in range(1,4):
            for s in (1,2):
                I0=tuple(range(r)); J0=tuple(range(s,s+r)); base=d(I0,J0)
                baseA=d(I0,(s-1,)+J0[1:]); ratio=Fraction(baseA,base)
                trace_bound=Fraction(r*(r+1),2*g(1)) if s==1 else Fraction(r*(r+2),6*g(1))
                assert ratio<=trace_bound
                for I in combinations(range(5),r):
                    for J in combinations(range(1,6),r):
                        if I[0]+J[0]<s:continue
                        D=d(I,J); A=0
                        for k in range(r):
                            if k and J[k]-1==J[k-1]:continue
                            A+=d(I,J[:k]+(J[k]-1,)+J[k+1:])
                        assert D>0 and Fraction(A,D)<=ratio,(I,J,s,A,D,ratio)
                        inequalities+=1
    print(f'PASS {checks} exact low-band coefficients, {inequalities} arbitrary-gap inverse-trace comparisons')

def check_intercept():
    R,x,c=ring('x,c',ZZ); F=moments(6,lambda i:i+c,R,x)
    D=minor_factory(F,R)(tuple(range(4)),tuple(range(4)))
    target=(x**3*(c+1)**3*(c+2)**2*(c+3)**2*(c+4)*(c+5)
      +3*x**4*(c+1)**2*(c+2)**2*(c+3)*(c+4)**2
      +3*x**5*(c+1)*(c+2)*(c+3)*(c+4)*(c**2+5*c+2)
      -x**6*(c+2)*(c+3)*(c**3-4*c**2-28*c-2)
      +x**7*c*(c**3+3*c**2+10*c+26)+2*x**8*c)
    assert D==target
    print('PASS exact symbolic principal order-four intercept obstruction')

if __name__=='__main__':
    check_intercept();check_weights()
