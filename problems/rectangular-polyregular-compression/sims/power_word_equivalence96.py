#!/usr/bin/env python3
"""Exact equality of nested parametric power words on N^d.

This is the algebraic back end, not the rectangular-to-power compiler.
A polynomial is a sorted tuple of (exponent-vector, integer coefficient).
An exponential polynomial is a dict {polynomial exponent: integer coefficient}.
Expression syntax: W(text), C(...), R(body, affine exponent polynomial).
All repetition exponents must be zero or strictly positive on N^d (split
zero faces before using this code); all coefficients are nonnegative.
"""
from dataclasses import dataclass
from itertools import product, combinations
import random

def pclean(p):return tuple(sorted((e,c) for e,c in p.items() if c))
def pc(d,c):return (((0,)*d,c),) if c else ()
def pv(d,j):return ((tuple(int(i==j) for i in range(d)),1),)
def padd(p,q):
    r=dict(p)
    for e,c in q:r[e]=r.get(e,0)+c
    return pclean(r)
def pscale(p,c):return pclean({e:c*v for e,v in p})
def psub(p,q):return padd(p,pscale(q,-1))
def pmul(p,q):
    r={}
    for e,c in p:
        for f,b in q:
            g=tuple(x+y for x,y in zip(e,f))
            r[g]=r.get(g,0)+c*b
    return pclean(r)
def peval(p,x):
    return sum(c*prod_int(a**b for a,b in zip(x,e)) for e,c in p)
def prod_int(xs):
    a=1
    for b in xs:a*=b
    return a
def pfix(p,j,x):
    r={}
    for e,c in p:
        f=e[:j]+e[j+1:]
        r[f]=r.get(f,0)+c*x**e[j]
    return pclean(r)

def xclean(p):return {e:c for e,c in p.items() if c}
def xadd(p,q):
    r=dict(p)
    for e,c in q.items():r[e]=r.get(e,0)+c
    return xclean(r)
def xscale(p,c):return xclean({e:c*v for e,v in p.items()})
def xsub(p,q):return xadd(p,xscale(q,-1))
def xmul(p,q):
    r={}
    for e,c in p.items():
        for f,b in q.items():
            g=padd(e,f)
            r[g]=r.get(g,0)+c*b
    return xclean(r)
def specialize(p,x):
    r={}
    for e,c in p.items():
        v=peval(e,x)
        r[v]=r.get(v,0)+c
    return {e:c for e,c in r.items() if c}

ONE={():1}
@dataclass(frozen=True)
class W:
    text:str
@dataclass(frozen=True)
class C:
    parts:tuple
@dataclass(frozen=True)
class R:
    body:object
    q:tuple

def cat(*parts):return C(tuple(parts))
def realize(E,x):
    if isinstance(E,W):return E.text
    if isinstance(E,C):return "".join(realize(t,x) for t in E.parts)
    return realize(E.body,x)*peval(E.q,x)

def summary(E,d):
    """(length polynomial, common denominator, letter numerators)."""
    if isinstance(E,W):
        nums={}
        for i,b in enumerate(E.text):
            nums.setdefault(b,{})[pc(d,i)]=1
        return pc(d,len(E.text)),ONE,nums
    if isinstance(E,C):
        l,D,N=(),ONE,{}
        for e in E.parts:
            m,Q,P=summary(e,d)
            shift={l:1}
            N={b:xadd(xmul(N.get(b,{}),Q),
                      xmul(xmul(P.get(b,{}),D),shift))
               for b in set(N)|set(P)}
            D=xmul(D,Q);l=padd(l,m)
        return l,D,N
    l,D,N=summary(E.body,d)
    q=E.q
    assert all(c>0 and len(e)==d and sum(e)<=1 for e,c in q)
    if not q or not l:return (),ONE,{}
    # strict positivity on all N^d, after splitting zero faces
    assert peval(q,(0,)*d)>0
    assert peval(l,(0,)*d)>0
    m=pmul(q,l)
    return m,xmul(D,xsub(ONE,{l:1})),{b:xmul(P,xsub(ONE,{m:1})) for b,P in N.items()}

def differences(E,F,d):
    l,D,N=summary(E,d)
    m,Q,P=summary(F,d)
    # All letter-position polynomials are compared after cross multiplication.
    return {b:xsub(xmul(N.get(b,{}),Q),xmul(P.get(b,{}),D))
            for b in set(N)|set(P)}

def separating_point(diff,d):
    """Find a nonnegative integer grid point separating all distinct exponents."""
    polynomials=[psub(e,f) for e,f in combinations(diff,2)]
    ans=[]
    for j in range(d):
        B=sum(max((e[0] for e,c in p),default=0) for p in polynomials)
        for a in range(B+1):
            nxt=[pfix(p,0,a) for p in polynomials]
            if all(nxt):
                polynomials=nxt;ans.append(a);break
        else:raise AssertionError("finite-grid lemma")
    return tuple(ans)

def equivalent(E,F,d):
    for b,diff in differences(E,F,d).items():
        if diff:
            x=separating_point(diff,d)
            assert specialize(diff,x)
            return False,x,b
    return True,None,None

def equalizer_at(diffs,x):
    return all(not specialize(p,x) for p in diffs.values())

def unary_equalizer(E,F):
    """Return None for all N, else the finite exact set of equal parameters."""
    diffs=differences(E,F,1)
    first=next((p for p in diffs.values() if p),None)
    if first is None:return None
    roots=set()
    for e,f in combinations(first,2):
        p=psub(e,f)
        degree=max(a[0] for a,c in p)
        if degree==0:continue
        lead=next(c for a,c in p if a[0]==degree)
        # Cauchy bound |root| <= 1+max |c_i/lead|, rounded up.
        B=1+max((abs(c)+abs(lead)-1)//abs(lead) for a,c in p)
        roots.update(x for x in range(B+1) if peval(p,(x,))==0)
    return sorted(x for x in roots if equalizer_at(diffs,(x,)))

def self_test():
    d=2;n=pv(d,0);m=pv(d,1);one=pc(d,1)
    np=padd(n,one);mp=padd(m,one)
    A=R(R(W("ab"),np),mp)
    B=R(R(W("ab"),mp),np)
    assert equivalent(A,B,d)[0]
    A=cat(R(W("a"),np),W("b"),R(W("a"),mp))
    B=cat(R(W("a"),mp),W("b"),R(W("a"),np))
    assert not equivalent(A,B,d)[0]
    diffs=differences(A,B,d)
    for x in product(range(5),repeat=d):assert equalizer_at(diffs,x)==(x[0]==x[1])
    d=1;n=pv(d,0);np=padd(n,pc(d,1))
    A=cat(R(W("a"),np),W("b")); B=W("aaaab")
    assert unary_equalizer(A,B)==[3]
    assert unary_equalizer(A,A) is None
    assert unary_equalizer(W("a"),W("b"))==[]
    rng=random.Random(9601)
    checks=0
    def gen(d,depth):
        if not depth or rng.randrange(3)==0:return W(rng.choice(["","a","b","ab","baa"]))
        if rng.randrange(2):return cat(gen(d,depth-1),gen(d,depth-1))
        q=padd(pc(d,rng.randint(1,2)),pscale(pv(d,rng.randrange(d)),rng.randint(0,2)))
        return R(gen(d,depth-1),q)
    for d in (1,2,3):
        for i in range(75):
            E,F=gen(d,3),gen(d,3)
            diffs=differences(E,F,d)
            yes,x,b=equivalent(E,F,d)
            if not yes:assert realize(E,x)!=realize(F,x)
            for x in product(range(3),repeat=d):
                assert equalizer_at(diffs,x)==(realize(E,x)==realize(F,x))
                checks+=1
    print("225 random expression pairs;",checks,"exact finite evaluations; 6 structured tests")
if __name__=="__main__":self_test()
