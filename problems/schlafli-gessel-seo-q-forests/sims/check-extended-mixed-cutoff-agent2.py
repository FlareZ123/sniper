# Exact rational Bernstein proof of the strengthened permanent D4 cutoff.
import sympy as s
from fractions import Fraction
from math import comb
from itertools import permutations

p,R=s.symbols('p R')
def certificate(w,a,b):
    L=s.Rational(w.numerator,w.denominator)*(12+15*R)
    A={n:s.Poly(s.prod(L+p**(5-n)*(1+(R-p)*p**j) for j in range(n-1)),p,R) for n in range(1,6)}
    for n in (6,7):
        A[n]=s.Poly(s.prod(1+(R-p)*p**j+L*p**(n-5) for j in range(n-1)),p,R)
    t=[[A[1],A[2],A[3],A[4]*p**6],
       [A[2],A[3],A[4],A[5]*p**6],
       [A[3],A[4],A[5],A[6]*p],
       [A[4]*p**6,A[5]*p**6,A[6]*p,A[7]]]
    D=s.Poly(0,p,R)
    for v in permutations(range(4)):
        sign=(-1)**sum(v[i]>v[j] for i in range(4) for j in range(i+1,4))
        term=s.Poly(sign,p,R)
        for i in range(4): term*=t[i][v[i]]
        D+=term
    D=s.Poly(D.as_expr()/p**2,p,R)
    m,n=D.degree(p),D.degree(R)
    T=[[Fraction(0) for _ in range(n+1)] for _ in range(m+1)]
    # substitute p=a+(b-a)*t, R=u, then convert power coefficients
    for (i,j),k in D.terms():
        for l in range(i+1):
            T[l][j]+=Fraction(k)*comb(i,l)*a**(i-l)*(b-a)**l
    P=[[sum(T[k][l]*Fraction(comb(i,k),comb(m,k)) for k in range(i+1)) for l in range(n+1)] for i in range(m+1)]
    B=[[sum(P[i][l]*Fraction(comb(j,l),comb(n,l)) for l in range(j+1)) for j in range(n+1)] for i in range(m+1)]
    mx=max(map(max,B))
    assert m==46 and n==12 and len(D.terms())==502
    assert mx<0
    print('PASS',w,a,b,'degree',m,n,'coefficients',len(B)*len(B[0]),'maximum',mx)

if __name__=='__main__':
    certificate(Fraction(1),Fraction(1,2),Fraction(3,4))
    certificate(Fraction(11,16),Fraction(1,2),Fraction(5,8))
    certificate(Fraction(3,4),Fraction(5,8),Fraction(3,4))
