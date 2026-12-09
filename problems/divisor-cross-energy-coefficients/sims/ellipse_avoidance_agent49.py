#!/usr/bin/env python3
"""Exact ellipse-avoidance tests for positive unequal pair coefficients.
Python 3 + SymPy. Integers (A,B,C,b,M) represent (A,B,C,b)/M.
"""
from math import comb,lcm
from fractions import Fraction as F
import sympy as s
from itertools import permutations
x,y=s.symbols('x y')

def power_parts(z,n):
    return (sum((-1)**(j//2)*comb(n,j)*z**j for j in range(0,n+1,2)),
            sum((-1)**(j//2)*comb(n,j)*z**j for j in range(1,n+1,2)))

def phase_poly(A,B,C,b,M,st=1,su=1):
    assert min(A,B,C,M)>0 and B!=C and A<B+C and 0<=b<M
    dx=(1+x*x)**10
    r10,i10=power_parts(x,20);r2,i2=power_parts(x,4)
    r7,i7=power_parts(x,14);r1,i1=power_parts(x,2)
    # t=st*(1+i*x)^2/(1+x^2); W=(nr+i ni)/(8 M dx)
    nr=s.expand(2*M*r10-10*M*r2*(1+x*x)**8-st*b*(r7*(1+x*x)**3+7*r1*(1+x*x)**9))
    ni=s.expand(2*M*i10+10*M*i2*(1+x*x)**8-st*b*(i7*(1+x*x)**3+7*i1*(1+x*x)**9))
    k0=s.expand((B*B+C*C)*(nr*nr+ni*ni+64*A*A*dx*dx)-64*(B*B-C*C)**2*dx*dx)
    k1r=s.expand(-16*A*(B*B+C*C)*dx*nr-2*B*C*(nr*nr-ni*ni))
    k1i=s.expand(16*A*(B*B+C*C)*dx*ni-4*B*C*nr*ni)
    k2r=s.expand(32*A*B*C*dx*nr); k2i=s.expand(32*A*B*C*dx*ni)
    k3r=s.expand(-128*A*A*B*C*dx*dx)
    u1r,u1i=power_parts(y,2);u2r,u2i=power_parts(y,4);u3r,u3i=power_parts(y,6)
    H=s.Poly(k0*(1+y*y)**3+su*(k1r*u1r-k1i*u1i)*(1+y*y)**2+
             (k2r*u2r-k2i*u2i)*(1+y*y)+su*k3r*u3r,x,y,domain=s.ZZ)
    # H=64 M^4 (1+x^2)^20 (1+y^2)^3 * g_W(u).
    return H

def transform_axis(a):
    m=len(a)-1; n=len(a[0])
    p=[[sum(a[i][j]*comb(i,k)*(-1)**(i-k)*2**k for i in range(k,m+1)) for j in range(n)] for k in range(m+1)]
    L=lcm(*(comb(m,k) for k in range(m+1)))
    return [[sum(p[k][j]*comb(i,k)*(L//comb(m,k)) for k in range(i+1)) for j in range(n)] for i in range(m+1)]

def transpose(a):return list(map(list,zip(*a)))

def bernstein(H):
    m,n=H.degree(x),H.degree(y)
    a=[[int(H.coeff_monomial(x**i*y**j)) for j in range(n+1)] for i in range(m+1)]
    return transpose(transform_axis(transpose(transform_axis(a))))

def split(a):
    # Exact de Casteljau at midpoint; common positive scale 2^degree.
    m=len(a)-1; l=[];r=[];w=a
    for k in range(m+1):
        l.append([v << (m-k) for v in w[0]])
        r.append([v << (m-k) for v in w[-1]])
        w=[[p+q for p,q in zip(w[i],w[i+1])] for i in range(len(w)-1)]
    return l,r[::-1]

def certify_positive(H,maxdepth=36):
    a=bernstein(H); stack=[(a,0,0)];leaves=0;depth=0
    while stack:
        a,dx,dy=stack.pop(); low=min(map(min,a));high=max(map(max,a))
        if low>0:
            leaves+=1;depth=max(depth,dx+dy);continue
        assert high>=0,'negative Bernstein box'
        assert dx+dy<maxdepth,'unresolved box'
        if dx<=dy+2:
            for b in split(a):stack.append((b,dx+1,dy))
        else:
            for b in split(transpose(a)):stack.append((transpose(b),dx,dy+1))
    return leaves,depth

def full_test(H):
    """Finite exact sign test on R^2 via squarefree projection."""
    if H.is_zero:return True
    if H.degree(y)==0:return univar_nonnegative(s.Poly(H.as_expr(),x))
    content,factors=s.factor_list(H)
    h=s.Poly(content,x,domain=s.QQ); S=s.Poly(1,x,y,domain=s.QQ)
    for p,m in factors:
        if p.degree(y)==0:h*=s.Poly(p.as_expr(),x,domain=s.QQ)**m
        else:S*=s.Poly(p.as_expr(),x,y,domain=s.QQ)
    sy=s.Poly(S.as_expr(),y);lc=s.Poly(sy.LC(),x,domain=s.QQ)
    R=h*lc*s.Poly(s.resultant(S.as_expr(),s.diff(S.as_expr(),y),y),x,domain=s.QQ)
    assert not R.is_zero and R.degree()<=480
    R=R.sqf_part(); eps=s.Rational(1,2**20)
    while True:
        iv=[ab for ab,m in R.intervals(eps=eps)]
        if all(iv[i][1]<iv[i+1][0] for i in range(len(iv)-1)):break
        eps/=2
    samples=[s.Rational(0)] if not iv else [iv[0][0]-1]+[(iv[i][1]+iv[i+1][0])/2 for i in range(len(iv)-1)]+[iv[-1][1]+1]
    assert all(R.eval(t)!=0 for t in samples)
    for t in samples:
        if not univar_nonnegative(s.Poly(H.as_expr().subs(x,t),y,domain=s.QQ)):return False
    return True

def univar_nonnegative(p):
    if p.is_zero:return True
    if p.LC()<0 or p.degree()%2:return False
    return all(m%2==0 for _,m in p.intervals())

def exact_g(A,B,C,b,M,t,u):
    A,B,C,b=[s.Rational(v,M) for v in (A,B,C,b)]
    W=(t**10-5*t**-2)/4-b*(t**7+7*t)/8;v=s.expand_complex(W-A*u).expand()
    return s.factor(s.expand_complex((B*B+C*C)*v*s.conjugate(v)-2*B*C*s.re(u*v*v)-(B*B-C*C)**2).expand())

def unit(z):
    z=s.Rational(z);return (1-z*z+2*s.I*z)/(1+z*z)

def reflected_stable(A,B,C,b,M):
    """Complete test for rational nonnegative five-term arrays, normalized constant 1.
    Symmetric branch uses the previously established symmetric-discriminant theorem.
    """
    assert M>0 and min(A,B,C,b)>=0
    if min(A,B,C)==0:return A+B+C+b<=M
    if A==B==C:
        a,b=F(A,M),F(b,M)
        D=(128*(3*a-1)*(24*a**4+3*a*a+4)**2
           +16*(96*a**7+5656*a**6-1524*a**5+987*a**4-2276*a**3-864*a*a+144*a+80)*b*b
           +4*(39*a**5+108*a**4+2260*a**3-342*a*a+72*a+168)*b**4
           +(16*a**3+39*a*a+12*a+92)*b**6+4*b**8)
        return a+b<=1 and D<=0
    if b>=M:return False
    A,B,C=next((a,d,c) for a,d,c in permutations((A,B,C)) if d!=c and a<d+c)
    return full_test(phase_poly(A,B,C,b,M))

def unreflected_stable(A,B,C,b,M):
    assert M>0 and min(A,B,C,b)>=0
    c,a,d=sorted(F(v,M) for v in (A,B,C));b=F(b,M)
    if c>=1:return False
    h=1+c*c-a*a-d*d-b*b
    if h-2*d*b<0:return False
    q2=4*d*d*b*b+16*a*d*c
    q1=-4*h*d*b-8*a*b*(a*d-c)
    q0=h*h-4*(a*a*b*b+(a*d+c)**2)
    if min(q2+q1+q0,q2-q1+q0)<0:return False
    if q2>0 and abs(q1)<2*q2 and 4*q2*q0<q1*q1:return False
    return True

if __name__=='__main__':
    A,B,C,b,M=2,3,4,4,10
    total=0
    for st in (1,-1):
        for su in (1,-1):
            H=phase_poly(A,B,C,b,M,st,su)
            n,d=certify_positive(H);total+=n
            print('chart',st,su,'degrees',H.degree(x),H.degree(y),'leaves',n,'depth',d,flush=True)
    assert reflected_stable(A,B,C,b,M) and not unreflected_stable(A,B,C,b,M)
    Y=unit(s.Rational(4,5)); Z=unit(s.Rational(9,10))
    U=1+s.Rational(C,M)*Y*Z; V=s.Rational(A,M)*Y+s.Rational(B,M)*Z+s.Rational(b,M)*Y*Z
    excess=s.factor(s.expand_complex(V*s.conjugate(V)-U*s.conjugate(U)).expand());assert excess>0
    print('strict compensation: total leaves',total,'f excess',excess,flush=True)
    A,B,C,b,M=23485,43256,33932,17620,100000
    t=unit(s.Rational(2817,10000));u=unit(s.Rational(1673,1000))
    neg=exact_g(A,B,C,b,M,t,u)
    print('critical ellipse sign',neg,flush=True)
    assert neg<0
    for coeffs,want in [((2,3,4,4,10),True),((2,3,4,5,10),True),((2,3,4,6,10),False),((23485,43256,33932,17620,100000),False),((3,4,2,4,10),True),((0,2,3,5,10),True),((0,2,3,6,10),False),((1,1,1,1,3),True)]:
        got=reflected_stable(*coeffs);assert got==want,(coeffs,got)
        print('complete test',coeffs,got,flush=True)
    for p,want in [((x-y)**2*(1+x*x)*(1+y*y),True),((x-y)**2*(y+1),False),(x*x*y*y,True),(x*x+y*y,True),(x*x-y*y,False),((x-1)**2*(x-1-s.Rational(1,1000000000))**2*(y*y+1),True)]:
        assert full_test(s.Poly(p,x,y))==want
    print('PASS: all exact projection and boundary regressions',flush=True)
