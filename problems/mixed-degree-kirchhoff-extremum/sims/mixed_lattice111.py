#!/usr/bin/env python3
"""Independent checks of normalized family formula and lattice asymptotics.
Requires Python 3 and mpmath. These diagnostics are not proof premises.
"""
from fractions import Fraction
from itertools import product
import random
import mpmath as mp
mp.mp.dps = 65


def phi(p, s, z, x, y):
    beta = 2**(-p)
    u = y-2*z
    ell = 1-x-y+z
    w = (ell+z)**p
    aa = (x-z)**(p+1)
    bb = (x-z)**(1-p)
    X = aa+z*x**p
    Y = bb+z*x**(-p)
    E = u*(y-z)/2
    return sum((
        2*s*z*z/x*((x-z)*(x-2*z)+z*(x-z)*((x/(x-z))**p+((x-z)/x)**p)),
        (beta*X+s*s*Y/beta)*E+2*u*z*z/x*(beta*aa+s*s*bb/beta),
        s*z*((X/w+w*Y)*(y-z)+2*z*z/x*(aa/w+w*bb)),
        ell*(y*(X+s*s*Y)+2*z*z/x*(aa+s*s*bb)),
        s*(u**3-z*z*u)/3,
        z*(s*s/(beta*w)+beta*w)*E,
        s*(1/beta+beta)*ell*(u*y-E),
        z*z*ell*(w+s*s/w),
        2*s*z*ell*(ell-z),
    ))


def direct(p, h, t, l):
    # Vertex classes encoded independently: clique index zero is the root.
    # Tail has t-1 path vertices and l terminal leaves (t is max layer).
    vertices = [(0,i) for i in range(h)]+[(1,i) for i in range(1,t)]+[(2,i) for i in range(l)]
    def degree(u):
        k,i=u
        if k==0: return h if i==0 else h-1
        if k==1: return 2 if i<t-1 else l+1
        return 1
    def resistance(u,v):
        if u==v: return mp.mpf(0)
        k,i=u; j,e=v
        if k==j==0: return mp.mpf(2)/h
        if k==0: return (e if j==1 else t)+(mp.mpf(2)/h if i else 0)
        if j==0: return resistance(v,u)
        if k==j==1: return abs(i-e)
        if k==j==2: return 2
        return t-i if k==1 else t-e
    return sum((mp.mpf(degree(u))/degree(v))**p*resistance(u,v) for u in vertices for v in vertices)


def leading(p):
    beta=mp.power(2,-p); c=1-beta/2
    a=(p+1)/(p+3); b=1/((p+3)*c)
    f=1-a-b
    A_w=2*c*a**(p+1); D=1/c
    A_x=A_w*D*D/(4*a)
    A=mp.matrix([[A_x+A_w*D*D/4,A_w*D/2],[A_w*D/2,A_w]])
    B=1/beta+beta
    G=1+B*(mp.mpf(1)/2-beta)
    v_x=-b*b*(B+D*G)/(2*A_x)
    v_y=-D*v_x/2+b*b*G/A_w
    return a,b,A,mp.matrix([v_x,v_y])


def q(A,x,y): return A[0,0]*x*x+2*A[0,1]*x*y+A[1,1]*y*y


def test():
    eps=mp.mpf('1e-58')
    ps=[mp.mpf(j)/17 for j in [1,3,7,8,11,15,16]]+[mp.mpf('0.5'),mp.mpf('0.3333333333333333333333333333333333333')]
    count=0
    for p,h,t,l in product(ps,range(2,7),range(3,8),range(1,5)):
        n=h+t+l-1
        N=mp.mpf(n)
        scaled=phi(p,N**(-p),1/N,h/N,t/N)*N**(p+3)
        real=direct(p,h,t,l)
        assert abs(scaled-real)<eps*max(1,abs(real)),(p,h,t,l,scaled,real)
        count+=1
    print('normalized expression vs ordered-pair resistance:',count,'PASS')
    rng=random.Random(111)
    count=0
    for p in ps:
        a,b,A,v=leading(p)
        alpha,delta,gamma=A[0,0],A[0,1],A[1,1]
        assert 0<delta<min(alpha,gamma)
        det=alpha*gamma-delta**2
        x0=gamma*(alpha-delta)/(2*det); y0=alpha*(gamma-delta)/(2*det)
        assert 0<x0<mp.mpf('0.5') and 0<y0<mp.mpf('0.5')
        R2=alpha*gamma*(alpha+gamma-2*delta)/(4*det)
        for sx,sy in [(x0,y0),(x0-1,y0),(x0,y0-1)]:
            assert abs(q(A,sx,sy)-R2)<eps
        assert v[0]<0<v[1]
        for _ in range(100):
            x,y=map(mp.mpf,[rng.random(),rng.random()])
            m4=min(q(A,x-i,y-j) for i,j in product(range(2),repeat=2))
            m36=min(q(A,x-i,y-j) for i,j in product(range(-2,4),repeat=2))
            assert abs(m4-m36)<eps
            assert m4<=R2+eps
            count+=1
        # First coefficient independently differentiated from exact normalized formula.
        def dx(s,z,x,y): return mp.diff(lambda X: phi(p,s,z,X,y),x)
        def dy(s,z,x,y): return mp.diff(lambda Y: phi(p,s,z,x,Y),y)
        g=mp.matrix([mp.diff(lambda s: dx(s,0,a,b),0),mp.diff(lambda s: dy(s,0,a,b),0)])
        assert mp.norm(mp.lu_solve(A,g)-v)<eps
        H=mp.matrix([[mp.diff(lambda x: dx(0,0,x,b),a),mp.diff(lambda y: dx(0,0,a,y),b)],
                     [mp.diff(lambda x: dy(0,0,x,b),a),mp.diff(lambda y: dy(0,0,a,y),b)]])
        assert mp.norm(H+A)<eps
    print('lattice geometry and independent Hessian/drift:',count,'PASS')
    print('finite diagnostics only; not an asymptotic or novelty proof')

if __name__=='__main__': test()
