"""Exact diagnostics for the all-degree parabolic numerator sieve.
SymPy is used only for integer/rational polynomial algebra. The density-one
sieve and uniform lattice count are analytic theorems, not finite searches.
"""
from fractions import Fraction
from math import gcd, lcm, prod
from random import Random
import sympy as sp

H=sp.symbols('H')
x,y=sp.symbols('x y')

def binomial_derivatives(n):
    p=sp.prod(H+i for i in range(1,n+1)).expand()
    return [sp.Poly((-1)**j*sp.diff(p,H,j)/sp.factorial(j),H) for j in range(n+1)]

def derivative_checks():
    checked=0; modular=0
    for n in range(3,13):
        fs=binomial_derivatives(n)
        for f in fs[1:-1]:
            assert sp.gcd(f,f.diff()).degree()==0
            # Bezout integer resultant supplies the finitely many bad primes.
            A,B,R=sp.gcdex(f,f.diff())
            assert A*f+B*f.diff()==R and R.degree()==0
            checked+=1
            if n<=7:
                coeff=[int(c) for c in f.all_coeffs()]
                def ev(a,m):
                    v=0
                    for c in coeff:v=(v*a+c)%m
                    return v
                for p in (2,3,5,7,11,13,17):
                    for e in (1,2,3):
                        m=p**e
                        roots=[a for a in range(m) if ev(a,m)==0]
                        if e==1:
                            if f.discriminant()%p!=0 and f.LC()%p!=0:
                                assert len(roots)<=f.degree()
                        else:
                            if f.discriminant()%p!=0 and f.LC()%p!=0:
                                assert len(roots)<=f.degree()
                        modular+=len(roots)
    print('squarefree derivatives:',checked,'small prime-power roots examined:',modular)

def factor(n):
    ans={};p=2
    while p*p<=n:
        while n%p==0:ans[p]=ans.get(p,0)+1;n//=p
        p+=1
    if n>1:ans[n]=1
    return ans

def progressions():
    rng=Random(99); checked=0; solutions=0
    for B in range(1,501):
        ff=factor(B)
        M=prod(p**((e+1)//2) for p,e in ff.items())
        for _ in range(5):
            a=Fraction(rng.randrange(-40,41),rng.randrange(1,30)); A,E=a.numerator,a.denominator
            x0=rng.randrange(-50,51)
            roots=[]
            for z in range(B):
                if (z-x0)*(E*(z+x0)+A)%B==0:roots.append(z)
            residues={z%M for z in roots}
            assert len(residues)<=2**len(ff)
            for z in roots:
                for p,e in ff.items():
                    m=p**((e+1)//2)
                    assert (z-x0)%m==0 or (E*(z+x0)+A)%m==0
                solutions+=1
            checked+=1
    print('parabolic progression systems:',checked,'roots:',solutions)

def weighted_root_checks():
    rng=Random(100); checks=0
    for _ in range(120):
        n=rng.randrange(3,9); h=rng.randrange(2,50)
        fs=binomial_derivatives(n)
        a=sp.Rational(rng.randrange(-9,10),rng.randrange(1,9))
        b=sp.Rational(rng.choice([-1,1])*rng.randrange(1,100),rng.randrange(1,13))
        c=sp.Rational(rng.randrange(1,12),rng.randrange(1,9))
        Q=x*x+a*x+b*y+c
        R=sum(rng.randrange(-4,5)*x**i*y**j for i in range(n-1) for j in range(n-1-i)) + 11
        F=sp.Poly(Q*R,x,y)
        # Represent the homogeneous pieces as p_j(h) times rational moments,
        # then clear a common denominator to obtain integral moment coefficients.
        ss={(i,j):coef/fs[i+j].eval(h) for (i,j),coef in F.terms()}
        E=lcm(*(int(v.q) for v in ss.values()))
        ss={ij:int(v*E) for ij,v in ss.items()}
        W=max(i+2*j for i,j in ss)
        J=max(j for i,j in ss if i+2*j==W)
        terms=[(j,coef*int(fs[W-j].eval(h))) for (i,j),coef in ss.items() if i+2*j==W]
        assert len(terms)>=2
        assert sum((-1)**j*coef*b**(J-j) for j,coef in terms)==0
        constant=next(coef for j,coef in terms if j==J)
        assert constant%int(b.p)==0
        checks+=1
    print('weighted-leading rational root/divisor identities:',checks)

if __name__=='__main__':
    derivative_checks();progressions();weighted_root_checks()
