#!/usr/bin/env python3
"""Exact certificate for arbitrary mixed 9/16 capacities of subcubic trees.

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

R=set(S.R)|{(((),), ((((),),), (((),),)))}
G=set([()]+[(t,) for t in R]+[tuple(sorted((t,u)))
      for t,u in I.combinations_with_replacement(sorted(R),2)])-R
T=(R-{((),)})|{((t,),) for t in G}
ZERO=((0,0,0,0),)
assert (len(R),len(G),len(T))==(29,436,464)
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
    assert first=={9:(33,16,285,118,2565,281),
                   16:(112,80,7236,2134,115776,2009)}[m],first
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
    assert last=={9:(1977,1581),16:(74959,64380)}[m],last
    print('pure',m,'PASS',last,flush=True)

@njit(cache=True)
def fit_cases(dp,cases,offs,profiles):
    out=np.ones(len(cases),np.bool_)
    for t in range(len(cases)):
        r,x,y=cases[t]; w=x+y
        ok=False
        for j in range(offs[r],offs[r+1]):
            a,b,c,d=profiles[j]
            if b<=w and c<=w and d<=y and a+int(dp[w-b,w-c,y-d])<=w:
                ok=True; break
        out[t]=ok
    return out

def mixed():
    by=defaultdict(set); br=defaultdict(set)
    for t in G: by[S.size(t)].add(S.whole(t))
    for t in T: br[S.size(t)].add(S.whole(t))
    br[0].add(ZERO)
    H={r:S.worst(ps) for r,ps in by.items()}
    J={r:S.worst(ps) for r,ps in br.items()}
    C={r:S.common(ps) for r,ps in H.items()}
    D={r:S.common(ps) for r,ps in J.items()}
    sizes=sorted(C); resid=sorted(D); M=max(sizes)-1
    assert (sum(map(len,H.values())),sum(map(len,J.values())))==(135,186)
    mask9=sum(1<<s for s in range(9,9*(M+1),9))
    mask16=sum(1<<s for s in range(16,16*(M+1),16))
    off=[0]; flat=[]
    for r in range(max(resid)+1):
        flat.extend(D.get(r,())); off.append(len(flat))
    off=np.array(off,np.int32); flat=np.array(flat,np.int16)
    @lru_cache(None)
    def cases(n,X,Y):
        out=[]
        for r in resid:
            N=n+r
            for x in range(1,min(X,(N-1)//9)+1):
                y=max(1,(N-9*x+15)//16)
                if y>min(Y,(N-1)//16): continue
                if x>1 and 9*(x-1)+16*y>=N: continue
                out.append((r,x,y))
        return np.array(out,np.int16).reshape((-1,3))
    nodes=checks=0; exc=[]
    def walk(i,B,n,ns,X,Y,dp):
        nonlocal nodes,checks
        nodes+=1
        ca=cases(n,X,Y); checks+=len(ca)
        if len(ca):
            ok=fit_cases(dp,ca,off,flat)
            for r,x,y in ca[~ok]:
                exc.append((int(x),int(y),ns,int(r)))
        for j in range(i,len(sizes)):
            s=sizes[j]
            if n+s>9*X+16*Y: break
            BB=B|(B<<s); a=BB&mask9; b=BB&mask16
            XX=min(X,((a&-a).bit_length()-1)//9-1) if a else X
            YY=min(Y,((b&-b).bit_length()-1)//16-1) if b else Y
            if XX<1 or YY<1 or n+s>9*XX+16*YY: continue
            w=XX+YY
            walk(j,BB,n+s,ns+(s,),XX,YY,append(dp[:w+1,:w+1,:YY+1],C[s]))
    walk(0,1,0,(),M,M,np.zeros((2*M+1,2*M+1,M+1),np.int16))
    first=(nodes,checks,len(exc))
    assert first==(35417,1390053,1960),first
    print('mixed common',first,flush=True)
    counts=Counter()
    @lru_cache(None)
    def cm(r,i): return S.common(H[r][i:])
    for x,y,ns,r in sorted(exc,key=lambda t:(len(t[2]),sum(t[2])+t[3],t)):
        w=x+y; Z=np.zeros((w+1,w+1,y+1),np.int16); rest=None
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
            assert i<len(ns),('mixed actual failure',x,y,ns,r)
            for u in range(j,len(H[ns[i]])):
                rec(i+1,u if i+1<len(ns) and ns[i+1]==ns[i] else 0,
                    append(dp,H[ns[i]][u]))
        for Q in J[r]:
            rest=append(Z,Q); rec(0,0,Z); suf.cache_clear()
    last=(counts['refine'],counts['prune'])
    assert last==(21794,19117),last
    print('mixed PASS',last,flush=True)

def boundary():
    # The repaired final component can be two vertices larger than a closed
    # block. At y=27 the only irreducible case beyond the bounded census
    # has fifteen order-27 blocks and the order-29 repaired remainder.
    A=[t for t in G if S.size(t)==27]
    Q=[t for t in T if S.size(t)>27]
    assert len(A)==len(Q)==1 and S.size(Q[0])==29
    assert max(S.size(t) for t in G if S.size(t)<27)==25
    assert max(S.size(t) for t in T if S.size(t)<29)<=27
    w,y=28,27
    D=np.zeros((w+1,w+1,y+1),np.int16)
    for _ in range(15): D=append(D,S.whole(A[0]))
    best=min(a+int(D[w-b,w-c,y-d]) for a,b,c,d in S.whole(Q[0])
             if b<=w and c<=w and d<=y)
    assert best==20 and fit(D,S.whole(Q[0]),w,y)
    print('large-budget boundary PASS',best,flush=True)

if __name__=='__main__':
    pure(9,3); pure(16,4); mixed(); boundary()
    print('PASS: all (x+y,x+y,x+y,y) budgets, capacity 9x+16y')
