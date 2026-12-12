"""Exact symbolic checks of the centered binomial coefficients and recurrence.
Requires SymPy. The proof does not depend on these finite checks.
"""
from sympy import symbols, expand, prod, Rational, Poly, diff, gcd, binomial
from random import Random

H,x,y,w=symbols('H x y w')
checks=0
for n in range(2,31):
    f=Poly(prod(H+i-Rational(n+1,2) for i in range(1,n+1)),H)
    for j in range(n+1):
        assert (f.nth(j)!=0)==((n-j)%2==0)
        checks+=1
    for j in range(n):
        assert gcd(f.diff((0,j)),f.diff((0,j+1))).degree()==0
        checks+=1
    assert f.nth(n)==1 and f.nth(n-1)==0
    assert f.nth(n-2)<0
    checks+=3
print('parity, leading coefficient, consecutive derivative checks:',checks)
rng=Random(3412);tests=0
for n in range(4,13):
    for _ in range(20):
        gamma=rng.choice([-3,-2,-1,1,2,3])
        # Synthetic family: choose arbitrary cofactor pieces in two vars.
        # Recover each piece from lower degree coefficients of Q R.
        R=[expand(sum(rng.randrange(-4,5)*x**j*y**(i-j) for j in range(i+1))) for i in range(n-1)]
        T=Poly(expand((x*x+y+gamma)*sum(R)),x,y,w)
        for i in range(1,n-1):
            t=sum(c*prod(v**a for v,a in zip((x,y,w),p)) for p,c in T.terms() if sum(p)==i)
            assert expand(t-y*R[i-1]-(x*x*R[i-2] if i>=2 else 0)-gamma*R[i])==0
            tests+=1
print('cofactor recursion checks:',tests)
