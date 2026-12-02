#!/usr/bin/env python3
"""Exact diagnostics for reverse endpoint and pure-period restrictions.
Analytic proof supplies the unrestricted theorem. Requires sympy.
"""
from fractions import Fraction
from math import gcd
from functools import lru_cache
import sympy as sp
x=sp.Symbol('x')
P=lambda f: sp.Poly(f,x,domain=sp.QQ)
X=P(x);ONE=P(1)

def v2(n):
    assert n>0
    return (n & -n).bit_length()-1

def vanishing(f,s):
    l=P(x-s);v=0
    while f.eval(s)==0:
        f=f.exquo(l);v+=1
    return v, f.eval(s)

@lru_cache(None)
def pure(t,g):
    return P(sum(x**j for j in range(g) if j!=g-t-1))

def expected_cyclotomic(t,g):
    if t==g-1:return pure(t,g).exquo(X)
    e=gcd(g-t-1,t);d=gcd(g-t,t+1)
    out=(X**e-ONE).exquo(X-ONE)
    if (g-t)//d%2 and (t+1)//d%2:
        out*=X**d+ONE
        if e%2==0 and d%2==1 and g!=2*t+1:
            out=out.exquo(X+ONE)
    return out

def check_factors(L=30):
    n=0
    for g in range(2,L+1):
        for t in range(1,g):
            f=pure(t,g)
            if t==g-1:f=f.exquo(X)
            rev=sp.Poly.from_list(list(reversed(f.all_coeffs())),gens=x,domain=sp.QQ)
            assert sp.gcd(f,rev).monic()==expected_cyclotomic(t,g).monic(),(t,g)
            n+=1
    print('cyclotomic gcd formula:',n,'exact cases')

def restricted(a,g,b,h):
    # Necessary pure-periodic families for s=-1, ordered a>b.
    if g%2==0 and h%2==0:
        return g==h and a==b+2 and b%2==0 and g>=a+2
    if g%2!=h%2:
        return (a,g,b,h)==(2,3,1,2)
    if (g-a==1) or (h-b==1):return False
    if a%2 and b%2:
        u=v2(a+1)
        return u in (1,2) and u==v2(g-a)==v2(b+1)==v2(h-b) and abs(g-h-2*(a-b)) in (4,8)
    if a%2==0 and b%2:
        return a%4==0 and b%4==1 and h%4==3 and g==2*a+5
    if a%2 and b%2==0:
        return b%4==0 and a%4==1 and g%4==3 and h==2*b+5
    return h==2*b+1 and g==2*a+1+b*(b+1) and gcd(a,b*(b+1))*gcd(a+1,b*(b+1))==b*(b+1)

def endpoint_test(a,g,b,h):
    # Direct reduced rational numerator/denominator, not the classification formulas.
    A=pure(a,g)*(X**h-ONE);B=pure(b,h)*(X**g-ONE)
    common=sp.gcd(A,B);Q=A.exquo(common).monic();P0=B.exquo(common).monic()
    if Q.eval(0)!=P0.eval(0) or not Q.eval(0):return False
    vq,cq=vanishing(Q,-1);vp,cp=vanishing(P0,-1)
    if abs(cq)!=1 or abs(cp)!=1:return False
    order=vq-vp
    if order:
        if Fraction(cq,cp)!=1:return False
    else:
        if cq!=cp:return False
        D=Q-P0;vd,cd=vanishing(D,-1)
        coeff=Fraction(cd,cp)
        if abs(coeff) not in (1,2):return False
    if Q.count_roots(-1,0)-int(Q.eval(-1)==0)>0:return False
    if P0.count_roots(-1,0)-int(P0.eval(-1)==0)>0:return False
    return True

def check_pairs(L=12):
    n=passed=0
    for g in range(2,L+1):
        for h in range(2,L+1):
            for a in range(2,g):
                for b in range(1,min(a,h)):
                    n+=1
                    if endpoint_test(a,g,b,h):
                        assert restricted(a,g,b,h),(a,g,b,h)
                        passed+=1
    print('pure-period pairs:',n,'endpoint-compatible:',passed)

def prefixes(L):
    def rec(w,d):
        yield w
        for k in range(d,L-w[-1]+1):yield from rec(w+(w[-1]+k,),k)
    yield ()
    for t in range(1,L+1):yield from rec((t,),t+1)

def check_reverse(L=14,G=20):
    n=0
    for w in prefixes(L):
        for g in range(G+1):
            if g==0:pre=w;t=0
            elif not w or g<2:continue
            else:
                pre=w[:-1];t=w[-1]
                if (pre and t-pre[-1]>=g) or (not pre and t>=g):continue
            D={-m:-1 for m in pre}
            D.update({i:-1 for i in range(1,L+G+1)})
            if g:
                for j in range(1,(t+L+G)//g+1):
                    i=j*g-t;D[i]=D.get(i,0)+1
            nonzero={i:v for i,v in D.items() if v}
            assert nonzero[min(nonzero)]==-1
            assert all(v in (-1,1) for v in nonzero.values())
            n+=1
    print('reverse expansions:',n)

if __name__=='__main__':
    check_reverse()
    check_factors()
    check_pairs()
