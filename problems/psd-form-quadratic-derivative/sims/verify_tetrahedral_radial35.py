#!/usr/bin/env python3
"""Exact certificate for common quadratic multiplier on three radial curves.
Requires Python 3 and SymPy. No optimization, randomness or floating point.
The JSON gives only supports; their nonnegative weights are solved over Q.
"""
import itertools as it
import json
from pathlib import Path
from math import comb, factorial
from fractions import Fraction as F
import sympy as S
R=S.Rational
b=S.symbols('b', nonnegative=True)

def parts(n,k,m=None):
    if k==0:
        if n==0: yield ()
        return
    if m is None: m=n
    for a in range(min(n,m),-1,-1):
        for p in parts(n-a,k-1,a):yield (a,)+p
E=[]
for j in range(7):
    for p in parts(j,4):
        if p[2]:continue
        for q in parts(6-j,3):
            if len(set(i%2 for i in q))==1:E.append((p,q))
assert len(E)==17

def col(d):
    r,s,x,y,z=map(S.sympify,d)
    ang=list(it.permutations([x,y,z]));out=[]
    for p,q in E:
        if p[1]:rw=(r**p[0]*s**p[1]+s**p[0]*r**p[1])/12
        elif p[0]:rw=(r**p[0]+s**p[0])/4
        else:rw=1
        out.append(S.expand(rw*sum(S.prod(a**e for a,e in zip(t,q)) for t in ang)/6))
    return S.Matrix(out)

def target(v,c,h):
    v,c,h=map(S.sympify,(v,c,h));a=3-2*c
    return S.Matrix([16*a,4*(4*a+24*c)/15,R(16,5)*c,R(4,5)*h,
        (4*a+24*v)/15,(4*c+8*v)/15,0,0,h/5,h/15,(4+6*v)/15,0,R(2,15)*v,1,0,R(1,15),0])

def check_target():
    v,c,h=S.symbols('v c h');z=S.symbols('z1:5');u=S.symbols('u1:4')
    rad=sum(x*x for x in u);sz=sum(x*x for x in z)
    q=sum(x**4 for x in z)+6*v*rad*sz+24*h*S.prod(u)*sum(z)+4*(3-2*c)*sum(x**4 for x in u)+24*c*sum(x*x*y*y for x,y in it.combinations(u,2))
    P=S.Poly(q*(sz+4*rad),*(z+u));computed=[]
    for p,q in E:
        computed.append(P.coeff_monomial(p+q)*S.prod(factorial(i) for i in p+q)/factorial(6))
    assert (target(v,c,h)-S.Matrix(computed)).applyfunc(S.expand)==S.zeros(17,1)

def balanced(d):
    r,s,x,y,z=d
    return (col((r,s,x,y,z))+col((r,-s,x,y,z))+col((r,s,x,y,-z))+col((r,-s,x,y,-z)))/4

def odd_equal(a):
    return (2*col((1,1,a,b,b))+col((1,-1,a,b,b))+col((1,-1,a,b,-b)))/4

EV=[i for i,(p,q) in enumerate(E) if all(x%2==0 for x in p+q)]
BASE0=[(1,1,0,0,0),(1,0,0,0,0),(1,0,1,0,0),(1,0,2,0,0),(0,0,1,1,0),(0,0,1,0,0)]
BASE1=[(0,0,1,0,0),(1,0,0,0,0),(1,0,2,0,0),(1,1,2,2,0),(1,1,3,0,0),(2,1,3,2,0),(2,1,3,3,0),(2,2,3,3,0)]

def moving(low):
    V=target(b*b if low else 1,b**4,b**3);weights=[]
    def add(w,d):
        nonlocal V
        V=(V-w*d).applyfunc(S.cancel);weights.append(S.cancel(w))
    if low:
        add(R(4,5),(col((1,b,1,b,b))+col((1,-b,1,b,-b)))/2)
        s2=(1+2*b*b)/3
        p34=R(4,5)*b*(1-b*b)
        p4=R(4,35)*b*((4-s2)/s2-9*(1-b*b))
        add((p34-p4)/27,col((1,0,3,3*b,3*b)))
        add(p4/64,col((1,0,4,4*b,4*b)))
        add(18*V[12],balanced((1,1,1,0,0)))
        add(12*V[5],balanced((1,0,1,1,0)))
    else:
        lam=(2+b*b)/6
        add(R(2,5)*b*lam,odd_equal(2))
        add(R(1,5)*b*(1-lam),odd_equal(4))
    add(V[2],balanced((0,0,1,1,1)))
    inds=[i for i in EV if i!=2 and (not low or i not in (5,12))]
    assert all(S.cancel(V[i])==0 for i in range(17) if i not in inds)
    cols=[balanced(d) for d in (BASE0 if low else BASE1)]
    w=S.Matrix.hstack(*cols)[inds,:].inv()*V[inds,:]
    for x,c in zip(w,cols):add(x,c)
    assert V==S.zeros(17,1)
    return weights

def rare():
    # Independent replay of A97's small-b moving certificate, beta=4.
    V=target(b*b,1,b);weights=[]
    def add(w,d):
        nonlocal V
        V=(V-w*d).applyfunc(S.cancel);weights.append(S.cancel(w))
    w1=R(4,15)*b*(1-4*b*b);w2=b*(2+b*b)/30
    P=R(2,5)*(1-b*b-b**4)
    v=1-(1+b**6)/5-P/2-(w1+w2)/4
    L=(1+6*b*b-3*b**4)/15-(w1+4*w2)/4
    M=(1+21*b*b)/15-(w1+16*w2)/4
    N=(1+5*b*b)/15-(w1+16*w2)/4
    D=M-N;C=R(12,5)-w1-64*w2;t=M/L
    add(R(4,5),(col((1,b,1,1,1))+col((1,-b,1,1,-1)))/2)
    add(P,(col((1,1,0,0,0))+col((1,-1,0,0,0)))/2)
    add(w1,col((1,0,1,1,1)));add(w2,col((1,0,2,2,2)))
    x=S.symbols('x',positive=True)
    for w,d in [(4*N/t**2,balanced((1,0,x,x,x))),(12*D/t**2,balanced((1,0,x,0,0)))]:
        def substitute(p):
            P=S.Poly(p,x);assert all(k[0]%2==0 for k,_ in P.terms())
            return sum(c*t**(k[0]//2) for k,c in P.terms())
        add(w,d.applyfunc(substitute))
    add(4*(v-(N+3*D)/t**2),col((1,0,0,0,0)))
    add(C-4*N*t,col((0,0,1,1,1)))
    add(R(64,5),col((0,0,1,1,0)))
    add(3*(R(64,15)-4*D*t),col((0,0,1,0,0)))
    assert V==S.zeros(17,1)
    assert bern_min(L,0,R(1,4))>0 and bern_min(M,0,R(1,4))>0
    return weights

def bern_min(poly,left,right):
    t=S.symbols('t');p=S.Poly(S.expand(poly.subs(b,left+(right-left)*t)),t)
    if p.is_zero:return R(0)
    n=int(p.degree())
    return min(sum(p.nth(j)*R(comb(i,j),comb(n,j)) for j in range(i+1)) for i in range(n+1))

def certify(weights,right):
    for w in weights:
        p,q=S.fraction(S.cancel(w))
        if q.subs(b,0)<0:p,q=-p,-q
        assert bern_min(p,0,right)>=0 and bern_min(q,0,right)>0,(w,right)

def bern_power(k,i,n,l,r):
    return sum(F(comb(k,j)*comb(i,j),comb(n,j))*l**(k-j)*(r-l)**j for j in range(min(k,i)+1))

def controls(kind,l,r):
    n=2 if kind=='R' else 4
    for i in range(n+1):
        B=lambda k:bern_power(k,i,n,l,r)
        if kind=='R': yield target(B(2),1,B(1))
        elif kind=='L':yield target(B(2),B(4),B(3))
        elif kind=='H':yield target(1,B(4),B(3))
        else:raise ValueError(kind)

def finite(data):
    ends={'R':F(1,4),'L':F(1,16),'H':F(1,32)};n=m=0
    for kind,l,r,certs in data:
        l,r=F(l),F(r);assert l==ends[kind] and l<r<=1;ends[kind]=r
        ts=list(controls(kind,l,r));assert len(ts)==len(certs)
        for t,ds in zip(ts,certs):
            C=S.Matrix.hstack(*(col(d) for d in ds));w,params=C.gauss_jordan_solve(t)
            assert not params.rows and all(x>0 for x in w) and C*w==t
            n+=1;m+=len(ds)
    assert set(ends.values())=={F(1)}
    return n,m

if __name__=='__main__':
    check_target()
    for name,w,r in [('R',rare(),R(1,4)),('L',moving(True),R(1,16)),('H',moving(False),R(1,32))]:
        certify(w,r);print('PASS moving',name,r,'weights',len(w))
    data=json.loads(Path(__file__).with_name('tetrahedral_radial35_supports.json').read_text())
    print('PASS Bernstein controls, total weights:',finite(data))
