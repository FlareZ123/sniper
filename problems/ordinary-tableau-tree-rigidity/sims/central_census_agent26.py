#!/usr/bin/env python3
"""Exact scalar-census central polynomials by partial-support interpolation.
The Newton degree bound is proved in constructive-census-agent26.md.
Requires Python 3 and sympy. No random fitting or network access.
"""
from functools import lru_cache
from collections import Counter
from math import factorial, prod, comb, lcm
from fractions import Fraction
import sympy as sp
import argparse

@lru_cache(None)
def parts(n,m=None):
    if n==0:return ((),)
    if m is None:m=n
    return tuple((a,)+p for a in range(min(n,m),0,-1) for p in parts(n-a,a))

@lru_cache(None)
def dim(p):
    n=sum(p)
    h=prod(p[i]-j+sum(a>j for a in p[i+1:]) for i in range(len(p)) for j in range(p[i]))
    return factorial(n)//h

@lru_cache(None)
def rim_removals(p,r):
    n=sum(p); out=[]
    for q in parts(n-r):
        if len(q)>len(p) or any(b>a for a,b in zip(p,q)):continue
        cells={(i,j) for i,a in enumerate(p) for j in range(q[i] if i<len(q) else 0,a)}
        assert len(cells)==r
        if any((i+1,j) in cells and (i,j+1) in cells and (i+1,j+1) in cells for i,j in cells):continue
        start=next(iter(cells));seen={start};todo=[start]
        while todo:
            i,j=todo.pop()
            for z in [(i+1,j),(i-1,j),(i,j+1),(i,j-1)]:
                if z in cells and z not in seen:seen.add(z);todo.append(z)
        if len(seen)!=r:continue
        out.append((q,(-1)**(len({i for i,j in cells})-1)))
    return tuple(out)

@lru_cache(None)
def char(p,rho):
    if not rho:return 1 if not p else 0
    if all(a==1 for a in rho):return dim(p)
    return sum(s*char(q,rho[1:]) for q,s in rim_removals(p,rho[0]))

@lru_cache(None)
def table(n):
    ps=parts(n)
    return ps, [[char(p,rho) for p in ps] for rho in ps]

@lru_cache(None)
def cm(p,k):return sum((j-i)**k for i,a in enumerate(p) for j in range(a))

@lru_cache(None)
def support_parts(n):return tuple(p for p in parts(n) if 1 not in p)

@lru_cache(None)
def scalar_product_coeffs(rho,n):
    """K coefficients of prod_i P_(rho_i-1) evaluated on S_n."""
    ps,chars=table(n)
    a=[dim(p)*prod(cm(p,r-1) for r in rho) for p in ps]
    result={}
    for t,chi in zip(ps,chars):
        v=sum(x*y for x,y in zip(a,chi));den=factorial(n)
        assert v%den==0,(rho,n,t,v,den)
        result[tuple(x for x in t if x>1)]=v//den
    return result

def poly_choose(n,s,k):
    return sp.Rational(1,factorial(k))*sp.prod(n-s-i for i in range(k))

def coeff_poly(rho,sigma,N):
    s=sum(sigma); upper=sum(rho)
    values=[scalar_product_coeffs(rho,n).get(sigma,0) for n in range(s,upper+1)]
    a=[]
    while values:
        a.append(values[0]);values=[v-u for u,v in zip(values,values[1:])]
    return sp.expand(sum(c*poly_choose(N,s,k) for k,c in enumerate(a) if c))

def rootcount(rho,m):
    c=Counter(rho);c[1]=m-sum(rho);out=1
    for ell,a in c.items():
        if ell%2==0 and a%2: return 0
        ps=range(a//2+1) if ell%2 else [a//2]
        out*=sum(factorial(a)*ell**p//(factorial(a-2*p)*2**p*factorial(p)) for p in ps)
    return out

def build(M):
    N=sp.Symbol('n');C=sp.symbols('C1:'+str(M)); K={():sp.Integer(1)}
    types=sorted([p for s in range(2,M+1) for p in support_parts(s)],key=lambda p:(sum(p)-len(p),len(p),p))
    for i,rho in enumerate(types):
        L=sum(rho)-len(rho);s=sum(rho)
        expr=sp.prod(C[r-2] for r in rho)
        own=prod(factorial(a) for a in Counter(rho).values())
        assert coeff_poly(rho,rho,N)==own
        for sigma in K:
            if sum(sigma)>s or (sum(sigma)-len(sigma))%2!=L%2:continue
            cp=coeff_poly(rho,sigma,N)
            if cp:expr-=cp*K[sigma]
        K[rho]=sp.expand(expr/own)
        if i%20==0:print('K',i,len(types),rho,len(sp.Add.make_args(K[rho])),flush=True)
    G={}
    for m in range(1,M+1):
        G[m]=sp.expand(sum(rootcount(rho,m)*poly_choose(N,sum(rho),m-sum(rho))*p for rho,p in K.items() if sum(rho)<=m and rootcount(rho,m)))
        print('g',m,len(sp.Add.make_args(G[m])),flush=True)
    return N,C,K,G

@lru_cache(None)
def down(p):
    if not p:return (1,)
    n=sum(p);a=[1]+[0]*n
    for i,x in enumerate(p):
        if i+1==len(p) or p[i+1]<x:
            q=p[:i]+((x-1,) if x>1 else ())+p[i+1:]
            b=down(q)
            for j,v in enumerate(b,1):a[j]+=v
    return tuple(a)

def compiled(expr,vs):
    t=sp.Poly(expr,*vs).terms();D=lcm(*(int(c.q) for e,c in t));t=[(tuple(e),int(c*D)) for e,c in t]
    maxima=[max(e[j] for e,c in t) for j in range(len(vs))]
    def f(vals):
        powers=[[v**i for i in range(m+1)] for v,m in zip(vals,maxima)]
        num=sum(c*prod(p[e] for p,e in zip(powers,exps)) for exps,c in t)
        assert num%D==0
        return num//D
    return f

def check_down(N,C,G,max_n=18):
    ff={m:compiled(g,(N,)+C) for m,g in G.items()};total=0
    for n in range(1,max_n+1):
        for p in parts(n):
            v=(n,)+tuple(cm(p,i+1) for i in range(len(C)));d=down(p)
            assert d[-1]==dim(p)
            for m in range(1,min(n,max(G))+1):
                z=ff[m](v);a=factorial(n)//factorial(n-m)
                assert z*d[-1]==a*d[n-m],(n,p,m,z)
                total+=1
        print('down checks',n,total,flush=True)
    return total

def check_residual(N,C,G):
    if max(G)<10:return
    p,q,c3,c4,c5,c6,c7,c8,c9=C[:9]
    d,e,f=sp.symbols('delta e f')
    H=4*N+82
    # delta C3=d, previous branch C3=(Hp-d)/2.
    a={c3:(H*p-d)/2}
    b={c3:(H*p+d)/2,c5:c5+e,c6:c6+16*p*d,c8:c8+f}
    diff=lambda g:sp.expand(g.xreplace(b)-g.xreplace(a))
    r9=diff(G[9])
    r10=sp.expand(diff(G[10])-(N-45)*r9)
    assert sp.expand(r9-(f-24*p*e+(-32*N+sp.Rational(7720,3))*p*d))==0
    assert sp.expand(r10-4*p*((-6*q+3*N*N+265*N+15666)*d-90*e))==0
    print('g9/g10 residual identities: PASS')

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-m',type=int,default=10)
    ap.add_argument('--check-down',type=int,default=0,metavar='N')
    ap.add_argument('--print',action='store_true')
    a=ap.parse_args()
    N,C,K,G=build(a.max_m)
    check_residual(N,C,G)
    if a.check_down:check_down(N,C,G,a.check_down)
    if a.print:
        for m,g in G.items():print('g',m,'=',g)
