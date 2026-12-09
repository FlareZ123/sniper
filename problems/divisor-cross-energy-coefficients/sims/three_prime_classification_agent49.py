#!/usr/bin/env python3
"""Exact bounded univariate classification for all nonnegative three-prime arrays.
Input c_j = a(d_j)/sqrt(d_j), indexed by exponent triples, rational after scaling.
Uses the polynomial sign routines in ellipse_avoidance_agent49.py.
"""
from collections import defaultdict
from itertools import product
from functools import lru_cache
from math import comb
import sympy as s
from ellipse_avoidance_agent49 import certify_positive, univar_nonnegative, power_parts, unit
x,y=s.symbols('x y')

def add(*ps):
    z=defaultdict(int)
    for p in ps:
        for k,v in p.items(): z[k]+=v
    return {k:v for k,v in z.items() if v}
def scale(c,p):return {k:c*v for k,v in p.items() if c*v}
def mul(p,q):
    z=defaultdict(int)
    for (i,j),a in p.items():
        for (k,l),b in q.items():z[i+k,j+l]+=a*b
    return {k:v for k,v in z.items() if v}
def powp(p,n):
    z={(0,0):1}
    for _ in range(n):z=mul(z,p)
    return z
def conj(p):return {(-i,-j):a for (i,j),a in p.items()}
def shift(p,i,j):return {(a+i,b+j):v for (a,b),v in p.items()}

def astroid_laurent(A,B,N1,N2):
    """Return -2 times the astroid discriminant of integer-scaled A,B."""
    p=mul(A,conj(A));q=mul(B,conj(B));L=shift(mul(powp(B,4),powp(conj(A),2)),-2*N1,-2*N2)
    return add(scale(-4,powp(add(q,scale(-4,p)),3)),scale(-54,mul(p,powp(q,2))),scale(-27,add(L,conj(L))))

@lru_cache(None)
def parts(z,k,m,sgn):
    r,i=power_parts(z,2*abs(k));fac=sgn**(k%2)*(1+z*z)**(m-abs(k))
    return s.Poly(r*fac,z),s.Poly((1 if k>=0 else -1)*i*fac,z)
def rationalize(L,st=1,su=1):
    if not L:return s.Poly(0,x,y,domain=s.ZZ)
    assert L==conj(L)
    m=max(abs(i) for i,j in L);n=max(abs(j) for i,j in L)
    coeff=defaultdict(int)
    for (i,j),v in L.items():
        if (i,j)<(0,0):continue
        r1,i1=parts(x,i,m,st);r2,i2=parts(y,j,n,su)
        mult=v if (i,j)==(0,0) else 2*v
        for P,Q,sgn in [(r1,r2,1),(i1,i2,-1)]:
            for (a,),c in P.terms():
                for (b,),d in Q.terms(): coeff[a,b]+=sgn*mult*c*d
    return s.Poly.from_dict(dict(coeff),x,y,domain=s.ZZ)

def full_test(H):
    """Same squarefree projection as ellipse classifier, generalized degree bound."""
    if H.is_zero:return True
    if H.degree(y)==0:return univar_nonnegative(s.Poly(H.as_expr(),x))
    content,factors=s.factor_list(H)
    h=s.Poly(content,x,domain=s.QQ); S=s.Poly(1,x,y,domain=s.QQ)
    for p,m in factors:
        if p.degree(y)==0:h*=s.Poly(p.as_expr(),x,domain=s.QQ)**m
        else:S*=s.Poly(p.as_expr(),x,y,domain=s.QQ)
    sy=s.Poly(S.as_expr(),y);lc=s.Poly(sy.LC(),x,domain=s.QQ)
    R=h*lc*s.Poly(s.resultant(S.as_expr(),s.diff(S.as_expr(),y),y),x,domain=s.QQ)
    assert not R.is_zero and R.degree()<=2*H.degree(x)*H.degree(y)
    print('projection degree',R.degree(),flush=True)
    R=R.sqf_part();eps=s.Rational(1,2**20)
    while True:
        iv=[ab for ab,m in R.intervals(eps=eps)]
        if all(iv[i][1]<iv[i+1][0] for i in range(len(iv)-1)):break
        eps/=2
    samples=[s.Rational(0)] if not iv else [iv[0][0]-1]+[(iv[i][1]+iv[i+1][0])/2 for i in range(len(iv)-1)]+[iv[-1][1]+1]
    assert all(R.eval(t)!=0 for t in samples)
    print('univariate samples',len(samples),flush=True)
    return all(univar_nonnegative(s.Poly(H.as_expr().subs(x,t),y,domain=s.QQ)) for t in samples)

def torus_nonnegative(L,prefer_bernstein=True):
    if not L:return True
    if prefer_bernstein:
        try:
            counts=[certify_positive(rationalize(L,a,b),maxdepth=18) for a,b in product([1,-1],repeat=2)]
            print('Bernstein charts',counts,flush=True)
            return True
        except AssertionError: pass
    return full_test(rationalize(L))

def phase_degrees(L):
    return tuple(max(abs(k[i]) for k in L) for i in range(2)) if L else (0,0)

def value(L,t,u):return s.expand_complex(sum(a*t**i*u**j for (i,j),a in L.items())).expand()

def prepare(c,primes):
    """Return (case,A,B,N1,N2) after sorting variables to move least divisor first.
    case='constant' or 'singleton' (A,B Laurent dictionaries, integer coefficients),
    or ('dominance' or 'zero', boolean).
    """
    assert len(primes)==3 and len(set(primes))==3
    assert all(len(k)==3 and set(k)<={0,1} and v>=0 for k,v in c.items())
    vals={k:s.Rational(v) for k,v in c.items() if v}
    if not vals:return ('zero',False)
    from math import prod,lcm
    alpha=min(vals,key=lambda k:prod(p**i for p,i in zip(primes,k)))
    size=sum(alpha)
    if size>=2:return ('dominance',vals[alpha]>=sum(vals.values())-vals[alpha])
    M=lcm(*(int(v.q) for v in vals.values())); vals={k:int(M*v) for k,v in vals.items()}
    order=sorted(range(3),key=lambda i:-alpha[i]); vals={tuple(k[i] for i in order):v for k,v in vals.items()}
    g=lambda i,j,k: vals.get((i,j,k),0)
    if size==0:
        A={(j,k):g(0,j,k) for j,k in product([0,1],repeat=2)};B={(j,k):g(1,j,k) for j,k in product([0,1],repeat=2)}
        if abs(g(0,1,0)-g(0,1,1))>g(0,0,0)-g(0,0,1) or g(0,1,0)+g(0,1,1)>g(0,0,0)+g(0,0,1):return ('face-fail',False)
        return ('constant',A,B,2,2)
    A={(0,0):g(1,0,0),(0,1):g(0,0,1),(1,1):g(1,0,1)}
    B={(0,0):g(0,1,0),(1,0):g(1,1,0),(1,1):g(0,1,1),(2,1):g(1,1,1)}
    if g(0,0,1)+g(1,0,1)>g(1,0,0):return ('face-fail',False)
    return ('singleton',A,B,5,2)

def reflected_stable(c,primes,prefer_bernstein=True):
    p=prepare(c,primes)
    if len(p)==2:return p[1]
    case,A,B,N1,N2=p;L=astroid_laurent(A,B,N1,N2)
    assert all(a<=b for a,b in zip(phase_degrees(L),(6,6) if case=='constant' else (12,6)))
    return torus_nonnegative(L,prefer_bernstein)

def unreflected_stable(c,primes):
    """Stability of positive-constant normalized polynomial after the shear."""
    p=prepare(c,primes)
    if len(p)==2:return p[1]
    case,A,B,N1,N2=p
    L=add(mul(A,conj(A)),scale(-1,mul(B,conj(B))))
    D0={i:a for (i,j),a in L.items() if j==0};D1={i:a for (i,j),a in L.items() if j==1}
    assert all(abs(j)<=1 for i,j in L)
    def uni_mul(a,b):
        c=defaultdict(int)
        for i,v in a.items():
            for j,w in b.items():c[i+j]+=v*w
        return dict(c)
    S=uni_mul(D0,D0)
    for i,a in uni_mul(D1,{-i:a for i,a in D1.items()}).items():S[i]=S.get(i,0)-4*a
    def cheb(P):
        assert all(P.get(i,0)==P.get(-i,0) for i in P)
        return s.Poly(P.get(0,0)+sum(2*a*s.chebyshevt(i,x) for i,a in P.items() if i>0),x)
    def interval_nonneg(P):
        if P.is_zero:return True
        n=P.degree(); Q=s.Poly(sum(a*(1-x*x)**i*(1+x*x)**(n-i) for (i,),a in P.terms()),x)
        return univar_nonnegative(Q)
    return interval_nonneg(cheb(D0)) and interval_nonneg(cheb(S))

if __name__=='__main__':
    p=(2,3,5);c={(1,0,0):4,(0,1,0):1,(0,0,1):1,(0,1,1):1,(1,1,1):2}
    case,A,B,N1,N2=prepare(c,p);L=astroid_laurent(A,B,N1,N2)
    assert case=='singleton'
    print('zero-constant support, phase degrees',phase_degrees(L),flush=True)
    assert reflected_stable(c,p)
    assert not unreflected_stable(c,p)
    t=unit(s.Rational(3,4));u=unit(-5)
    U=1+u/4;V=1/s.Integer(4)+(t/4+t*t/2)*u
    excess=s.factor(s.expand_complex(V*s.conjugate(V)-U*s.conjugate(U)).expand())
    print('strict instability of sheared f, excess',excess,flush=True);assert excess>0
    for a,b in product([1,-1],repeat=2):
        H=rationalize(L,a,b);m,n=phase_degrees(L);xx=s.Rational(2,3);yy=s.Rational(-3,4)
        assert s.simplify(H.eval({x:xx,y:yy})-value(L,a*unit(xx),b*unit(yy))*(1+xx*xx)**m*(1+yy*yy)**n)==0
    for c,want in [({k:1 for k in product([0,1],repeat=3)},True),({(0,0,0):100000,(1,1,0):43256,(1,0,1):33932,(0,1,1):23485,(1,1,1):17620},False),({(1,1,0):4,(0,0,1):2,(1,0,1):1,(1,1,1):1},True),({(1,1,0):4,(0,0,1):2,(1,0,1):2,(1,1,1):1},False)]:
        got=reflected_stable(c,(2,3,11));assert got==want,(c,got)
        print('regression',c,got,flush=True)
    print('PASS',flush=True)
