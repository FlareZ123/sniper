#!/usr/bin/env python3
"""Leaf-sink mass budget on zero-component hulls, plus nonprimitive isolated orders.
Exact scalar necessary caps; no numerical root decisions.
"""
from fractions import Fraction as F
from itertools import product
from functools import lru_cache
from math import gcd,lcm
from forest_leaf_mass75 import factor,divs,cyclo,phi,vp,ceilq,first_multiple
from forest_leaf_parent57 import three_rows,large_rows,expand

@lru_cache(None)
def degtypes(L,z,g0):
    E=g0+z-1
    if E<0:return ()
    def gen(d,e):
        if d>L:
            if e==0: yield ()
            return
        for k in range(e//(d-1)+1):
            for x in gen(d+1,e-k*(d-1)):yield (k,)+x
    return tuple(gen(2,E))

def posres(x):
    y=x%1
    return y if y else F(1)

def upper(x,strict=False):
    x=F(x)
    return (x.numerator-1)//x.denominator if strict else x.numerator//x.denominator

@lru_cache(None)
def base_cap(L,k,U,sig):
    """Maximum relaxed h-1 on the reduced zero hull, in units s=M/U.
    Good blocks all meet internal vertices, z>=2; off-hull cuts discount
    permits the hull to replace the original quotient. k=k0 prime-to-ell.
    Marked blocks contain leaf sinks, hence each uses positive internal mass.
    """
    assert (U-1)%k==0
    I=F(U)*(1-sig)
    a={d:(1-d)%k or k for d in range(L+1)}
    best=0
    for z in range(2,L+1):
        for g0 in range(L-z+1):
            for gt in degtypes(L,z,g0):
                g=(g0,)+gt; ds=(0,)+tuple(range(2,L+1))
                mass0=sum(gd*a[d] for gd,d in zip(g,ds))
                g1total=(U-1-mass0)//k
                for bt in product(*(range(v+1) for v in gt)):
                    b=(g0,)+bt
                    internal0=sum((gd-bd)*a[d] for gd,bd,d in zip(g,b,ds))
                    for b1 in range(L-z-sum(b)+1):
                        bsum=sum(b)+b1
                        g1max=min(g1total,b1+upper((I-internal0)/k,bsum>0))
                        if g1max<b1:continue
                        best=max(best,sum(g)+g1max-1)
    assert best<=U-2
    return best

@lru_cache(None)
def iso_cap(L,r,C,U,sig,zero0=False):
    """All-leaf pole cap, arbitrary ell-primary scale including nonprimitive.
    C=K/M, U=ell^j; mass measured in units R=K/U (not M/U).
    R|nM iff zero0. A marked singleton leaf is already a residue denominator.
    """
    T=F(U)/C; S=T*sig; I=T-S
    assert zero0==(((r+1)*T).denominator==1)
    a={d:posres(r*T*(d-1)) for d in range(L+1)}
    best=-1
    for z in range(0 if zero0 else 1,L+1):
        for g0 in range(L-z+1):
            for gt in degtypes(L,z,g0):
                g=(g0,)+gt; ds=(0,)+tuple(range(2,L+1))
                for bt in product(*(range(v+1) for v in gt)):
                    b=(g0,)+bt
                    for b1 in range(L-z-sum(b)+1):
                        bsum=sum(b)+b1
                        if z+bsum==0:continue
                        for s0 in range(g0+1):
                            k=bsum-s0
                            if s0*a[0]>S or (z+k>0 and s0*a[0]>=S):continue
                            mass0=sum(gd*a[d] for gd,d in zip(g,ds))
                            internal0=sum((gd-bd)*a[d] for gd,bd,d in zip(g,b,ds))
                            g1max=min(upper(T-mass0,z>0), b1+upper(I-internal0,k>0))
                            if g1max<b1:continue
                            best=max(best,sum(g)+g1max-1-s0)
    return best

def weights(ell,u):
    return [F(1,ell**j) if j<u else F(1,(ell-1)*ell**(u-1)) for j in range(1,u+1)]

def base_bound(L,k,ell,u,sig):
    return sum(a*base_cap(L,k,ell**j,sig) for j,a in enumerate(weights(ell,u),1))

def iso_bound(L,r,C,ell,u,sig):
    return sum(a*iso_cap(L,r,C,ell**j,sig,((r+1)*F(ell**j)/C).denominator==1) for j,a in enumerate(weights(ell,u),1))

def witness(Q,t,ell):
    a=vp(t,ell)
    if a==0:return F(vp(Q**t-1,ell))
    if ell==2 and a==1:return F(vp(Q+1,2))
    return F(1,phi(ell**a))

@lru_cache(None)
def base_witnesses(p,f,n,g):
    Q=p**(f//g)
    out=[]
    for k in divs(n):
        for ell,_ in factor(cyclo(Q,g*k)):
            b=vp(k,ell);k0=k//ell**b
            assert (ell-1)%k0==0
            out.append((ell,k,k0,ell**b*witness(Q,g*k,ell)))
    return tuple(out)

@lru_cache(None)
def iso_nonprimitive(Q,t):
    # Nonprimitive primes divide t; avoid factorizing potentially huge Phi_t(Q).
    c=cyclo(Q,t)
    return tuple((ell,witness(Q,t,ell)) for ell,_ in factor(t) if c%ell==0)

def tail_need(cap,ell,V,u0):
    # Every further scale also bounded by I-1.  Nonnegative or negative
    # partial caps both valid; b=0 supplies simple I >= (ell-1)V+1.
    best=1; total=F(0)
    for b in range(u0):
        if b:total+=F(cap(ell**b),ell**b)
        best=max(best,1+ceilq((ell-1)*ell**b*(V-total)))
    return best

def refine_row(row,N):
    M0,p,f,n,g,L,sig,t,v,D,need,w,Ireq=row
    Q=p**(f//g);C=F(t,g*v);r=n-1
    details=[]
    for ell,k,k0,V in base_witnesses(p,f,n,g):
        u=max(1,vp(D,ell))
        # D already includes all prior necessary exponents, so skipping
        # smaller u is safe; no assumption of exact valuation of M.
        core=D//ell**vp(D,ell)
        while core*ell**u<=N and base_bound(L,k0,ell,u,sig)<V:u+=1
        D=lcm(D,ell**u)
        if D>N or gcd(D,f)!=g:return None
        Ireq=max(Ireq,tail_need(lambda U:base_cap(L,k0,U,sig),ell,V,u))
        details.append(('base',ell,k,k0,V,u,base_bound(L,k0,ell,u,sig)))
    # Nonprimitive orders may have v_ell(K) different from v_ell(M).
    # Since K=C*M, v_ell(K)=v_ell(M)+v_ell(t)-v_ell(g*v).
    for ell,V in iso_nonprimitive(Q,t):
        delta=vp(t,ell)-vp(g*v,ell)
        u=max(vp(D,ell),1-delta)
        core=D//ell**vp(D,ell)
        # We don't assume iso_bound is monotone: loop every smaller allowed
        # exponent (first successful value yields necessary lower bound).
        while core*ell**u<=N and iso_bound(L,r,C,ell,u+delta,sig)<V:u+=1
        D=lcm(D,ell**u)
        if D>N or gcd(D,f)!=g:return None
        # For a guaranteed u+delta >= this value, use lower fixed-scale caps.
        Ireq=max(Ireq,tail_need(lambda U:iso_cap(L,r,C,U,sig,((r+1)*F(U)/C).denominator==1),ell,V,u+delta))
        details.append(('isolated-nonprimitive',ell,V,u+delta,iso_bound(L,r,C,ell,u+delta,sig)))
    need=max(need,ceilq(Ireq/(1-sig)))
    M1=first_multiple(D,need,f,g,N)
    if M1 is None:return None
    return M1,p,f,n,g,L,sig,t,v,D,need,w,Ireq,tuple(details)

def rows(N,nmin=2,nmax=None):
    bc,old,ex=three_rows(N,nmin,nmax)
    b2,_,lg=large_rows(N,nmin,nmax)
    assert bc==b2
    return bc,tuple(len(x) for x in [old,ex,lg]),[sorted(y for row in x if (y:=refine_row(row,N)) is not None) for x in [old,ex,lg]]

if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser(description=__doc__)
 ap.add_argument('N',type=int,nargs='?',default=10**6)
 ap.add_argument('--min-rank',type=int,default=2)
 ap.add_argument('--max-rank',type=int)
 args=ap.parse_args()
 bc,old,res=rows(args.N,args.min_rank,args.max_rank)
 print('N',args.N,'ranks',args.min_rank,args.max_rank,'base families',bc,'old counts',old,'new counts',tuple(map(len,res)),flush=True)
 for lab,rs in zip(['THREE','EXCEPTION','LARGE'],res):
  for row in rs[:12]:print(lab,row,flush=True)
