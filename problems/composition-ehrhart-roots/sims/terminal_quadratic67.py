#!/usr/bin/env python3
"""Exact quadratic terminal-grid diagnostic, necessary-order and diagonal witness."""
from terminal_limit67 import bc, rise, bernstein, singleton, scaled_value, residual
from fractions import Fraction as F
from math import comb, factorial
import argparse

def check(l,u,a):
    L=l+1; v=1-u; alpha=L*u; k=alpha.numerator//alpha.denominator
    theta=alpha-k
    if not theta: return False
    t=l-k; D=theta-u
    assert D==t-l*v
    terms=[abs(bernstein(l,u,j))*v**j*u**(l-j) for j in range(l+1)]
    C=terms[t]; c=[w/C if j!=t else F(0) for j,w in enumerate(terms)]
    delta=1-sum(c); M1=-sum((j-t)*w for j,w in enumerate(c))
    M2=sum((j-t)**2*w for j,w in enumerate(c))
    assert M2==(2*theta-1)*M1+(l*u*v+D*(D+1-2*v))*delta
    assert M2<=1+2*(l*u*v+1)*delta
    for j in range(1,l+1):
        if j>t+1: assert c[j]<=c[j-1]*(1-F(j-1-t,L))
        if j<t: assert c[j-1]<=c[j]*(1-F(t-j,L))
    W=[rise(a*v,j)*rise(a*u+1,l-j)/(a**l*v**j*u**(l-j)) for j in range(l+1)]
    err=sum(c[j]*(W[j]/W[t]-1) for j in range(l+1))
    assert err<delta and (-1)**t*singleton(a,l,u)>0
    return True

def necessary(m):
    u=F(m-1,m); v=1-u; L=m+1; a=int(m*m*u**m)
    C=abs(bernstein(m,u,1))*v*u**(m-1)
    delta=abs(bc(L*u-1,m))/C
    c0=abs(bernstein(m,u,0))*u**m/C
    assert delta==1/(L*u**(m-1)) and c0==u*u/(1+v)
    assert c0*m/(u*delta)==m*m*u**m
    assert -scaled_value(a,(1,)*m,m-1,m)<=0

def poly(t):
    m=sum(t); vals=[scaled_value(None,t,k,1) for k in range(m+1)]
    coeff=[F(0)]*(m+1); base=[1]
    for j in range(m+1):
        for i,x in enumerate(base): coeff[i]+=F(vals[0]*x,factorial(j))
        vals=[vals[i+1]-vals[i] for i in range(len(vals)-1)]
        if j<m:
            nb=[0]*(len(base)+1)
            for i,x in enumerate(base): nb[i]-=j*x; nb[i+1]+=x
            base=nb
    assert all(x.denominator==1 for x in coeff)
    return [int(x) for x in coeff]

def sturm(t):
    import sympy as sp
    m=sum(t); p=poly(t); y=sp.Symbol('y')
    q=[sum(p[j]*comb(j,i)*2**(m-j) for j in range(i,m+1)) for i in range(m+1)]
    assert all(q[i]==0 for i in range(m+1) if i%2!=m%2)
    r=sp.Poly.from_list(q[m%2::2][::-1],y,domain=sp.ZZ).primitive()[1]
    assert r.degree()==m//2 and r.eval(0)!=0 and r.eval(1)!=0
    assert r.count_roots(0,1)==m//2 and r.gcd(r.diff()).degree()==0
    print('PASS exact reflected Sturm count',m,'distinct roots in (0,1)')

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-m',type=int,default=30)
    ap.add_argument('--necessary-max',type=int,default=60)
    ap.add_argument('--sturm',action='store_true')
    args=ap.parse_args(); checks=signs=0
    for m in range(2,args.max_m+1):
        a=128*m*m
        for k in range(1,m):
            for l in range(1,m+1): checks+=check(l,F(k,m),a)
        for r in range(1,m+1):
            for k in range(m+1):
                assert (-1)**(m-k)*scaled_value(a,(1,)*(m-r)+(r,),k,m)>0
                signs+=1
    print('PASS',checks,'exact second-moment/ratio checks;',signs,'strict quadratic-bound grid signs')
    for m in range(2,args.necessary_max+1): necessary(m)
    print('PASS',args.necessary_max-1,'necessary-grid-threshold examples')
    t=(2,22)+(1,)*7; m=sum(t); u=F(3,31)
    assert residual(None,t,u,1-u)==F(-29712426653453398221319171795199547384981,529144398052420314716929933900838757437386767361)
    assert scaled_value(None,t,3,31)==-7881306141788483359792408966227797288441369422270146993123234938880000000
    t2=(22,23)+(1,)*4
    assert scaled_value(None,t2,42,49)>0
    print('PASS exact diagonal-grid counterexamples (31 and 49)')
    if args.sturm:
        sturm(t); sturm(t2)

if __name__=='__main__': main()
