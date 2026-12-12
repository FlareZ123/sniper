#!/usr/bin/env python3
"""Exact Q[p,t] checks for the fixed-q hook quotient decomposition.

This verifies the symbolic polynomial identity for q=5 and q=6 in
Q[p,t]. It is an exact algebraic check, not a finite numerical sample.
"""
from fractions import Fraction
from math import comb, factorial

def clean(a): return {k: v for k, v in a.items() if v}
def add(a, b):
    c = dict(a)
    for k, v in b.items(): c[k] = c.get(k, Fraction(0)) + v
    return clean(c)
def neg(a): return {k: -v for k, v in a.items()}
def sub(a, b): return add(a, neg(b))
def mul(a, b):
    c = {}
    for i, x in a.items():
        for j, y in b.items(): c[i+j] = c.get(i+j, Fraction(0)) + x*y
    return clean(c)
def scale(a, x): return clean({k: v*x for k, v in a.items()})
def div_linear(a, c):
    """Exact division by (p+c)."""
    if not a: return {}
    work, quotient = dict(a), {}
    for k in range(max(a), 0, -1):
        lead = work.get(k, Fraction(0))
        if lead:
            quotient[k-1] = quotient.get(k-1, Fraction(0)) + lead
            work[k] = work.get(k, Fraction(0)) - lead
            work[k-1] = work.get(k-1, Fraction(0)) - c*lead
    assert work.get(0, Fraction(0)) == 0, (a, c, work)
    return clean(quotient)
def const(n): return {0: Fraction(n)}
def var(): return {1: Fraction(1)}
def prod_linear(cs):
    out = const(1)
    for c in cs: out = mul(out, add(var(), const(c)))
    return out

def badd(a, b):
    c = dict(a)
    for k, v in b.items(): c[k] = c.get(k, Fraction(0)) + v
    return {k:v for k,v in c.items() if v}
def bneg(a): return {k:-v for k,v in a.items()}
def bsub(a,b): return badd(a,bneg(b))
def bmul(a,b):
    c={}
    for (i,j),x in a.items():
        for (k,l),y in b.items(): c[i+k,j+l]=c.get((i+k,j+l),Fraction(0))+x*y
    return {k:v for k,v in c.items() if v}
def bscale(a,x): return {k:v*x for k,v in a.items() if v*x}
def from_p(a): return {(k,0):v for k,v in a.items()}
def tplus(a): return {(0,1):Fraction(1),(0,0):Fraction(a)}
def bprod_tplus(shifts):
    out={(0,0):Fraction(1)}
    for a in shifts: out=bmul(out,tplus(a))
    return out

def choose_poly(r):
    return scale(prod_linear(list(range(0,-r,-1))),Fraction(1,factorial(r)))

def verify_q(q):
    C=scale(prod_linear(list(range(1,q+2))),Fraction(1,factorial(q)))
    tr=bprod_tplus(list(range(q)))
    tcoeff={}
    for (pe,te),coeff in tr.items():
        assert pe==0
        tcoeff[te]=tcoeff.get(te,Fraction(0))+coeff
    d={j:scale(C,coeff) for j,coeff in tcoeff.items()}

    # L_p(t^k)=(p+k+1)t^k + sum_{j<k}(-1)^(k-j)*C(k+1,j)*t^j.
    qcoeff={}
    for j in range(q,-1,-1):
        rhs=dict(d.get(j,{}))
        for k in range(j+1,q+1):
            rhs=sub(rhs,scale(qcoeff[k],Fraction((-1)**(k-j)*comb(k+1,j))))
        qcoeff[j]=div_linear(rhs,j+1)
    Q={}
    for j,cp in qcoeff.items():
        for pe,coeff in cp.items(): Q[pe,j]=Q.get((pe,j),Fraction(0))+coeff
    Q={k:v for k,v in Q.items() if v}

    M=scale(prod_linear(list(range(1,q+1))),Fraction(1,factorial(q)))
    alphas,words=[],[]
    for r in range(1,q):
        ar=scale(sub(choose_poly(r),const(((-1)**r)*(1-r)**q)),
                 Fraction(q*comb(q-1,r)))
        alphas.append(ar)
        words.append([j for j in range(q) if j!=r]+[r+1])
    asum={}
    for a in alphas: asum=add(asum,a)
    beta=sub(sub(M,const(factorial(q))),asum)

    B=bprod_tplus(list(range(q)))
    Cword=bprod_tplus([1]*q)
    RHS=badd(bmul(from_p(beta),B),bscale(Cword,Fraction(factorial(q))))
    for a,shifts in zip(alphas,words):
        RHS=badd(RHS,bmul(from_p(a),bprod_tplus(shifts)))
    assert Q==RHS,(q,Q,RHS,bsub(Q,RHS))
    assert add(add(beta,const(factorial(q))),asum)==M
    print(f"q={q}: exact identity in Q[p,t] verified.")

for q in (5,6): verify_q(q)
