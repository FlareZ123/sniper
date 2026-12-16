#!/usr/bin/env python3
"""Exact finite and symbolic checks for the Jacobi full-block theorem.
Run with Python 3 and SymPy, alongside three_full_block_verify.py.
"""
from math import comb
import sympy as s
from three_full_block_verify import gamma, isolate, choose

R,Y,z=s.symbols('R Y z')

def bareiss(A,one,zero,exact_div):
    n=len(A);A=[row[:] for row in A];prev=one;sgn=1
    for k in range(n-1):
        if not A[k][k]:
            i=next((i for i in range(k+1,n) if A[i][k]),None)
            if i is None:return zero
            A[k],A[i]=A[i],A[k];sgn=-sgn
        p=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                A[i][j]=exact_div(p*A[i][j]-A[i][k]*A[k][j],prev)
        for i in range(k+1,n):A[i][k]=zero
        prev=p
    return sgn*A[-1][-1]

def exceptional(q):
    ring=s.polys.rings.ring([R,Y],s.ZZ)[0]
    A=[]
    for i in range(1,q+1):
        a=R+3-2*i
        A.append([ring.from_expr(s.prod(Y-(a+2*h)**2 for h in range(j-1))*
                  s.prod(a+h for h in range(2*j-2,2*q-2))) for j in range(1,q+1)])
    out=bareiss(A,ring.one,ring.zero,lambda a,b:a.exquo(b))
    E=s.Poly(out.as_expr(),Y,R)
    assert E.degree(Y)==q*(q-1)//2
    return E

def determinant(q,E):
    ring=s.polys.rings.ring([R,z],s.ZZ)[0];r,zz=ring.gens
    W=zz*zz-1;alpha=2*r;beta=r*r-1
    j=2*E.degree(Y)
    a,b=ring.one,ring.zero;rows=[(a,b)]
    for n in range(1,j+1):
        a,b=W*a.diff(zz)-beta*b,a+W*b.diff(zz)+alpha*zz*b
        rows.append((a,b))
    H0=ring.zero;H1=ring.zero
    for (k,l),c in E.terms():
        H0+=c*r**l*rows[2*k][0];H1+=c*r**l*rows[2*k][1]
    return (rows[j-1][0]*rows[j][1]-rows[j-1][1]*rows[j][0],
            rows[j-1][0]*H1-rows[j-1][1]*H0)

def bernstein(poly):
    maxz=max(k[1] for k in poly);assert maxz%2==0
    d=maxz//2
    cs=[s.Poly(0,R) for _ in range(d+1)]
    for (a,b),c in poly.items():
        assert b%2==0
        cs[b//2]+=s.Poly(int(c)*R**a,R)
    return [sum((s.Rational(comb(i,k),comb(d,k))*cs[k]
                 for k in range(i+1)),s.Poly(0,R)) for i in range(d+1)]

def shift_positive(poly,cutoff):
    p=poly.clear_denoms()[1];a=[int(x) for x in p.all_coeffs()[::-1]]
    d=len(a)-1
    for k in range(d-1,-1,-1):
        for j in range(k,d):a[j]+=cutoff*a[j+1]
    return a[0]>0 and min(a)>=0

def verify_symbolic(q,cutoff):
    E=exceptional(q);D0,D=determinant(q,E)
    assert all(shift_positive(p,2) for p in bernstein(D0))
    assert all(shift_positive(p,cutoff) for p in bernstein(D))
    print('q',q,'symbolic cutoffs 2,',cutoff,flush=True)

def det_int(A):
    def div(a,b):
        assert a%b==0
        return a//b
    return bareiss(A,1,0,div)

def omega(q,R,m,partial=0):
    return det_int([[choose(m+R+j-i-1-(partial if i==0 else 0),
                             R+2*(j-i)-(partial if i==0 else 0))
                     for j in range(q)] for i in range(q)])

def hpoly(q,R,partial=0):
    n=q*R-partial;D=n-R
    a=[omega(q,R,m,partial) for m in range(1,D//2+2)]
    h=[sum((-1)**i*comb(n+1,i)*a[k-i] for i in range(k+1))
       for k in range(D//2+1)]
    h+=h[:(D+1)//2][::-1]
    for m in range(1,D+2):
        assert omega(q,R,m,partial)==sum(h[k]*choose(m+n-1-k,n)
                                       for k in range(D+1))
    assert h[0]==h[-1]==1 and min(h)>0
    return h

def verify_finite(q,cutoff):
    roots=0
    for R in range(1,cutoff):
        g=gamma(hpoly(q,R));assert all(x>0 for x in g)
        assert isolate([(-1)**i*x for i,x in enumerate(g)])==len(g)-1
        roots+=len(g)-1
    print('q',q,'R 1..',cutoff-1,'certified',roots,'negative simple gamma roots',flush=True)

def partial_three():
    X=s.symbols('X')
    rows=[]
    for i in range(1,4):
        delta=int(i==1);a=R+3-2*i-delta;YY=(X-delta)**2
        rows.append([(a+3)*(a+2)*(a+1)*a,(a+3)*(a+2)*(YY-a*a),
                     (YY-a*a)*(YY-(a+2)**2)])
    J=3*R*Y**2+(R**3+6*R**2-13*R-6)*Y+2*(R-3)*(R-1)*(R+1)
    assert s.expand(s.Matrix(rows).det()-16*R*(R+2)*X*(X+R-1)*J.subs(Y,X**2))==0
    assert s.expand(J.subs(Y,-2)+18*(R**2-2*R-1))==0
    assert s.expand(J.subs(Y,-(R+1)*(R-1))-2*R*(R-1)*(R+1)*(R**2-3*R+6))==0
    for r,g0 in [(1,[1]),(2,[1,4]),(3,[1,13,16])]:
        g=gamma(hpoly(3,r,1));assert g==g0
        assert isolate([(-1)**i*x for i,x in enumerate(g)])==len(g)-1
    print('partial 3R-1: determinant and small ranks exact',flush=True)

if __name__=='__main__':
    partial_three()
    for q,cutoff in [(4,14),(5,35),(6,69)]:
        verify_symbolic(q,cutoff);verify_finite(q,cutoff)
