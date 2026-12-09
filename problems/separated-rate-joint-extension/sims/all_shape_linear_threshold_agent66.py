#!/usr/bin/env python3
"""Exact identity diagnostics for the unrestricted linear threshold.
The analytic approximation and uniform positivity are proved in the note;
this script tests its two main finite algebra identities.
"""
from fractions import Fraction as Q
from math import factorial, comb
from itertools import product
import random
import sympy as S

def hook(c,q,a,b):
    h=[(c**k+q*(c+1)**k)/(1+q)/factorial(k) for k in range(a+b+2)]
    e=[Q(1)]
    for n in range(1,b+1):
        e.append(sum((-1)**(j-1)*h[j]*e[n-j] for j in range(1,n+1)))
    return sum((-1)**j*h[a+1+j]*e[b-j] for j in range(b+1))

def exact_hook_formula(c,q,a,b):
    g=[Q(1)]
    for k in range(1,b+1):
        g.append(-sum(q/(1+q)*Q((-1)**j,factorial(j))*g[k-j] for j in range(1,k+1)))
    u=[Q(0)]*(b+1)
    for k in range(b+1):
        for j in range(b-k+1):
            u[j]+=g[k]*Q(comb(b-k,j),factorial(b-k))*(c-1)**(b-k-j)*factorial(b)/c**b
    integ=sum(Q(comb(a,i),1)/c**i*u[j]/(i+j+1) for i in range(a+1) for j in range(b+1))
    return Q(1,a+b+1)+q/(1+q)/c*integ

def main():
    count=0
    for c,q,a,b in product([Q(1,2),Q(1),Q(7,3),Q(10)],[Q(1,3),Q(1),Q(3,2)],range(7),range(8)):
        assert hook(c,q,a,b)*factorial(a)*factorial(b)/c**(a+b+1)==exact_hook_formula(c,q,a,b)
        count+=1
    print("Hook integral formula identities:",count)
    rng=random.Random(66)
    count=0
    for r in range(1,9):
        for trial in range(10):
            aa=sorted(rng.sample(range(1,40),r));bb=sorted(rng.sample(range(1,40),r))
            aa=[S.Rational(v,7) for v in aa];bb=[S.Rational(v,11) for v in bb]
            C=S.Matrix([[1/(x+y) for y in bb] for x in aa])
            inv=C.inv()
            for z,w in [(S.Rational(-7,13),S.Rational(8,13)),(S.I,-S.I),(S.Rational(15,13),S.Rational(9,13))]:
                if z in aa or w in bb:
                    continue
                va=S.Matrix([1/(z-x) for x in aa]);vb=S.Matrix([1/(w-y) for y in bb])
                v=0;prefix=1
                for x,y in zip(aa,bb):
                    d=(x+y)/((z-x)*(w-y))
                    v+=d*prefix
                    prefix*=1+(z+w)*d
                assert S.simplify((vb.T*inv*va)[0]-v)==0
                count+=1
    print("Cauchy inverse contraction identities, including z+w=0:",count)

if __name__=="__main__":
    main()
