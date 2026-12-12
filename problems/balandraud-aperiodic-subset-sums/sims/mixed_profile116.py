#!/usr/bin/env python3
"""Exact closure of all 459 mixed_adapt11.py residuals (p >= 37).
Standard library only. Uses A11's exact bound_m, cert, partial_ok and energylog.
"""
from collections import Counter
from fractions import Fraction as R
from functools import lru_cache
from math import gcd
from mixed_adapt11 import F, Q, prime, cs, logup, bound_m, cert, partial_ok, energylog

def residuals():
    out=[]
    # The preceding theorem handles p>=97 and every residual has odd rank 2.
    for p in range(37,97):
        if not prime(p): continue
        d=2;u=1
        while (1<<u)*p*p<p**6:
            N=1<<u;M=N*p*p;L=logup(M)
            bounds,_=bound_m(p,N,d,M,L)
            if bounds:
                todo=[bounds]
                while todo:
                    a,b=todo.pop()
                    if cert(p,N,d,u,M,a,b,L): continue
                    if a==b: out.append((p,u,a));continue
                    c=(a+b)//2;todo.extend(((a,c),(c+1,b)))
            u+=1
    assert len(out)==459 and len(set(out))==459
    return sorted(out)

def cap(m,q,M):
    return max(a for a in range(m) if q*F(a)<F(m) and F(a)<M//q)

def graded(p,u,m):
    M=(1<<u)*p*p;D=2*(p-1)
    # A nonzero linear product of degree < D has annihilator dimension <=1.
    # Greedy top-degree product is possible; all Walsh indices of degree <=D
    # restrict to distinct characters on each binary syndrome.
    return m-D>=cap(m,p,M) and m-cap(m,2,M)>2*D

def requirements(p,u,m):
    N=1<<u;M=N*p*p;L=cs(4*(p-1))-1;n=m-u
    req=[]
    for B in range(n+1):
        b=next((b for b in range(2,p+1) if partial_ok(p,u,2,M,m,m,L,b,B)),None)
        req.append(b-1 if b is not None else None)
    return n,L,req

def min_energy(n,L,req,q,labels,a=1):
    """Min over sorted occupancy profiles failing every required prefix growth.
    a=1 uses single costs. Other units (mod sign) use joint costs r^2+(ar)^2.
    Every actual profile has energy at least the relaxed sorted assignment.
    """
    assert gcd(a,q)==1
    costs=sorted(min(i,q-i)**2+(min(a*i%q,(-a*i)%q)**2 if a!=1 else 0)
                 for i in range(q) for _ in range(labels))
    prefix=[0]
    for c in costs: prefix.append(prefix[-1]+c)
    Bmax=max((B for B,v in enumerate(req) if v is not None),default=0)
    infinity=n*max(costs)+1
    def rest(rem,i,k):
        x,y=divmod(rem,k)
        if i+x+bool(y)>len(costs): return infinity
        return k*(prefix[i+x]-prefix[i])+(y*costs[i+x] if y else 0)
    @lru_cache(None)
    def dp(k,i,P,W):
        # At the current sorted prefix, every previously crossed budget fails.
        if P==n: return 0
        if i>=len(costs): return infinity
        if P>=Bmax: return rest(n-P,i,k)
        if n-P>k*(len(costs)-i): return infinity
        best=infinity
        for x in range(1,min(k,n-P)+1):
            if any(req[P+j] is not None and W+j*j//4>=req[P+j]
                   for j in range(1,min(x,Bmax-P)+1)):
                break  # every larger x crosses the same forbidden budget
            best=min(best,x*costs[i]+dp(x,i+1,P+x,W+x*x//4))
        return best
    ans=dp(L,0,0,0);nodes=dp.cache_info().currsize;dp.cache_clear()
    return (None if ans>=infinity else ans),nodes

def exp_neg_upper(x):
    # For rational x>=0, exp(-x) <= reciprocal of partial positive Taylor sum.
    t=s=R(1)
    for k in range(1,65): t=t*x/k;s+=t
    return 1/s

def check():
    counts=Counter();worst=R(0);worstrow=None;states=0
    for p,u,m in residuals():
        if graded(p,u,m):
            counts['graded']+=1;continue
        assert u in (1,2)
        n,L,req=requirements(p,u,m);N=1<<u;M=N*p*p
        eupper=energylog(M,m,logup(M));single={};exclude=True
        for q in (p,2*p):
            en,nodes=min_energy(n,L,req,q,N*p//q);states+=nodes
            counts['single_profiles']+=1;single[q]=en
            if en is not None and 49*Q*en<=5*q*q*eupper: exclude=False
        if exclude:
            counts['single']+=1;continue
        # All remaining cases have binary rank one; both order families exist.
        assert u==1 and all(e is not None for e in single.values())
        total=R(0)
        for q in (p,2*p):
            vals=[]
            for a in range(2,(q+1)//2):
                if gcd(a,q)!=1: continue
                en,nodes=min_energy(n,L,req,q,N*p//q,a);states+=nodes
                counts['pair_profiles']+=1
                assert en is not None
                vals.append(en)
            assert len(vals)==(p-3)//2
            T=exp_neg_upper(R(49*single[q],5*q*q))
            Z=exp_neg_upper(R(49*min(vals),10*q*q))
            # At most one inversion pair in each unit orbit exceeds Z.
            total+=2*(T+((p-3)//2)*Z)*(p+1)
        D=min(F(m)-1,M-1);need=R(M,D)-1
        assert total<need,(p,u,m,float(total),float(need))
        ratio=total/need
        if ratio>worst:worst=ratio;worstrow=(p,u,m)
        counts['orbit']+=1
        print('orbit PASS',p,u,m,'ratio<',float(ratio),flush=True)
    assert counts=={'graded':35,'single_profiles':848,'single':392,'pair_profiles':1228,'orbit':32},counts
    assert worst<R(645,1000)
    print('PASS',dict(counts),'states',states,'worst',worstrow,float(worst))
if __name__=='__main__':check()
