"""Exact beta=1 Jacobi projection anticommutator using ordered-simplex Pfaffians.
Integer weight exponents a,b>=0. Fraction arithmetic only for certification.
"""
from fractions import Fraction as Q
from math import comb
import sympy as sp
import argparse

def pfaffian(A):
    A=[list(map(Q,row)) for row in A]
    n=len(A)
    if n%2: raise ValueError('odd skew matrix')
    v=Q(1)
    for i in range(0,n,2):
        p=next((j for j in range(i+1,n) if A[i][j]),None)
        if p is None: return Q(0)
        if p!=i+1:
            A[i+1],A[p]=A[p],A[i+1]
            for row in A: row[i+1],row[p]=row[p],row[i+1]
            v=-v
        piv=A[i][i+1]; v*=piv
        for j in range(i+2,n):
            for k in range(j+1,n):
                A[j][k]-=(A[i][j]*A[i+1][k]-A[i][k]*A[i+1][j])/piv
                A[k][j]=-A[j][k]
    return v

def poly_mul(a,b):
    c=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def skew_matrix(m,w):
    n=m+m%2
    A=[[Q(0) for _ in range(n)] for _ in range(n)]
    entries=[(i,x) for i,x in enumerate(w) if x]
    for i in range(m):
        for j in range(i+1,m):
            a=Q(0)
            for k,wk in entries:
                for l,wl in entries:
                    a+=wk*wl*(Q(1,(i+k+1)*(i+j+k+l+2))-Q(1,(j+k+1)*(i+j+k+l+2)))
            A[i][j]=a; A[j][i]=-a
        if m%2:
            A[i][m]=sum((wk/Q(i+k+1) for k,wk in entries),Q(0))
            A[m][i]=-A[i][m]
    return A

def expectation(m,a,b):
    w=[Q(0)]*a+[Q((-1)**i*comb(b,i)) for i in range(b+1)]
    norm=pfaffian(skew_matrix(m,w))
    assert norm>0
    points=[]
    # degree 2m. Symmetric integer evaluation avoids very large interpolation abscissae.
    for t in range(-m,m+1):
        v=poly_mul(w,[Q(t*t),Q(-2*t-1),Q(1)])
        points.append(pfaffian(skew_matrix(m,v))/norm)
    # exact Newton interpolation on equally spaced integers.
    x=sp.Symbol('x'); pol=sp.Poly(0,x,domain=sp.QQ); base=sp.Poly(1,x,domain=sp.QQ)
    from math import factorial
    for k in range(2*m+1):
        pol+=base*sp.Rational(points[0].numerator,points[0].denominator)/factorial(k)
        base*=sp.Poly(x-(-m+k),x,domain=sp.QQ)
        points=[b-a for a,b in zip(points,points[1:])]
    pol=sp.Poly(pol,x,domain=sp.QQ)
    assert pol.degree()==2*m and pol.LC()==1
    return pol

def main():
    p=argparse.ArgumentParser();p.add_argument('--mmax',type=int,default=10);p.add_argument('--amax',type=int,default=2);p.add_argument('--bmax',type=int,default=2);p.add_argument('--single',nargs=3,type=int);args=p.parse_args()
    params=[args.single] if args.single else [(m,a,b) for m in range(1,args.mmax+1) for a in range(args.amax+1) for b in range(args.bmax+1)]
    for m,a,b in params:
        f=expectation(m,a,b)
        neg=f.count_roots(-sp.Rational(1,4),0);pos=f.count_roots(0,2)
        okay=neg==m and pos==m and f.gcd(f.diff()).degree()==0 and f.eval(-sp.Rational(1,4)) and f.eval(0) and f.eval(2)
        print(m,a,b,'roots',neg,pos,'OK' if okay else 'FAIL',flush=True)
        if not okay or args.single: print(f.as_expr(),flush=True)
        if not okay: break
if __name__=='__main__':main()
