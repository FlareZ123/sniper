#!/usr/bin/env python3
"""Finite scalar gates for 3<=D<40, 751 D/1000<k<=4D/5.
No graph enumeration; all arithmetic is integer or Fraction.
"""
from fractions import Fraction as Q
from itertools import product
from math import isqrt

PAIRS=[(D,k) for D in range(3,40)
       for k in range(751*D//1000+1,4*D//5+1)]

def singleG(D,k,i,j,X,Y):
    return (D-2)*(1-i*X-j*Y)**2-(X+Y)*(k-1-i*i*X-j*j*Y)

def corner(D,k,i,j):
    U=Q(1,max(D,2*(i+1))-1);V=Q(1,max(D,2*(j+1))-1)
    if i*U+j*V>1:return False
    if (D-2)*(1-i*U-j*V)**2 >= (U+V)*(k-1):return True
    return (singleG(D,k,i,j,U,V)>=0 and
            2*i*i*U+(i*i+j*j)*V<=k-1 and
            (i*i+j*j)*U+2*j*j*V<=k-1)

def leaf_degree_ok(D,k,x,h,a):
    # x is the total cut-degree of the center (includes a central singleton,
    # if present). The other cut incidence at this bundle's center is x-h.
    return ((D-2)*(a-x)**2*(a-2*h) <
            2*(D*(h-1)+a-2*h)*((k-h)*(a-h)-(x-h)**2))

def central_rows(D,k,x,y):
    # x+y=k-1; central cut degrees are x+1,y+1.
    def side(x):
        for h in [x]+list(range(2,x//2+1)):
            for a in range(max(D,2*(x+1)),2*h+8*D*(k-h)//(D-2)+1):
                if leaf_degree_ok(D,k,x+1,h,a):yield h,a
    for (h,a),(j,b) in product(side(x),side(y)):
        if singleG(D,k,x,y,Q(1,a-1),Q(1,b-1))<0:
            yield (D,k,x,y,a,b,h,j)

def poly_add(f,g):return tuple(x+y for x,y in zip(f,g))
def poly_scale(f,c):return tuple(c*x for x in f)
def poly_mul(f,g):
    return tuple(sum(f[i]*g[n-i] for i in range(n+1)) for n in range(3))
def theta_poly(a,b,h,j):
    # Central label 1; p_a,p_b have label 2. Variable z=1/m.
    Ra=1-Q(2,a);Rb=1-Q(2,b);C=1-Q(1,a)-Q(1,b)
    p0=(Q(1,a)+Q(1,b),Q(-1),Q(0))
    fa=(h*(1-Q(2*h,a))/Ra,2*h*h/Ra,Q(0))
    fb=(j*(1-Q(2*j,b))/Rb,2*j*j/Rb,Q(0))
    fsum=poly_add(fa,fb);fdiff=poly_add(fa,poly_scale(fb,-1))
    return poly_add(poly_add(poly_mul(p0,p0),poly_scale(poly_mul(p0,fsum),2*C)),
                    poly_add(poly_scale(poly_mul(fdiff,fdiff),C*C),(Q(-1),Q(0),Q(0))))
def rational_roots(poly):
    c,b,a=poly
    if a==0:
        if b==0:
            assert c!=0, 'identically zero polynomial'
            return []
        return [-c/b]
    dis=b*b-4*a*c
    if dis<0:return []
    n=isqrt(dis.numerator);d=isqrt(dis.denominator)
    if n*n!=dis.numerator or d*d!=dis.denominator:return []
    return [(-b+Q(n,d))/(2*a),(-b-Q(n,d))/(2*a)]

def iso_degree_ok(D,k,g,b):
    return (D-2)*(b-g)*(b-2*g)<2*(k-g)*(D*(g-1)+b-2*g)

def mixed_unequal(D,k):
    r0=1-Q(2,D)
    for x in range(4,k-1):
        g=k-x
        if 4*g<=D:continue
        for h in range(2,x//2+1):
            j=x-h
            for a in range(max(D,2*x),2*h+8*D*(k-h)//(D-2)+1):
                if not leaf_degree_ok(D,k,x,h,a) or not leaf_degree_ok(D,k,x,j,a):continue
                Ra=1-Q(2,a)
                for b in range(max(D,2*g),2*g+2*D*x//(D-2)+1):
                    if b==a or not iso_degree_ok(D,k,g,b):continue
                    if 2*Q(x,a)+2*Q(g,b)<=1:continue
                    Rb=1-Q(2,b);A=a-x;B=b-g;C=2*a-x
                    S=r0/(1+Q(A*B,A+B))+Ra/x+r0/(2+Q(B*C,B+C))
                    if 2*Rb<=(b-2*g)*S:continue
                    yield (D,k,h,j,g,a,b)

def certify():
    assert len(PAIRS)==38
    expected_disjoint=[(5,4,1,1),(9,7,2,3),(10,8,2,4),(10,8,3,3)]
    disjoint=[(D,k,i,j) for D,k in PAIRS for i in range(k-1)
              for j in range(i,k-1-i) if not corner(D,k,i,j)]
    assert disjoint==expected_disjoint,disjoint
    assert all(i>0 and j>0 and i+j==k-2 for D,k,i,j in disjoint)
    rows=[row for D,k in PAIRS if (D-k)**2*(D-2)<2*(k-1)*(D-1)
          for x in range(2,(k-1)//2+1) for row in central_rows(D,k,x,k-1-x)]
    n=0;split=0
    for D,k,x,y,a,b,h,j in rows:
        assert D>=9
        if h!=x or j!=y:
            assert a==b==D and (h==x or j==y)
            split+=1;continue
        roots=rational_roots(theta_poly(a,b,h,j))
        assert all(r<=0 or (1/r).denominator!=1 or 1/r<a+b+h+j for r in roots), (D,k,h,j,a,b,roots)
        n+=1
    assert (split,n)==(5,24)
    assert not [row for D,k in PAIRS for row in mixed_unequal(D,k)]
    assert [(D,k) for D,k in PAIRS if D<9]==[(5,4)]
    print('PASS singleton finite gates',len(PAIRS),'pairs',len(disjoint),
          'disjoint residuals (C4)',split,'split stars',n,'theta polynomials')
    print('PASS unequal-degree mixed finite gates: no residuals')
if __name__=='__main__':certify()
