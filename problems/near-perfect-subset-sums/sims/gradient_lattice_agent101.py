#!/usr/bin/env python3
"""Exact gradient-lattice embedding and conditional projective packing diagnostics.
All theorem checks use integer arithmetic; no external libraries.
"""
import argparse
from collections import Counter
from functools import lru_cache
from math import comb, gcd, isqrt


def presentation_girth(k, h, K):
    return next(k*G for G in range(1,h+1) if (-K*G)%h <= k*G)


def embedding(k, h, K, w):
    """Return block labels, signed gradient slots, quotient starts.
    Presentation: delta has order h, k*a=K*delta, d=k*h.
    w must be a positive relation length with 2*w <= d.
    """
    assert w%k == 0 and 0 < 2*w <= k*h
    G=w//k; B0=(-K*G)%h
    assert B0 <= w
    e=gcd(G,h); u=G//e; H=h//e; B=B0//e
    assert B0%e==0 and gcd(u,H)==1
    q=H//u; E=(q-1)*u
    rem=B; bs=[]; starts=[0]
    for i in range(k):
        bi=min(rem,u); rem-=bi; bs.append(bi)
        starts.append((starts[-1]+(u*K if i==k-1 else 0)+bi)%H)
    assert rem==0 and starts[-1]==0
    blocks=[]; slots=[]; aa=[]; bb=[]
    for i in range(k):
        bi=bs[i]
        for j in range(h):
            x=(u*j-starts[i])%H
            if x<E:
                z=x//u
                blocks.append(z+1)
                slots.append((z+1) if x%u<bi else -(z+2))
            else:
                blocks.append(0)
                if x<E+bi: slots.append(q)
                elif x>=H-u+bi: slots.append(-1)
                else: slots.append(0)
            c=K if i==k-1 else 0
            aa.append(((i+1)%k)*h+(j+c)%h)
            bb.append(((i+1)%k)*h+(j+c+1)%h)
    return q, blocks, slots, aa, bb


def check_embedding(k,h,K,w):
    q, blocks, slots, aa, bb=embedding(k,h,K,w)
    assert q==k*h//w
    counts=Counter(slots)
    for j in range(1,q+1):
        assert counts[j]+counts[-j]==w
        assert counts[j]==counts[1] and counts[-j]==counts[-1]
    # The e_i-e_q are an integral basis of the zero-sum lattice. Exact
    # comparison on every basis vector proves the signed-slot identity
    # for all integer gradients in this finite presentation.
    for i in range(1,q):
        grad=[0]*(q+1); grad[i]=1; grad[q]=-1
        f=[int(b>=i) for b in blocks]
        for x,s in enumerate(slots):
            expected=0 if s==0 else (grad[s] if s>0 else -grad[-s])
            assert 2*f[x]-f[aa[x]]-f[bb[x]]==expected,(k,h,K,w,i,x,s)
    return q


def graph_checks(limit, all_relations):
    graphs=relations=basis=0
    for k in range(1,limit+1):
        for h in range(1,limit//k+1):
            for K in range(h):
                d=k*h; g=presentation_girth(k,h,K)
                graphs+=1
                if 2*g>d: continue
                ws=[g] if d>all_relations else [k*G for G in range(1,h//2+1) if (-K*G)%h<=k*G]
                for w in ws:
                    q=check_embedding(k,h,K,w)
                    relations+=1; basis+=q-1
    print(f'PASS: {graphs} presentations through d={limit}; {relations} relations; {basis} integral-basis vectors')


def primes(n):
    out=[]
    for p in range(2,n+1):
        if all(p%q for q in out if q<=isqrt(p)): out.append(p)
    return out


def factor(n):
    out=[]; q=2
    while q*q<=n:
        if n%q==0:
            out.append(q)
            while n%q==0: n//=q
        q+=1
    if n>1: out.append(n)
    return out


def logarithms(p):
    fac=factor(p-1)
    a=next(a for a in range(2,p) if all(pow(a,(p-1)//q,p)!=1 for q in fac))
    logs={}; x=1
    for i in range(p-1): logs[x]=i; x=x*a%p
    assert len(logs)==p-1
    return logs


def component(p,s,logs):
    n=(p-1)//2; inv=pow(s-1,-1,p)
    a=logs[s*inv%p]%n; b=logs[(s-2)*inv%p]%n
    t=gcd(gcd(a,b),n); d=n//t; a//=t; b//=t
    delta=(b-a)%d; k=gcd(delta,d); h=d//k
    assert h>1
    K=a*pow(delta//k,-1,h)%h
    return d,t,presentation_girth(k,h,K)


def factorial_val(n,p):
    v=0
    while n: n//=p; v+=n
    return v


def torsion_cap(m,r,p,lam):
    # |K|=binom(m,r)/p. Every prime of K[lambda] divides lambda.
    out=1
    for ell in factor(lam):
        v=factorial_val(m,ell)-factorial_val(r,ell)-factorial_val(m-r,ell)-(ell==p)
        assert v>=0
        out*=ell**v
    return out


@lru_cache(None)
def direct_bound(q,t,J):
    z=min(J,t*(q//2)); k,e=divmod(z,t)
    return comb(q,k)**(t-e)*comb(q,k+1)**e if e else comb(q,k)**t


@lru_cache(None)
def ball_bound(q,t,J):
    k=q//2; radius=min(J//2,t*k)
    if radius==0: return 1
    a=[comb(k,h)*comb(q-k,h) for h in range(min(k,radius)+1)]
    b=[1]
    for _ in range(t):
        c=[0]*min(len(a)+len(b)-1,radius+1)
        for i,u in enumerate(b):
            for j,v in enumerate(a[:len(c)-i]): c[i+j]+=u*v
        b=c
    return sum(b)


@lru_cache(None)
def packing_bounds(q,t,J):
    L=t*(q//2); j=min(J,L)
    old=max(2**j,sum(comb(L,i) for i in range(min(L,J//2)+1)))
    new=max(direct_bound(q,t,J),ball_bound(q,t,J))
    assert new>=old,(q,t,J,old,new)
    return old,new


def profiles(pmax,cmax):
    total=eligible=old_count=new_count=0; examples=[]; by_c=Counter(); ball_only=0
    for p in primes(pmax):
        if p<11: continue
        logs=logarithms(p)
        for s in range(3,p):
            d,t,g=component(p,s,logs)
            q=d//g
            if q<2: continue
            for c in range(1,cmax+1):
                m=c*p+2
                for B in range(c):
                    r=B*p+s
                    if 2*r>m: continue
                    total+=1
                    J=r//(2*c*g)
                    if J<1: continue
                    eligible+=1
                    lam=comb(c-1,B); cap=torsion_cap(m,r,p,lam)
                    old,new=packing_bounds(q,t,J)
                    old_count+=old>cap; new_count+=new>cap
                    if old<=cap<new:
                        by_c[c]+=1
                        ball_only+=direct_bound(q,t,J)<=cap
                        if len(examples)<15:
                            examples.append((p,c,r,d,t,g,J,lam,cap,old,new))
    print(f'PASS: {total} generic complement-normalized profiles; {eligible} minimum-radius eligible')
    print(f'old exclusions {old_count}; gradient exclusions {new_count}; strict extra {new_count-old_count}, ball-only {ball_only}')
    print('strict extras by c:',sorted(by_c.items()))
    print('(p,c,r,d,t,g,J,lambda,cap,old,new):')
    for row in examples: print(row)


if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--limit',type=int,default=128); p.add_argument('--all-relations',type=int,default=64); p.add_argument('--pmax',type=int,default=499);p.add_argument('--cmax',type=int,default=12)
    a=p.parse_args();graph_checks(a.limit,a.all_relations);profiles(a.pmax,a.cmax)
