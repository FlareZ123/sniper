#!/usr/bin/env python3
"""Exact scalar minimum-trace recurrence and output-sensitive path enumeration.
All arithmetic uses integers/Fraction; no floating-point predicates.
"""
from fractions import Fraction as Q
from math import isqrt, prod
from itertools import product
import argparse

def intercepts(e):
    """c[0]=0 for first vertex; choices[i] is optimal prefix trace at edge i."""
    c = [Q(0)]
    choices = []
    for w in e:
        a = c[-1]
        p,q = a.numerator,a.denominator
        s = (p+isqrt(w*q*q))//q
        cand = [(Q(t)+w/(t-a), t) for t in (s,s+1) if t>a]
        b=min(x for x,_ in cand)
        c.append(b)
        choices.append(tuple(t for x,t in cand if x==b))
    return c,choices

def min_trace(e, strict=True):
    c,_=intercepts(e)
    z=c[-1]
    return z.numerator//z.denominator+1 if strict else -((-z.numerator)//z.denominator)

def max_pivot_words(e, total):
    c,choices=intercepts(e)
    if total<c[-1]: return
    for s in product(*choices):
        sums=(0,)+s+(total,)
        d=tuple(sums[i+1]-sums[i] for i in range(len(sums)-1))
        assert all(x>0 for x in d)
        yield d

def floorq(x): return x.numerator//x.denominator
def ceilq(x): return -floorq(-x)

def pred_sums(c,U,w,strict):
    """All integers c<s<U with (s-c)(U-s)>w (or >=w).
    Find a maximizing integer near midpoint, then binary search each flank.
    O(log U) rational comparisons, even for an empty range.
    """
    lo=floorq(c)+1; hi=ceilq(U)-1
    if lo>hi:return range(0)
    m=(c+U)/2
    a=max(lo,min(hi,floorq(m)))
    b=max(lo,min(hi,ceilq(m)))
    def val(s):return (s-c)*(U-s)
    mid=max((a,b),key=val)
    def good(s):return val(s)>w if strict else val(s)>=w
    if not good(mid):return range(0)
    l,r=lo,mid
    while l<r:
        t=(l+r)//2
        if good(t):r=t
        else:l=t+1
    first=l
    l,r=mid,hi
    while l<r:
        t=(l+r+1)//2
        if good(t):l=t
        else:r=t-1
    return range(first,l+1)

def words_at_trace(e,total,mode='pd'):
    """All positive integer diagonals with the stated total and PD/PSD/singular.
    For pd/psd every visited recursive branch is nonempty: polynomial delay.
    Singular recursion has exact equality and may have dead branches.
    """
    c,_=intercepts(e)
    strict=mode=='pd'; equal=mode=='singular'
    assert mode in ('pd','psd','singular')
    def visit(i,S,eta):
        if i==0:
            if S>=1 and (S==eta if equal else S>eta if strict else S>=eta):yield (S,)
            return
        U=Q(S)-eta; w=e[i-1]
        for s in pred_sums(c[i-1],U,w,strict):
            target=w/(U-s)
            for prefix in visit(i-1,s,target):
                yield prefix+(S-s,)
    if total>c[-1] or (not strict and total>=c[-1]):
        yield from visit(len(e),total,Q(0))

def singular_min(e):
    """Exact, no arbitrary cap; may be exponential (even length 2 is divisor search)."""
    c,_=intercepts(e)
    for S in range(ceilq(c[-1]),sum(w+1 for w in e)+1):
        if next(words_at_trace(e,S,'singular'),None) is not None:return S
    raise AssertionError('divisor construction must exist')

def pivots(e,d):
    x=Q(d[0]);out=[x]
    for w,a in zip(e,d[1:]):
        if x<=0:return None
        x=a-w/x;out.append(x)
    return out

def comps(S,n):
    if n==1:
        if S>=1:yield (S,)
    else:
        for a in range(1,S-n+2):
            for b in comps(S-a,n-1):yield (a,)+b

def brute(e,S):
    pd=set();ps=set();sing=set();best=None
    for d in comps(S,len(e)+1):
        x=pivots(e,d)
        if x is None:continue
        t=x[-1]
        if best is None or t>best:best=t
        if t>=0:ps.add(d)
        if t>0:pd.add(d)
        if t==0:sing.add(d)
    return pd,ps,sing,best

def check(maxlen,maxweight):
    words=0;budgets=0;paths=0;singmins=0;integral=0
    for m in range(1,maxlen+1):
        for e in product(range(1,maxweight+1),repeat=m):
            words+=1;c,ch=intercepts(e);T=min_trace(e);Ts=min_trace(e,False)
            assert T==floorq(c[-1])+1 and Ts==ceilq(c[-1])
            for S in sorted(set((Ts-1,Ts,T,T+1))):
                if S<m+1:continue
                A,B,C,D=brute(e,S);budgets+=1;paths+=len(A)+len(C)
                assert set(words_at_trace(e,S,'pd'))==A,(e,S,'pd')
                assert set(words_at_trace(e,S,'psd'))==B,(e,S,'psd')
                assert set(words_at_trace(e,S,'singular'))==C,(e,S,'singular')
                assert bool(A)==(S>c[-1]);assert bool(B)==(S>=c[-1])
                if S>=c[-1]:
                    assert D==S-c[-1],(e,S,D,c[-1])
                    assert set(max_pivot_words(e,S))=={d for d in B if pivots(e,d)[-1]==D}
            if c[-1].denominator==1:
                integral+=1;S=int(c[-1]);assert singular_min(e)==S
                assert len(set(words_at_trace(e,S,'singular')))==prod(len(q) for q in ch)
            if m<=3:
                S=singular_min(e);singmins+=1
                assert any(words_at_trace(e,S,'singular'))
                for t in range(Ts,S+1):
                    assert bool(brute(e,t)[2])==(t==S)
            assert min_trace(e[::-1])==T
            for i in range(1,m):
                a,b=min_trace(e[:i]),min_trace(e[i:])
                assert T in (a+b-1,a+b)
    print(f'PASS: {words} edge words, {budgets} exact trace budgets, {paths} feasible path records, {integral} integral-intercept words, {singmins} exact singular minima')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--maxlen',type=int,default=3);p.add_argument('--maxweight',type=int,default=6)
    args=p.parse_args();check(args.maxlen,args.maxweight)
