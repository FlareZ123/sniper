#!/usr/bin/env python3
"""Exact singleton endpoint shift via polynomial rank-cell census and spectral derivative.
Uses the existing exact bare renewal, SymPy, and Fraction; no numerical fitting.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
import sympy as s
from bare_renewal121 import rank_words, by_dim, poly_kernel, apply, dot, gap_hist
from subtree_transfer121 import profile,kernel


def conv(a,b):
    z=Counter()
    for i,x in a.items():
        for j,y in b.items(): z[i+j]+=x*y
    return z


def weight_poly(dims,order):
    f=[Counter({profile(w)[-1]:1}) for w in by_dim(dims[0])]
    for i,(d,e) in enumerate(zip(dims,dims[1:])):
        o=tuple(j-i for j in order if j in (i,i+1)); W=by_dim(d); V=by_dim(e)
        nxt=[]
        for v in V:
            h=Counter()
            for k,w in enumerate(W): h.update(conv(f[k],kernel(w,v,o)))
            nxt.append(Counter({a+profile(v)[-1]:b for a,b in h.items()}))
        f=nxt
    z=Counter()
    for x in f:z.update(x)
    return z


def hist_poly():
    dims=(1,2,2,1);out=defaultdict(Counter); rev=defaultdict(Counter);n=0
    for order in rank_words(dims):
        a=order.index(0);c=order.index(3);n+=1
        p=weight_poly(dims,order)
        if a<c:out[a,c-a-1,5-c].update(p)
        else:rev[c,a-c-1,5-a].update(p)
    assert dict(out)==dict(rev)
    return out,n


def simplify(p):return {k:s.simplify(v) for k,v in p.items() if s.simplify(v)!=0}

def add(a,b,scale=1):
    z=defaultdict(lambda:s.S.Zero);z.update(a)
    for k,v in b.items():z[k]+=scale*v
    return simplify(z)


def run(t,hist):
    q=s.Rational
    lam=q(2,3)+s.sqrt(105)/15 if t==1 else q(20,3)+4*s.sqrt(645)/15
    lam2=(q(4,3) if t==1 else q(40,3))-lam
    b=s.simplify((q(3,2)*t-t*t)/(lam/t**2-(q(3,2)*t-t*t)/3))
    e={0:s.S.One,2:b};norm=s.simplify(dot(e,e))
    K={(0,0):t**4,(2,0):t**2*(2-q(3,2)*t),(0,2):t**2*(q(3,2)*t-t*t)}
    DK={(0,0):4*t**4,(2,0):4*t*t-q(9,2)*t**3,(0,2):q(9,2)*t**3-4*t**4}
    assert all(v==0 for v in add(apply(K,e),e,-lam).values())
    f=simplify({k:v/lam for k,v in apply(DK,e).items()})
    mu=s.simplify(dot(e,f)/norm)
    r=add(f,e,-mu)
    psi={2:s.S.One,0:-s.simplify(dot({2:1},e)/dot({0:1},e))}
    de=add(r,psi,s.simplify(lam2/(lam-lam2)*dot(psi,r)/dot(psi,psi)))
    assert s.simplify(dot(e,de))==0
    assert not add(add(de,apply(K,de),-1/lam),r,-1)
    h={g:sum(v*F(t)**k for k,v in p.items()) for g,p in hist.items()}
    dh={g:sum(k*v*F(t)**k for k,v in p.items()) for g,p in hist.items()}
    old,_=gap_hist((1,1),F(t));assert Counter(h)==old
    G=poly_kernel(h);DG=poly_kernel(dh)
    den=s.simplify(dot(e,apply(G,e)))
    kap=s.simplify(den/norm/lam**2)
    alpha=s.simplify((dot(e,apply(DG,e))+2*dot(de,apply(G,e)))/den-2*mu)
    beta=s.simplify(1-mu/2)
    diff=s.simplify(alpha-beta)
    for k,v in [('t',t),('lambda',lam),('mu',mu),('kappa',kap),('alpha',alpha),('beta',beta),('alpha-beta',diff)]: print(k,'=',v,'~',s.N(v,20))
    # Strict sign at both tested weights, certified algebraically.
    assert diff.is_negative

if __name__=='__main__':
    h,n=hist_poly();print('rank-order cells',n, 'gap profiles',len(h),flush=True)
    for t in (1,2):run(t,h)
    print('PASS')
