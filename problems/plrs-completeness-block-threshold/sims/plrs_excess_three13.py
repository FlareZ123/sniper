#!/usr/bin/env python3
"""Exact all-length root-two PLRS, nonterminal excess 3.
Analytic prerequisite: if first 2L-1 gaps nonnegative and v_m>0,
v_(m-1)<=3, v_m<=7. See manuscript.
Credit Critic and A18 for the unwrapped recursion/event method.
"""
from collections import Counter
from functools import lru_cache
import heapq,sys,time

def first_negative(V,L=0,stop=None):
    shifts=Counter(V)
    q=dict(shifts);heap=list(q);heapq.heapify(heap)
    mass=0;E=len(V)
    def add(n,x):
        if stop is not None and n>stop:return
        if n not in q:q[n]=x;heapq.heappush(heap,n)
        else:q[n]+=x
    while heap:
        n=heapq.heappop(heap)
        if stop is not None and n>stop:return None
        b=q.pop(n)
        if b<0:return n
        if b==0:continue
        mass+=b
        if not L:assert mass<=E
        if L:add(n+L,b)
        for a,w in shifts.items():
            add(n+a,-w*b);add(n+a+1,w*b)
    if stop is not None:return None
    raise AssertionError('nonzero unwrapped polynomial cannot have a finite nonnegative quotient')

@lru_cache(maxsize=500000)
def neg(V):return first_negative(V)
def admissible(V):
    w=Counter(V)
    return all(v<=1+2*w.get(i-1,0) for i,v in w.items())

def check(t):
    E=2*t+3
    kmax=E*(E-t)//t-1 if t else E*(E-1)-1
    counts=Counter();survivors=[];unwrapped=[]
    def trial(V,m):
        if len(V)!=E or not admissible(V):return
        counts['full_profiles']+=1
        L=m+1
        if first_negative(V,stop=m+V[0]) is not None:return
        counts['unwrapped_pass']+=1;unwrapped.append((L,V))
        f=first_negative(V,L,stop=2*m)
        if f is not None:return
        counts['literal_pass']+=1;survivors.append((L,V))
    def complete(W,F,p):
        counts['low_leaves']+=1
        if t==0:
            for m in range(W[-1]+1,F-W[0]):trial(W,m)
        elif t==1:
            for m in range(W[-1]+1,F+1):trial(W+(m,),m)
        elif p>=2:
            m=W[-1]+2
            if m-1<=F:trial(W+(m-1,)*p+(m,)*t,m)
        else:
            for a in range(W[-1]+1,F+1):trial(W+(a,)*p+(a+1,)*t,a+1)
    def visit(W,remaining,p):
        counts['nodes']+=1
        F=neg(W)
        if F<W[-1]:return
        if remaining==0:complete(W,F,p);return
        for a in range(W[-1],F+1):
            X=W+(a,)
            if admissible(X):visit(X,remaining-1,p)
    for p in ([0] if t<=1 else range(t//2,4)):
        if t>1 and t>1+2*p:continue
        low_mass=E-t-p
        for k in range(2,kmax+1):visit((k,),low_mass-1,p)
    return kmax,dict(counts),unwrapped,survivors

if __name__=='__main__':
    ts=map(int,sys.argv[1:]) if len(sys.argv)>1 else range(8)
    for t in ts:
        start=time.monotonic();ans=check(t)
        print('t=',t,'E=',2*t+3,'kmax/counts/unwrapped/passing=',ans,'seconds=',time.monotonic()-start,flush=True)
        assert ans[-1]==([(9,(2,4,6))] if t==0 else [])
