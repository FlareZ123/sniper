#!/usr/bin/env python3
"""Exact rational regressions for high-degree permutation-Tutte rate and threshold."""
from fractions import Fraction as F
from math import factorial
from itertools import product

def poly_add(a,b):
    n=max(len(a),len(b)); return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(n)]
def mul(a,b):
    out=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out
def scale(a,c): return [c*x for x in a]
def power(a,n):
    b=[F(1)]
    for _ in range(n): b=mul(b,a)
    return b
def der(a): return [i*a[i] for i in range(1,len(a))] or [F(0)]
def integ(a): return sum(x/F(i+1) for i,x in enumerate(a))
def val1(a): return sum(a)

def formula(r,p,q,x):
    h=x-1; z=[F(0),F(1)]; w=[x,-h]
    Fr=[F(0)]*(r+1)+[F(r,r+1)]
    Ur=scale(poly_add(mul(power(w,r),[x,r*h]),[-x]),1/(h*(r+1)))
    Vr=mul(power(z,r),[x,-h*F(r,r+1)])
    Br=poly_add(Fr,[val1(Vr)-val1(Fr)])
    U=mul(power(w,p),power(Ur,q)); V=mul(power(z,p),power(Vr,q))
    Fa=mul(power(z,p),power(Fr,q)); B=mul(power(z,p),power(Br,q))
    return integ(poly_add(scale(mul(der(U),V),-1),mul(der(Fa),B)))

def graph(r,p,q):
    n=p+r*q; N=2*(n+q); adj=[0]*N
    def edge(u,v): adj[u]|=1<<v;adj[v]|=1<<u
    for a in range(n):
        for b in range(n): edge(a,n+b)
    for j in range(q):
        for a in range(p+r*j,p+r*(j+1)):
            edge(a,2*n+q+j);edge(n+a,2*n+j)
    A=((1<<n)-1)|(((1<<q)-1)<<(2*n));return adj,A

def axis(adj,A,x):
    n=len(adj); dp=[F(0)]*(1<<n);dp[0]=1
    for s,w in enumerate(dp):
        if not w:continue
        for v in range(n):
            if s>>v&1:continue
            active=adj[v]&s==adj[v]
            if active and not (A>>v&1):continue
            dp[s|1<<v]+=w*(x if active else 1)
    return dp[-1]/factorial(n)

def L(d,h):
    return (h+d+1-(h+1)*h**(-d))*(1+1/(h*(d+1)))/(d+1)-1

def U(d,e):
    return (1+(2+e)*F(d+1)/(d+2+e)*e)**d-1-e-F(1,d+1)

def bisect(fun,a,b,n=60):
    assert fun(a)<0<fun(b)
    for _ in range(n):
        c=(a+b)/2
        if fun(c)<0:a=c
        else:b=c
    return a,b

if __name__=='__main__':
    c=0
    for r,p,q in product(range(1,4),range(3),range(3)):
        if not p+q or 2*(p+(r+1)*q)>14:continue
        adj,A=graph(r,p,q)
        for x in (F(2),F(21,10),F(7,3),F(3)):
            assert formula(r,p,q,x)==axis(adj,A,x),(r,p,q,x)
            c+=1
    print('Exact integral versus rank-order DP:',c)
    c=0
    for d in range(1,51):
        upper=F(5,4) if d==1 else 1+F(1,2*d*d)
        assert L(d,upper)>0
        l,h=bisect(lambda h:L(d,h),F(1),upper,40)
        gap=d+1+1/h-h*(h+d+1)+(h+1)*h**(1-d)
        assert gap>0
        e,E=bisect(lambda e:U(d,e),F(0),F(2),40)
        assert h-1<e
        for eta in [E, E+F(1,100), F(2)]:
            x=2+eta; s=1/(x-1); gamma=1/(1+x*F(d+1)/(d+x)*eta)
            for k in (d,d+1,2*d,10*d):
                G=(1+(x-1)*s*s/F(k+1))*(1-gamma**k/F(k+1))
                assert G>=1;c+=1
        for eta in [F(2,d*d),F(3,d*d),F(2)]:
            x=2+eta;s=x/(2*(x-1));a=s*(s+x*(1-s));gamma=1/(1+x*F(d+1)/(d+x)*(1-s)/s)
            for k in (d,d+1,2*d,10*d):
                G=(a+(x-1)*s*s/F(k+1))*(1-gamma**k/F(k+1))
                assert G>=a;c+=1
        if d in (1,2,3,4,5,10,20,50):
            print('d',d,'threshold bracket',float(1+l),float(2+E),'family root bracket width',float(h-l))
    print('Exact degree/threshold checks:',c)
