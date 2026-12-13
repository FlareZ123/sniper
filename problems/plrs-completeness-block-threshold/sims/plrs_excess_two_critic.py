#!/usr/bin/env python3
"""Exact all-length search for root-two PLRS, nonterminal excess 2.
Prerequisite analytic bound: v_m <= 5, v_(m-1) <= 2 on every passing profile.
No external libraries or machine-integer assumptions.
"""
from collections import Counter, defaultdict
import heapq


def first_negative(V, L=0, stop=None):
    """Return first negative coefficient, or None through stop (inclusive).
    (1-z^L+(1-z)V)B=V; L=0 means omit the wrap, not z^0.
    V is the tuple of exponents with repetitions.
    """
    shifts=Counter(V)
    q=dict(shifts)
    heap=list(q);heapq.heapify(heap)
    mass=0
    E=len(V)
    def add(n,x):
        if stop is not None and n>stop:
            return
        if n not in q:
            q[n]=x;heapq.heappush(heap,n)
        else:
            q[n]+=x
    while heap:
        n=heapq.heappop(heap)
        if stop is not None and n>stop:
            return None
        b=q.pop(n)
        if b<0:
            return n
        if b==0:
            continue
        mass+=b
        if not L:
            assert mass<=E # coefficientwise convolution identity
        if L:
            add(n+L,b)
        for a,w in shifts.items():
            add(n+a,-w*b)
            add(n+a+1,w*b)
    if stop is not None:
        return None
    raise AssertionError('nonzero unwrapped polynomial cannot have a finite nonnegative quotient')


def admissible(V):
    w=Counter(V)
    return all(v<=1+2*w.get(i-1,0) for i,v in w.items())


def check(t):
    E=2*t+2
    kmax=E*(E-t)//t-1
    counts=Counter(); survivors=[]
    def complete(W, F):
        counts['low_leaves']+=1
        if t==1:
            ends=((m,0) for m in range(W[-1]+1,F+1))
        else:
            r=pred
            if r==2:
                ends=((W[-1]+2,r),) if W[-1]+1<=F else ()
            else:
                ends=((a+1,r) for a in range(W[-1]+1,F+1))
        for m,r in ends:
            V=W+(m-1,)*r+(m,)*t
            if len(V)!=E or not admissible(V):
                continue
            counts['full_profiles']+=1
            L=m+1
            # For every passing B, U must be nonnegative through m+k.
            if first_negative(V,stop=m+V[0]) is not None:
                continue
            counts['unwrapped_pass']+=1
            if first_negative(V,L,stop=2*m) is not None:
                continue
            counts['literal_pass']+=1
            survivors.append((L,V))
    def visit(W,remaining):
        counts['nodes']+=1
        F=first_negative(W)
        if F<W[-1]:
            return
        if remaining==0:
            complete(W,F)
            return
        # Any next exponent after F would leave a negative coefficient
        # at F before the final degree.  All lower multiplicities fixed.
        for a in range(W[-1], F+1):
            X=W+(a,)
            if admissible(X):
                visit(X,remaining-1)
    for pred in ([0] if t==1 else range(1,3)):
        if t>1 and t>1+2*pred:
            continue
        low_mass=E-t-pred
        for k in range(2,kmax+1):
            visit((k,),low_mass-1)
    return kmax,dict(counts),survivors

if __name__=='__main__':
    for t in range(1,6):
        ans=check(t)
        print('terminal r_m =',t+1,'E=',2*t+2,'kmax/counts/survivors=',ans,flush=True)
        assert not ans[2]
