#!/usr/bin/env python3
"""Exact finite positive-box test for rational polynomials on N^d.

No floating-point arithmetic. A positive certificate is recursively a common
threshold, a nonnegative shifted polynomial for the all-large orthant, and
certificates of every smaller-coordinate slice. A negative certificate is
a negative componentwise-maximal coefficient or a negative constant, possibly
after fixing some coordinates. This is a decision procedure, not a practical
polynomial-time algorithm.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb
from dataclasses import dataclass

def clean(p):
    return {tuple(e): Q(c) for e,c in p.items() if c}

def dominates(a,b):
    return all(x>=y for x,y in zip(a,b))

def maximal_negative(p):
    for e,c in p.items():
        if c<0 and not any(f!=e and dominates(f,e) for f in p):
            return e,c
    return None

def shift(p,T):
    out={}
    for e,c in p.items():
        for b in product(*(range(v+1) for v in e)):
            v=c
            for ei,bi in zip(e,b):
                v *= comb(ei,bi)*T**(ei-bi)
            out[b]=out.get(b,Q(0))+v
    return clean(out)

def slice_at(p,i,a):
    out={}
    for e,c in p.items():
        f=e[:i]+e[i+1:]
        out[f]=out.get(f,Q(0))+c*a**e[i]
    return clean(out)

def eval_poly(p,x):
    return sum((c*prod_pow(x,e) for e,c in p.items()),Q(0))

def prod_pow(x,e):
    y=1
    for a,b in zip(x,e): y*=a**b
    return y

@dataclass
class Yes:
    threshold:int
    shifted:dict
    slices:dict

@dataclass
class No:
    reason:tuple
    path:tuple=()

def box_decide(p,n):
    p=clean(p)
    assert all(len(e)==n and all(v>=0 for v in e) for e in p)
    if n==0:
        c=p.get((),Q(0))
        return Yes(0,p,{}) if c>=0 else No(("negative constant",c))
    bad=maximal_negative(p)
    if bad is not None: return No(("negative maximal coefficient",bad))
    # Termination is proved: every translated coefficient is either zero
    # or a univariate polynomial in T with positive leading coefficient.
    T=0
    while True:
        q=shift(p,T)
        if all(c>=0 for c in q.values()): break
        T=max(1,2*T)
    sub={}
    for i in range(n):
        for a in range(T):
            cert=box_decide(slice_at(p,i,a),n-1)
            if isinstance(cert,No):
                return No(cert.reason,((i,a),)+cert.path)
            sub[(i,a)]=cert
    return Yes(T,q,sub)

def eval_certificate(cert,x):
    assert isinstance(cert,Yes)
    for i,a in enumerate(x):
        if a<cert.threshold:
            return eval_certificate(cert.slices[(i,a)],x[:i]+x[i+1:])
    return eval_poly(cert.shifted,tuple(a-cert.threshold for a in x))

def interaction_decide(K,L,k):
    """For the promised nonnegative-integer stable interaction functional.

    K is a symmetric k-variate kernel vanishing when any argument is zero;
    L is a univariate polynomial with L(0)=0. The value promise and symmetry
    are preconditions; this routine validates symmetry/stability, not the
    global value promise. Empty K is the additive case.
    """
    K,L=clean(K),clean(L)
    assert k>=2 and all(len(e)==k and min(e)>0 for e in K)
    assert all(len(e)==1 and e[0]>0 for e in L)
    # Symmetry is checked by adjacent transpositions.
    for e,c in K.items():
        for i in range(k-1):
            f=e[:i]+(e[i+1],e[i])+e[i+2:]
            assert K.get(f,Q(0))==c
    if not K:
        return True, "additive case (under the value promise)"
    kc=box_decide(K,k)
    if isinstance(kc,No): return False,kc
    d=max(e[0] for e in K)
    ell=max((e[0] for e in L),default=-1)
    if ell>d and L[(ell,)]<0:
        return False,("negative isolated high linear moment",ell)
    return True,kc

def self_test():
    cases=[
        ({(2,):1,(1,):-1},1,True),
        ({(2,):1,(1,):-3,(0,):2},1,True),
        ({(2,):1,(1,):-3,(0,):1},1,False),
        ({(2,0):1,(1,1):-2,(0,2):1},2,False),
        ({(2,0):1,(0,2):1,(1,0):-2,(0,1):-2,(0,0):2},2,True),
        ({(2,2):1,(2,1):-2,(1,2):-2,(1,1):4},2,False),
        ({(3,1):1,(1,3):1,(2,1):-4,(1,2):-4,(1,1):8},2,True),
        ({(1,1):Q(1,2)},2,True),
        ({(0,0):0},2,True),
    ]
    tested=0
    for p,n,want in cases:
        c=box_decide(p,n)
        assert isinstance(c,Yes)==want,(p,c)
        if want:
            for x in product(range(9),repeat=n):
                assert eval_poly(p,x)==eval_certificate(c,x)>=0,(p,x,c)
                tested+=1
    K={(3,1):1,(1,3):1,(2,1):-4,(1,2):-4,(1,1):8}
    assert interaction_decide(K,{(3,):-1,(2,):4,(1,):-4},2)[0]
    assert not interaction_decide({(2,2):1},{(3,):-1},2)[0]
    assert interaction_decide({(3,3,3):1},{(3,):-1},3)[0]
    assert not interaction_decide({(3,3,3):1},{(4,):-1},3)[0]
    assert not interaction_decide({(3,1):1,(1,3):1,(2,2):-2}, {},2)[0]
    return tested

if __name__=="__main__":
    print(f"positive-box exact certificate evaluations: {self_test()}; interaction tests: 5")
