#!/usr/bin/env python3
"""Construct an arithmetic progression excluded by any finite list of
six affine intercepts (for paired slopes), on an exceptional target class.
Requires SymPy (tested with the installed version). The analytic manuscript
justifies rejecting square-discriminant and zero-sum cases.
"""
from math import isqrt
import sympy as sp

x=sp.Symbol('t')

def pairings(items):
    if not items:
        yield ();return
    i=items[0]
    for j in items[1:]:
        for p in pairings(tuple(k for k in items if k not in (i,j))):
            yield ((i,j),)+p

def prime_stream():
    p=1
    while True:
        p=int(sp.nextprime(p));yield p

def v_p(n,p):
    assert n!=0
    k=0
    while n%p==0:n//=p;k+=1
    return k

def polynomial_square(f):
    c,fs=sp.factor_list(f,x)
    c=sp.Rational(c)
    return c>0 and isqrt(int(c.p))**2==c.p and isqrt(int(c.q))**2==c.q and all(e%2==0 for _,e in fs)

def eval_int(poly,a):return int(poly.eval(a))

def nonsquare_congruence(f,used):
    c,fs=sp.factor_list(f,x)
    odd=[(sp.Poly(g,x),e) for g,e in fs if e%2]
    if not odd:
        assert not polynomial_square(f)
        return None
    g,e=odd[0]
    all_factors=[sp.Poly(h,x) for h,k in fs]
    dg=g.diff()
    for p in prime_stream():
        if p in used or int(c)%p==0:continue
        for a in range(p):
            if eval_int(g,a)%p or not eval_int(dg,a)%p:continue
            if any(eval_int(h,a)%p==0 for h in all_factors if h!=g):continue
            for b in range(p):
                t=a+b*p
                if eval_int(g,t)%(p*p):
                    assert v_p(int(f.subs(x,t)),p)==e
                    return t,p*p,p
    raise AssertionError('unreachable by Schur')

def exclude(families):
    """families: lists of six integer affine polynomials in t.
    All must have the same nonconstant affine target, always ±4 mod 9.
    Returns a CRT class plus finite excluded roots of constant nonsquares.
    """
    used=set();r,M=0,1;certificates=[];finite=[];target=None
    for family,b in enumerate(families):
        assert len(b)==6 and all(sp.Poly(z,x).degree()<=1 for z in b)
        N=sp.expand(sum(z**3 for z in b))
        if target is None:target=N
        assert N==target and sp.Poly(N,x).degree()==1
        assert int(N.diff(x))%9==0 and int(N.subs(x,0))%9 in (4,5)
        for p in pairings(tuple(range(6))):
            C=[sp.expand(b[i]+b[j]) for i,j in p]
            B=[sp.expand(b[i]-b[j]) for i,j in p]
            if 0 in C:
                certificates.append((family,p,'zero pair sum'));continue
            Q=sp.expand(sum(c*d*d for c,d in zip(C,B)))
            assert Q!=0
            f=sp.expand(-sp.prod(C)*Q)
            if polynomial_square(f):
                certificates.append((family,p,'square case (analytic exclusion)'));continue
            v=nonsquare_congruence(f,used)
            if v is None:
                finite.append(f);certificates.append((family,p,'constant nonsquare'));continue
            a,m,q=v;used.add(q)
            r+=M*((a-r)*pow(M,-1,m)%m);M*=m
            certificates.append((family,p,q,a,v_p(int(f.subs(x,a)),q)))
    assert 0<=r<M
    for cert in certificates:
        if len(cert)!=5:continue
        family,p,q,a,e=cert
        b=families[family];C=[b[i]+b[j] for i,j in p];B=[b[i]-b[j] for i,j in p]
        f=sp.expand(-sp.prod(C)*sum(c*d*d for c,d in zip(C,B)))
        assert r%(q*q)==a%(q*q)
        assert v_p(int(f.subs(x,r)),q)==e and e%2
    return target,r,M,certificates,finite

if __name__=='__main__':
    m=1+9*x
    b=[m+1,m-1,-m,-m,-1,-1]
    N,r,M,certs,finite=exclude([b])
    print('target',N,'; t =',r,'mod',M)
    print('pairings',len(certs),'odd-valuation exclusions',sum(len(c)==5 for c in certs),'finite exceptional factors',len(finite))
    for c in certs:print(c)
    m=2+9*x
    N,r,M,certs,finite=exclude([[m+1,m-1,-m,-m,1,0]])
    print('target',N,'; t =',r,'mod',M)
    print('pairings',len(certs),'odd-valuation exclusions',sum(len(c)==5 for c in certs),'finite exceptional factors',len(finite))
    print('PASS')
