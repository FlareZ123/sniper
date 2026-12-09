#!/usr/bin/env python3
"""Explicit size-preserving bijections for headroom-enriched B inversion sequences.
A leaf is (), an internal node is an ordered triple of subtrees.
shift=0: h=n-M trees, including empty word, maps to one ternary tree.
shift=1: h-1=n-1-M trees, nonempty word, maps to a pair with one fewer node.
"""
from functools import lru_cache
from itertools import product

LEAF=()

def label(w):
    if not w:return 0,0
    m,s=sorted(w+(0,), reverse=True)[:2]
    return len(w)-m,m-s

def valid(w):
    for i,a in enumerate(w):
        if not (0<=a<=i) or sum(b>a for b in w[:i])>=2:return False
    return True

def size(t):return 0 if not t else 1+sum(map(size,t))

def weight(s):w,f=s;return len(w)+sum(map(size,f))

def check(s,shift):
    w,f=s;h,d=label(w);assert valid(w) and h>=shift and len(f)==2*h+d-shift
    return h,d

def tail_last(s,shift):
    h,d=check(s,shift);w,f=s
    return max((j for j in range(1,d+1) if f[2*h-shift+j-1]),default=0)

def aux_last(s,shift):
    h,d=check(s,shift);w,f=s
    assert not tail_last(s,shift)
    return max((j for j in range(1,h+1) if f[h-shift+j-1]),default=0)

def last_type(w):
    if not w:return 'root',0
    p=w[:-1];M=max(p,default=0);n=len(p);v=w[-1]
    return ('II',M-v) if v<M else ('I',n+1-v)

def reduce_II(s,shift):
    w,f=s;typ,j=last_type(w);assert typ=='II'
    p=w[:-1];h,d=label(p);assert 1<=j<=d
    split=2*h-shift+j-1
    pforest=f[:split]+(f[split:split+3],)+(LEAF,)*(d-j)
    r=(p,pforest);assert tail_last(r,shift)==j and weight(r)==weight(s)
    return r

def expand_II(s,shift):
    w,f=s;h,d=check(s,shift);j=tail_last(s,shift);assert j
    idx=2*h-shift+j-1
    r=(w+(max(w)-j,), f[:idx]+f[idx])
    assert reduce_II(r,shift)==s
    return r

def fwd1(s,shift):
    assert tail_last(s,shift)==0
    while last_type(s[0])[0]=='II':s=reduce_II(s,shift)
    return s

def inv1(s,shift):
    assert last_type(s[0])[0]!='II'
    while tail_last(s,shift):s=expand_II(s,shift)
    return s

def reduce_I(s,shift):
    w,f=s;typ,i=last_type(w);assert typ=='I' and i>=2
    p=w[:-1];h,d=label(p);j=i-1;assert j<=h
    split=h-shift+j-1
    pforest=f[:split]+(f[split:split+3],)+(LEAF,)*(h-j+d)
    r=(p,pforest);assert aux_last(r,shift)==j and weight(r)==weight(s)
    return r

def expand_I(s,shift):
    w,f=s;h,d=check(s,shift);j=aux_last(s,shift);assert j
    idx=h-shift+j-1
    r=(w+(len(w)-j,), f[:idx]+f[idx])
    assert reduce_I(r,shift)==s
    return r

def fwd2(s,shift):
    assert aux_last(s,shift)==0
    while True:
        s=fwd1(s,shift);typ,i=last_type(s[0])
        if typ=='root' or i==1:return s
        s=reduce_I(s,shift)

def inv2(s,shift):
    typ,i=last_type(s[0]);assert typ=='root' or (typ=='I' and i==1)
    while True:
        s=inv1(s,shift)
        if not aux_last(s,shift):return s
        s=expand_I(s,shift)

def encode(w,forest,shift=0):
    h,d=label(w);forest=tuple(forest);assert h>=shift and len(forest)==h-shift
    s=(w,forest+(LEAF,)*(h+d));s=fwd2(s,shift)
    p,f=s
    if not p:return LEAF
    p=p[:-1];h,d=label(p)
    if shift and not p:
        assert len(f)==1
        return f[0],LEAF
    b=h-shift;assert len(f)==b+2
    child=encode(p,f[:b],shift)
    if not shift:return (f[b],f[b+1],child)
    a,c=child;return a,(f[b],f[b+1],c)

def decode(t,shift=0):
    if not shift:
        if not t:return (),()
        a,b,c=t;w,f=decode(c,shift)
        s=(w+(len(w),), f+(a,b))
    else:
        a,c=t
        if not c:s=((0,),(a,))
        else:
            u,v,d=c;w,f=decode((a,d),shift)
            s=(w+(len(w),), f+(u,v))
    w,f=inv2(s,shift);h,d=check((w,f),shift);assert not aux_last((w,f),shift)
    return w,f[:h-shift]

@lru_cache(None)
def trees(n):
    if n==0:return (LEAF,)
    return tuple((a,b,c) for i in range(n) for j in range(n-i) for a,b,c in product(trees(i),trees(j),trees(n-1-i-j)))

@lru_cache(None)
def forests(h,n):
    if h==0:return ((),) if n==0 else ()
    return tuple((a,)+b for i in range(n+1) for a,b in product(trees(i),forests(h-1,n-i)))

@lru_cache(None)
def words(n):
    if n==0:return ((),)
    return tuple(w+(i,) for w in words(n-1) for i in range(n) if sum(a>i for a in w)<2)

def all_enriched(n,shift):
    for k in range(shift,n+1):
        for w in words(k):
            h,d=label(w)
            for f in forests(h-shift,n-k):yield w,f

def main(N=8):
    from math import comb
    for shift in (0,1):
        for n in range(shift,N+1):
            ts=set(trees(n) if not shift else forests(2,n-1));enc=set();count=0
            for w,f in all_enriched(n,shift):
                t=encode(w,f,shift)
                assert (size(t) if not shift else sum(map(size,t)))==n-shift
                assert decode(t,shift)==(w,f)
                assert t not in enc;enc.add(t);count+=1
            assert enc==ts
            k=n-shift;r=1+shift
            assert count==r*comb(3*k+r,k)//(3*k+r)
            for t in ts:assert encode(*decode(t,shift),shift)==t
            print('shift',shift,'size',n,'trees and enriched words',count,'PASS',flush=True)
if __name__=='__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 8)
