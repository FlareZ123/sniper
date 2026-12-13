#!/usr/bin/env python3
"""Exact rank-two (R=3) finite remainder and scalar/symbolic checks.
Run with Python 3 and SymPy alongside three_full_block_verify.py.
"""
from math import comb
from fractions import Fraction as Q
import sympy as sp
from three_full_block_verify import gamma, isolate

def apply_K(v):
    m=len(v);M=m+1
    right=sum((M-i)*x for i,x in enumerate(v,1));left=0;out=[]
    for i,x in enumerate(v,1):
        left+=i*x;right-=(M-i)*x
        out.append((M-i)*left+i*right)
    return out

def counts(m,qmax):
    M=m+1
    v=list(range(1,M));ans={1:m,2:m*M//2}
    for q in range(1,qmax+1):
        ans[3*q]=sum((M-i)*x for i,x in enumerate(v,1))
        ans[3*q+1]=sum(i*(M-i)*x for i,x in enumerate(v,1))
        a=ans[3*q+1]*M;assert a%2==0
        ans[3*q+2]=a//2
        v=apply_K(v)
    return ans

def finite(qmax=150):
    N=3*qmax+2;maxD=N-3
    arr=[]
    for m in range(1,maxD+2):
        arr.append(counts(m,qmax))
        if m%100==0:print('order counts m',m,flush=True)
    roots=0
    for n in range(3,N+1):
        D=n-3
        a=[arr[k][n] for k in range(D+1)]
        b=[(-1)**i*comb(n+1,i) for i in range(D+1)]
        h=[sum(b[i]*a[k-i] for i in range(k+1)) for k in range(D+1)]
        assert h==h[::-1] and h[0]==h[-1]==1 and min(h)>0
        g=gamma(h);assert all(x>0 for x in g),n
        assert isolate([(-1)**i*x for i,x in enumerate(g)])==len(g)-1,n
        roots+=len(g)-1
        if n%30==0:print('n',n,'gamma roots so far',roots,flush=True)
    print('rank-two finite n=3..',N,'certified',roots,'negative simple gamma roots',flush=True)

def inequalities():
    r=Q(43,50);a=Q(71,100);s=Q(139,100);p=Q(127,100)
    assert Q(22,7)**2/14<a
    assert Q(22,7)**2/Q(23,2)<r
    assert a*s<1 and Q(114,1000)**2<1-a*s
    assert (Q(11,7)-Q(114,1000))**2/a<Q(13,4)
    assert (Q(11,7)-Q(1,10))**2/a<Q(13,4)
    assert Q(2,45)/(1-4*r/(7*8))<Q(1,20)
    assert 1+a/3+a*a/20<p
    assert r+r**3/18+r**3/20<Q(93,100)
    assert 4*r*Q(13,4)<12
    from math import factorial
    assert sum(Q(12)**k/factorial(2*k+1) for k in range(4))+Q(12)**4/factorial(9)/(1-Q(12,10*11))<5
    assert (s-p)/5>Q(1,80)
    assert (Q(99,100)-Q(93,100))/r/5>Q(1,80)
    V=Q(13,4)
    assert 1+2*V*80+2*V*(1/(4-V)+1)<540
    assert Q(8,1)/Q(22,7)**2>Q(4,5)
    assert r/6/(1-r/20)<Q(3,20)
    lo=(1-r/2)**2;hi=1+r+r*r/3+r**3/20
    assert 2*lo>Q(1,6) and 2*hi<5
    assert Q(4,5)*lo/(1+r/3+r*r/20)>Q(1,6)
    assert hi/Q(17,20)**2<5
    assert (s-p)/p>Q(1,16)
    assert (Q(99,100)-Q(93,100))/Q(93,100)>Q(1,16)
    assert 3*540+5*16<2000
    assert p/s<Q(31,33)
    assert 12000*31**151<33**151
    u,v,t,x,z=sp.symbols('u v t x z')
    P=60480*t**3+(-1680*u-84000)*t**2+(1280*u+20*v+29120)*t-112*u-4*v-1504
    L=lambda p:sp.expand((z*z-1)*sp.diff(p,z)+4*z*p)
    A=[sp.Integer(1)]
    for i in range(6):A.append(L(A[-1]))
    assert sp.expand(A[6]-2*u*A[4]+v*A[2]-P.subs(t,z*z))==0
    assert sp.expand(A[3]-u*A[1]-(120*z**3-(56+4*u)*z))==0
    assert sp.expand(P.subs(t,0)+4*((u+14)**2+(v-u*u)+180))==0
    assert sp.expand(P.subs(t,1)-16*((16-u)**2+v-u*u))==0
    assert P.subs({t:sp.Rational(1,5),u:-14})>0
    for a,b,V in [(-14,-8,196),(-8,8,u*u+sp.Rational(529,4)),(8,14,196)]:
        poly=sp.Poly(P.subs({v:V,t:(u+65)/96}).subs(u,a+(b-a)*x),x)
        d=poly.degree()
        bs=[sum(poly.nth(k)*sp.binomial(i,k)/sp.binomial(d,k)
                for k in range(i+1)) for i in range(d+1)]
        assert all(c<0 for c in bs)
        print('Bernstein',a,b,bs)
    print('all analytic scalar and group-sign certificates exact',flush=True)

if __name__=='__main__':
    inequalities()
    finite()
