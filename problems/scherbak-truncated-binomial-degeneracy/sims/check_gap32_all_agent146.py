#!/usr/bin/env python3
"""Exact universal certificates for rank-three gaps (3,2)."""
from fractions import Fraction as F
import sympy as sp


def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,v in enumerate(a): c[i]+=v
    for i,v in enumerate(b): c[i]+=v
    while len(c)>1 and c[-1]==0: c.pop()
    return c


def scale(a,k): return [k*v for v in a]


def sub(a,b): return add(a,scale(b,-1))


def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b): c[i+j]+=x*y
    while len(c)>1 and c[-1]==0: c.pop()
    return c


def small_certificate(b):
    # q=max(3,b-4)+X, X>=0. Polynomials in ascending order.
    q0=max(3,b-4)
    q,qp1,qp2,qm1=[q0,1],[q0+1,1],[q0+2,1],[q0-1,1]
    q2=mul(q,q)
    A=3*b*(b-1)*(b+2)
    B=add(scale(q,6*b*b),[12*b])
    C=add(add(scale(q2,4*b+2),scale(q,6*b+6)),[4-4*b])
    D=scale(mul(mul(qm1,qp1),qp2),2)
    r,f,Ap=([1],[0],[0]),[1],1
    old=r if b==4 else None
    # r = remainder of A^j j! P_(j+1) modulo A t^3+B t^2+C t+D,
    # P_m=sum_{k=0}^{m-1} binom(b+q-1,k)t^(m-1-k).
    for j in range(1,b):
        f=mul(f,[b+q0-j,1]); Ap*=A
        x,y,z=r
        r=(add(scale(mul(D,z),-j),scale(f,Ap)),
           scale(sub(scale(x,A),mul(C,z)),j),
           scale(sub(scale(y,A),mul(B,z)),j))
        if j==b-4: old=r
    k=scale(mul(mul(q,qp1),qp2),(b-3)*A**3)
    w,v,u=[sub(scale(x,b),mul(k,y)) for x,y in zip(r,old)]
    # If u*t^2+v*t+w divides the cubic, the coefficient of t
    # in the division identity requires this polynomial to vanish.
    M=sub(sub(mul(C,mul(u,u)),scale(mul(u,w),A)),
          mul(sub(mul(B,u),scale(v,A)),v))
    assert len(M)==2*b-3 and min(M)>0,(b,len(M))
    return len(M)


def symbolic_certificate():
    b,q,t,U,V=sp.symbols('b q t U V')
    a=b-3
    A=3*b*(b-1)*(b+2); B=6*b*b*q+12*b
    C=4*b*q*q+6*b*q-4*b+2*q*q+6*q+4; D=2*(q-1)*(q+1)*(q+2)
    K=A*t**3+B*t**2+C*t+D
    Bs=[sp.Integer(1)]
    for j in range(1,6): Bs.append(sp.cancel(Bs[-1]*(b+q-a-j)/(a+j)))
    Pab=Bs[0]*t**2+Bs[1]*t+Bs[2]; Pbc=Bs[3]*t+Bs[4]
    scalar=-(b+q)*q*(q+1)*(q+2)/(b*b*(b-2)**2*(b-1)**2*(b+1)*(b+2))
    assert sp.cancel(Pab*(Bs[5]-Bs[3]*t**2)-Pbc*(Bs[3]-t**3)-scalar*K)==0
    AA,BB,CC,DD=A*q**3,B*q**2*b,C*q*b*b,D*b**3
    E=sp.cancel((-4096*DD**2+2304*BB*DD-1296*AA*CC+729*AA**2)/b**2)
    p=sp.Poly(E.subs(q,b-4+V).subs(b,144+U),U,V)
    assert len(p.coeffs())==56 and min(p.coeffs())==2273
    assert p.coeff_monomial(1)==6348019942894213842223104
    r=F(3,4)
    L=3*r/(1-r)**2+5*r/(1-r)
    Q=r*(1+4*r+r*r)/(1-r)**4+5*r*(1+r)/(1-r)**3+8*r/(1-r)**2+4/(1-r)-4-18*r
    alpha=F(1,144)+F(1,140)
    assert (L,Q)==(F(51),F(2781,2))
    assert L*alpha+Q*alpha*alpha==F(1871063,1881600)<1
    x,y,j=sp.symbols('x y j')
    assert sp.expand((j+1)*x*y-2*j*x+j-1-((j+1)*x*(y-x)-2*(1-x)+(j+1)*(1-x)**2))==0
    print('PASS: elimination identity, 56 positive bivariate coefficients, and exact analytic bound')


if __name__=='__main__':
    symbolic_certificate()
    total=sum(small_certificate(b) for b in range(4,144))
    assert total==20160
    print(f'PASS: 140 symbolic middle-index cases, {total} strictly positive coefficients')
