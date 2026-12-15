#!/usr/bin/env python3
"""Polynomial exact disconnected-subinterval test for separable permutation intervals.
A23, 2026-12-15. All permutations zero-based, standardized tuples; empty allowed.
No exhaustive subpattern enumeration in contains()/obstructed(). The optional
small-order checker independently enumerates subsets and duplicated intervals.
"""
from functools import lru_cache
from itertools import permutations, combinations
import argparse
import time

@lru_cache(None)
def standard(w):
    r={x:i for i,x in enumerate(sorted(w))}
    return tuple(r[x] for x in w)

@lru_cache(None)
def cuts(p,sign):
    """All finest sign-sum block boundaries, including both ends."""
    out=[0];mx=-1;n=len(p)
    for i,x in enumerate(p):
        mx=max(mx,x if sign==1 else n-1-x)
        if mx==i:out.append(i+1)
    return tuple(out)

@lru_cache(None)
def root(p):
    if len(p)<2:return 0,()
    sign=1 if len(cuts(p,1))>2 else -1
    bs=cuts(p,sign)
    if len(bs)<=2:raise ValueError('top is not separable: '+str(p))
    return sign,tuple(standard(p[a:b]) for a,b in zip(bs,bs[1:]))

@lru_cache(None)
def join(sign,parts):
    out=[];total=sum(map(len,parts));off=0
    for p in parts:
        shift=off if sign==1 else total-off-len(p)
        out.extend(x+shift for x in p);off+=len(p)
    return tuple(out)

@lru_cache(None)
def contains(p,t):
    if not p:return True
    if len(p)>len(t):return False
    if len(p)==len(t):return p==t
    if len(p)==1:return True
    sign,ch=root(t);bs=cuts(p,sign);k=len(bs)-1
    reachable={0}
    for child in ch:
        reachable={b for a in reachable for b in range(a,k+1)
                   if bs[b]-bs[a]<=len(child) and contains(standard(p[bs[a]:bs[b]]),child)}
        if not reachable:return False
        if k in reachable:return True
    return False

@lru_cache(None)
def small_candidates(delta,sign):
    """At most three possible indecomposable duplicate blocks after shrinking."""
    if len(delta)<=2:
        return tuple(p for p in permutations(range(3))
                     if len(cuts(p,sign))==2 and contains(delta,p))
    if len(cuts(delta,sign))==2:return (delta,)
    return (join(-sign,(delta,(0,))),join(-sign,((0,),delta)))

@lru_cache(None)
def obstructed(p,t):
    """True iff [p,t] has a disconnected subinterval of rank >=3.
    Caller must supply a separable t and p<=t. Includes empty p if desired.
    """
    if len(t)-len(p)<3:return False
    sign,ch=root(t);bs=cuts(p,sign);k=len(bs)-1;s=len(ch)
    seg={(a,b):standard(p[bs[a]:bs[b]]) for a in range(k+1) for b in range(a,k+1)}
    fits=[{(a,b) for (a,b),q in seg.items() if contains(q,child)} for child in ch]
    pre=[{0}]
    for j in range(s):
        pre.append({b for a,b in fits[j] if a in pre[-1]})
    assert k in pre[-1],(p,t)
    suf=[set() for _ in range(s+1)];suf[s]={k}
    for j in reversed(range(s)):
        suf[j]={a for a,b in fits[j] if b in suf[j+1]}
    # A: both copies of the obstruction lie within a single root child.
    for j,child in enumerate(ch):
        for a,b in fits[j]:
            if a in pre[j] and b in suf[j+1] and obstructed(seg[a,b],child):return True
    # B: duplicated block crosses root children i<j.  The four cut indices
    # split p into prefix, local left context, middle delta, local right
    # context, suffix. The duplicate may contain no bottom letters.
    for i in range(s):
        if len(ch[i])<3:continue
        for j in range(i+1,s):
            if len(ch[j])<3:continue
            for a in pre[i]:
                for d in suf[j+1]:
                    if a>d:continue
                    for b in range(a,d+1):
                        L=seg[a,b]
                        for c in range(b,d+1):
                            R=seg[c,d];delta=seg[b,c]
                            for pi in small_candidates(delta,sign):
                                if len(L)+len(pi)>len(ch[i]) or len(pi)+len(R)>len(ch[j]):continue
                                if contains(join(sign,(L,pi)),ch[i]) and contains(join(sign,(pi,R)),ch[j]):return True
    return False

# Independent small-order reference: all distinct subpatterns and literal
# contiguous-position-and-value duplicates, no use of obstruction DP.
@lru_cache(None)
def sep(n):
    if n==0:return ((),)
    if n==1:return ((0,),)
    out=[]
    for k in range(1,n):
        for a in sep(k):
            if len(cuts(a,1))>2:continue
            for b in sep(n-k):out.append(join(1,(a,b)))
    return tuple(out+[tuple(n-1-x for x in q) for q in out])

@lru_cache(None)
def down(t):
    if not t:return frozenset({()})
    out={t}
    for j in range(len(t)):
        out.update(down(standard(t[:j]+t[j+1:])))
    return frozenset(out)

@lru_cache(None)
def literal_duplicate_bottoms(t):
    out=set();n=len(t)
    for k in range(3,n//2+1):
        for i in range(n-2*k+1):
            a=t[i:i+k];b=t[i+k:i+2*k]
            lo=min(a+b);hi=max(a+b)
            if hi-lo+1!=2*k:continue
            if max(a)<min(b):sign=1
            elif max(b)<min(a):sign=-1
            else:continue
            pi=standard(a)
            if pi!=standard(b) or len(cuts(pi,sign))!=2:continue
            out.add(standard(t[:i]+t[i+k:]))
    return frozenset(out)

@lru_cache(None)
def reference_bad(t):
    out=set()
    for q in literal_duplicate_bottoms(t):out.update(down(q))
    for i in range(len(t)):
        out.update(reference_bad(standard(t[:i]+t[i+1:])))
    return frozenset(out)

def check(nlo,nhi):
    start=time.monotonic();grand=0
    for n in range(nlo,nhi+1):
        total=bad=0
        for t in sep(n):
            ref=reference_bad(t)
            for p in down(t):
                assert contains(p,t),(p,t)
                got=obstructed(p,t);want=p in ref
                if got!=want:raise AssertionError((p,t,got,want))
                total+=1;bad+=got
        grand+=total
        print(f'n={n} tops={len(sep(n))} intervals={total} obstructed={bad} total={grand} elapsed={time.monotonic()-start:.3f}',flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--lo',type=int,default=1);parser.add_argument('--hi',type=int,default=8)
    a=parser.parse_args();check(a.lo,a.hi)
