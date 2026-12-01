#!/usr/bin/env python3
"""Exact coefficient certificates and independent replay for all (a,b,2)."""
from fractions import Fraction as Q
from math import comb, factorial, prod
from pathlib import Path
from runpy import run_path

class Poly:
    def __init__(self, value=0):
        if isinstance(value, Poly): self.c=value.c.copy()
        elif isinstance(value, dict): self.c={k:v for k,v in value.items() if v}
        else: self.c={(0,0):value} if value else {}
    def __add__(self, other):
        out=self.c.copy()
        for k,v in Poly(other).c.items(): out[k]=out.get(k,0)+v
        return Poly(out)
    __radd__=__add__
    def __neg__(self): return Poly({k:-v for k,v in self.c.items()})
    def __sub__(self, other): return self+-Poly(other)
    def __rsub__(self, other): return Poly(other)+-self
    def __mul__(self, other):
        out={}
        for (i,j),v in self.c.items():
            for (k,l),w in Poly(other).c.items():
                out[i+k,j+l]=out.get((i+k,j+l),0)+v*w
        return Poly(out)
    __rmul__=__mul__
    def __pow__(self,n):
        assert n>=0
        ans=Poly(1)
        for _ in range(n): ans=ans*self
        return ans
    def __eq__(self,other): return self.c==Poly(other).c
    def check_positive(self):
        assert self.c and all(v>0 for v in self.c.values()) and self.c.get((0,0),0)>0
        return len(self.c),min(self.c.values()),self.c[(0,0)]

X=Poly({(1,0):1}); Y=Poly({(0,1):1})

def coeff(b,d):
    a=b+d
    A=(b-1)*a*(d+1)
    B=b**3+2*b*b*d+b*d*d+5*b*d+3*b+d*d-d
    C=b**3+b*b*d+3*b*b+5*b*d+4*b+2*d*d+8*d+4
    D=4*b*(b+1)
    return A,B,C,D

def cert(b,d):
    A,B,C,D=coeff(b,d); s=b+d-1
    B1=3*A*s-B; C1=3*A*s*s-2*B*s+C; D1=A*s**3-B*s*s+C*s-D
    H=4*B*B-12*A*C+3*A*A
    K=A**4-6*A**3*C+2*A*A*B*B+9*A*A*C*C-27*A*A*D*D-6*A*B*B*C+18*A*B*C*D-4*A*C**3+B**4-4*B**3*D+B*B*C*C
    T=B*B-3*A*C+3*A*A; N=9*A*D-B*C-2*A*B
    J=-3*A*N*N-4*B*N*T-(4*C-A)*T*T
    assert J==9*A*K
    return {'A':A,'B':B,'C':C,'D':D,'BC-AD':B*C-A*D,'B1':B1,'C1':C1,'D1':D1,'B1C1-AD1':B1*C1-A*D1,'H':H,'K':K}

def main():
    vals=cert(X+3,Y+1)
    for key in vals:
        if key!='K':print(key,vals[key].check_positive())
    for b,d in [(X+4,Y+1),(Poly(3),Y+3),(Poly(3),Poly(1)),(Poly(3),Poly(2))]:
        print('K',cert(b,d)['K'].check_positive())
    a=X+3
    eq=2*a*(a-1)**2-16*(a+1)*(a-1)+a*(a+3)**2
    assert eq==3*X**3+13*X**2+8*X+4
    print('equal row imaginary bound',eq.check_positive())
    # Independently compare 3x3 flagged polynomial with closed coefficients.
    b=X+2;d=Y;a=b+d; A,B,C,D=coeff(b,d)
    # Compare as polynomials in m by integer evaluations at four distinct m.
    for m in [-2,-1,0,1]:
        M=[[(a+1)*(a+2),(a+2)*(m+a),(m+a)*(m+a+1)],
           [b*(b+1),(b+1)*(m+b),(m+b)*(m+b+1)],
           [2,2*(m+2),(m+2)*(m+3)]]
        det=M[0][0]*(M[1][1]*M[2][2]-M[1][2]*M[2][1])-M[0][1]*(M[1][0]*M[2][2]-M[1][2]*M[2][0])+M[0][2]*(M[1][0]*M[2][1]-M[1][1]*M[2][0])
        assert det==A*m**3+B*m*m+C*m+D
    for m in [-2,-1,0,1]:
        eq=coeff(a,Poly(0)); val=sum(c*m**(3-i) for i,c in enumerate(eq))
        assert val==(m+a)*((a*a-a)*m*m+(a*a+3*a)*m+4*a+4)
    # Replay original determinant and word-DP, independent of the identities above.
    ns=run_path(str(Path(__file__).with_name('double-hook-agent28.py')))
    order_count=ns['order_count'];row_word_poly=ns['row_word_poly'];roots=ns['all_roots_closed']
    dc=dp=0
    for a in range(2,31):
        for b in range(2,a+1):
            shape=(a,b,2);A,B,C,D=coeff(b,a-b)
            def omega(m):
                return Q(prod(range(m,m+a))*prod(range(m+1,m+b))*(A*m**3+B*m*m+C*m+D),2*factorial(a+2)*factorial(b+1))
            for m in range(1,8):
                assert omega(m)==order_count(shape,m),(shape,m)
                dc+=1
            if a<=15:
                n=sum(shape);h=max(a,b+1,4);dg=n-h
                f=[sum((-1)**i*comb(n+1,i)*omega(k-i+1) for i in range(k+1)) for k in range(dg+1)]
                assert f==row_word_poly(shape),(shape,f)
                # Coefficients are positive; root interval [-B,0] by Cauchy bound.
                bound=1+max(abs(v/f[-1]) for v in f[:-1]) if dg else 1
                assert roots(f,-bound,0),(shape,f)
                dp+=1
    print(f'{dc} determinant counts, {dp} independent tableau-DP and exact h* root comparisons: PASS')

if __name__=='__main__':main()
