#!/usr/bin/env python3
"""Exact certificate for all monotone four-radius counts in subcubic trees.

Requires subcubic_four_radius.py (and its existing subcubic_three_radius.py
dependency). NumPy uses bounded exact integer min-plus arrays; optional Numba
only accelerates the literal common-menu checks. No floating-point LP.
"""
import subcubic_four_radius as S
from collections import defaultdict, Counter
from functools import lru_cache
import itertools as I
import numpy as np
try:
    from numba import njit
except ImportError:
    def njit(**kwargs):
        return lambda f: f

R=set(S.R)|{(((),), ((((),),), (((),),))), ((), (((),), ((),))),
            ((), ((), (((),), ((),))))}
G=set([()]+[(t,) for t in R]+[tuple(sorted((t,u)))
      for t,u in I.combinations_with_replacement(sorted(R),2)])-R
T=(R-{((),)})|{((t,),) for t in G}
ZERO=((0,0,0,0),)
assert (len(R),len(G),len(T))==(31,497,527)
assert max(map(S.size,G))==27 and max(map(S.size,T))==29

def menu(t,k):
    return tuple(p[:k] for p in S.whole(t) if not any(p[k:]))

def pareto(ps):
    ps=list(ps); k=len(ps[0])
    return tuple(p[:k] for p in S.pareto(tuple(p)+(0,)*(4-k) for p in ps))

def common(ps):
    it=iter(sorted(ps)); P=next(it)
    for Q in it:
        P=pareto(tuple(max(a,b) for a,b in zip(p,q)) for p in P for q in Q)
    return P

def append(dp,P):
    z=np.full_like(dp,999); cap=tuple(n-1 for n in dp.shape)
    for p in P:
        a,*b=p
        if all(v<=w for v,w in zip(b,cap)):
            i=tuple(slice(v,None) for v in b)
            j=tuple(slice(None,w+1-v) for v,w in zip(b,cap))
            np.minimum(z[i],dp[j]+a,out=z[i])
    return z

def fit(dp,Q,w,y=None):
    if y is None: caps=(w,)*dp.ndim
    else: caps=(w,w,y)
    return any(all(b<=c for b,c in zip(p[1:],caps)) and
               p[0]+int(dp[tuple(c-b for b,c in zip(p[1:],caps))])<=w
               for p in Q)

def pure(m,k):
    b=defaultdict(set); d=defaultdict(set)
    shift=max(map(S.size,G|T))//m
    def add(t,D):
        q,r=divmod(S.size(t),m)
        D[r].add(tuple(tuple(a-q+shift for a in p) for p in menu(t,k)))
    for t in G: add(t,b)
    for t in T: add(t,d)
    d[0].add(((shift,)*k,))
    assert all(any(max(p)<=shift for p in P) for P in b.pop(0,set()))
    H={r:S.worst(ps) for r,ps in b.items()}
    J={r:S.worst(ps) for r,ps in d.items()}
    C={r:common(ps) for r,ps in H.items()}
    D={r:common(ps) for r,ps in J.items()}
    maxw=m*(shift+1)+shift
    dp0=np.zeros((maxw+1,)*(k-1),dtype=np.int16)
    exc=[]; counts=Counter()
    def walk(i,M,s,ns,dp):
        counts['zero-free']+=1
        for n,Q in D.items():
            counts['remainder']+=1
            if not fit(dp,Q,shift*(len(ns)+1)+(s+n+m-1)//m):
                exc.append((ns,n))
        for r in range(i,m):
            if r not in C: continue
            rot=((M<<r)|(M>>(m-r)))&((1<<m)-1)
            if rot&1:
                if (s+r)%m==0:
                    counts['bundle']+=1
                    if not fit(dp,C[r],shift*(len(ns)+1)+(s+r)//m):
                        exc.append((ns+(r,),-1))
            else:
                walk(r,M|rot,s+r,ns+(r,),append(dp,C[r]))
    walk(1,1,0,(),dp0)
    first=(sum(map(len,H.values())),sum(map(len,J.values())),
           counts['zero-free'],counts['bundle'],counts['remainder'],len(exc))
    assert first=={4:(8,6,10,6,40,9),9:(35,17,285,118,2565,279),
                   16:(128,87,7236,2134,115776,2007)}[m],first
    print('pure',m,'common',first,flush=True)
    @lru_cache(None)
    def cm(r,i): return common(H[r][i:])
    for ns,n in sorted(exc,key=lambda t:(len(t[0]),sum(t[0]),t)):
        w=shift*(len(ns)+(n!=-1))+(sum(ns)+max(n,0)+m-1)//m
        Z=np.zeros((w+1,)*(k-1),dtype=np.int16); rest=None
        @lru_cache(None)
        def suf(i,j):
            if i==len(ns): return rest
            end=i+1
            while end<len(ns) and ns[end]==ns[i]: end+=1
            p=suf(end,0); P=cm(ns[i],j)
            for _ in range(i,end): p=append(p,P)
            return p
        def rec(i,j,dp):
            counts['refine']+=1
            if int(np.min(dp+suf(i,j)[(slice(None,None,-1),)*(k-1)]))<=w:
                counts['prune']+=1; return
            assert i<len(ns),('pure actual failure',m,ns,n,w)
            for u in range(j,len(H[ns[i]])):
                rec(i+1,u if i+1<len(ns) and ns[i+1]==ns[i] else 0,
                    append(dp,H[ns[i]][u]))
        for Q in [((0,)*k,)] if n==-1 else J[n]:
            rest=append(Z,Q); rec(0,0,Z); suf.cache_clear()
    last=(counts['refine'],counts['prune'])
    assert last=={4:(39,31),9:(1996,1616),16:(77030,66019)}[m],last
    print('pure',m,'PASS',last,flush=True)


M=27
assert max(map(S.size,G))<=M and max(map(S.size,T))<=M+2

@lru_cache(None)
def all_menus():
    by=defaultdict(set); br=defaultdict(set)
    for t in G: by[S.size(t)].add(S.whole(t))
    for t in T: br[S.size(t)].add(S.whole(t))
    br[0].add(ZERO)
    H={r:S.worst(ps) for r,ps in by.items()}
    J={r:S.worst(ps) for r,ps in br.items()}
    C={r:S.common(ps) for r,ps in H.items()}
    D={r:S.common(ps) for r,ps in J.items()}
    assert (sum(map(len,H.values())),sum(map(len,J.values())))==(151,216)
    return H,J,C,D

def budget(x,y,z):
    return x+y+z,y+z,z

@njit(cache=True)
def fit_cases(dp,cases,offs,profiles):
    out=np.ones(len(cases),np.bool_)
    for t in range(len(cases)):
        r,x,y,z=cases[t]; w=x+y+z; v=y+z
        ok=False
        for j in range(offs[r],offs[r+1]):
            a,b,c,d=profiles[j]
            if b<=w and c<=v and d<=z and a+int(dp[w-b,v-c,z-d])<=w:
                ok=True; break
        out[t]=ok
    return out

def mixed(active):
    H,J,C,D=all_menus(); sizes=sorted(C); resid=sorted(D)
    masks=[sum(1<<s for s in range(m,m*(M+1),m)) for m in active]
    off=[0]; flat=[]
    for r in range(max(resid)+1):
        flat.extend(D.get(r,())); off.append(len(flat))
    off=np.array(off,np.int32); flat=np.array(flat,np.int16)
    inds=tuple((4,9,16).index(m) for m in active)
    def fill(u):
        x=[0,0,0]
        for i,t in zip(inds,u): x[i]=t
        return tuple(x)
    @lru_cache(None)
    def cases(n,upper):
        out=[]
        for r in resid:
            N=n+r
            for v in I.product(*(range(1,b+1) for b in upper[:-1])):
                cur=sum(a*b for a,b in zip(active,v))
                last=(N-cur+active[-1]-1)//active[-1]
                if 1<=last<=upper[-1] and cur+last*active[-1]<N+min(active):
                    out.append((r,)+fill(v+(last,)))
        return np.array(out,np.int16).reshape((-1,4))
    nodes=checks=0; exc=[]
    def walk(i,B,n,ns,upper,dp):
        nonlocal nodes,checks
        nodes+=1
        ca=cases(n,upper); checks+=len(ca)
        if len(ca):
            ok=fit_cases(dp,ca,off,flat)
            for r,x,y,z in ca[~ok]:
                exc.append((int(x),int(y),int(z),ns,int(r)))
        for j in range(i,len(sizes)):
            s=sizes[j]; BB=B|(B<<s); cap=[]
            for m,mask,b in zip(active,masks,upper):
                a=BB&mask
                cap.append(min(b,((a&-a).bit_length()-1)//m-1) if a else b)
            if min(cap)<1 or n+s>sum(a*b for a,b in zip(active,cap)): continue
            w,v,z=budget(*fill(cap))
            walk(j,BB,n+s,ns+(s,),tuple(cap),
                 append(dp[:w+1,:v+1,:z+1],C[s]))
    upper=(M,)*len(active); w,v,z=budget(*fill(upper))
    walk(0,1,0,(),upper,np.zeros((w+1,v+1,z+1),np.int16))
    first=(nodes,checks,len(exc))
    expected={(4,9):(6694,267634,284),(4,16):(35370,1045410,201),
              (9,16):(35417,1390054,1960),(4,9,16):(54372,4498387,3270)}
    assert first==expected[active],(active,first)
    print('mixed common',active,first,flush=True)
    counts=Counter()
    @lru_cache(None)
    def cm(r,i): return S.common(H[r][i:])
    for x,y,z,ns,r in sorted(exc,key=lambda t:(len(t[3]),sum(t[3])+t[4],t)):
        w,v,z=budget(x,y,z)
        Z=np.zeros((w+1,v+1,z+1),np.int16); rest=None
        @lru_cache(None)
        def suf(i,j):
            if i==len(ns): return rest
            end=i+1
            while end<len(ns) and ns[end]==ns[i]: end+=1
            p=suf(end,0); P=cm(ns[i],j)
            for _ in range(i,end): p=append(p,P)
            return p
        def rec(i,j,dp):
            counts['refine']+=1
            if int(np.min(dp+suf(i,j)[::-1,::-1,::-1]))<=w:
                counts['prune']+=1; return
            assert i<len(ns),('mixed actual failure',active,x,y,z,ns,r)
            for u in range(j,len(H[ns[i]])):
                rec(i+1,u if i+1<len(ns) and ns[i+1]==ns[i] else 0,
                    append(dp,H[ns[i]][u]))
        for Q in J[r]:
            rest=append(Z,Q); rec(0,0,Z); suf.cache_clear()
    last=(counts['refine'],counts['prune'])
    expected={(4,9):(2618,2317),(4,16):(1892,1659),
              (9,16):(24353,21668),(4,9,16):(35131,31134)}
    assert last==expected[active],(active,last)
    print('mixed PASS',active,last,flush=True)

if __name__=='__main__':
    pure(4,2); pure(9,3); pure(16,4)
    for active in ((4,9),(4,16),(9,16),(4,9,16)): mixed(active)
    print('PASS: all monotone four-radius budgets')
