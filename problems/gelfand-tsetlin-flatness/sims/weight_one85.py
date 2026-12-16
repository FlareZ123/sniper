#!/usr/bin/env python3
"""Finite diagnostics only: literal beta-set transitions, and alternating
skew tableau multiplicities in first modular window. No computation is
used in the universal proof. Python standard library only."""
from functools import lru_cache
from collections import Counter

@lru_cache(None)
def partitions(n, cap=None):
    if n == 0:
        return ((),)
    cap = min(n, n if cap is None else cap)
    return tuple((a,) + tail for a in range(cap, 0, -1)
                 for tail in partitions(n-a, a))

def small_hook_cores(p):
    yield ()
    for size in range(1, (p*p)//4 + 1):
        for a in partitions(size, p-1):
            if a[0]+len(a)-1 < p:
                yield a

def betas(a, L):
    return {a[i]-i-1 if i < len(a) else -i-1 for i in range(L)}

def shape(b):
    return tuple(x+i+1 for i,x in enumerate(sorted(b,reverse=True)) if x+i+1>0)

def tops(b,p):
    out=sorted((x for x in b if x+p not in b),reverse=True)
    assert len(out)==p and len({x%p for x in out})==p
    return out

def move(b,x,d):
    assert x in b and x+d not in b
    return b-{x}|{x+d}

def meet(a,b):
    return tuple(min(x,y) for x,y in zip(a,b))

def check_core(a,p):
    L=len(a)+3*p+5
    b=betas(a,L)
    ts=tops(b,p)
    byres={x%p:x for x in ts}
    bs=[move(b,x,p) for x in ts]
    ls=[shape(c) for c in bs]
    for i,(x,y) in enumerate(zip(ts,ts[1:])):
        I=meet(ls[i],ls[i+1])
        if x-y==1:
            pred=move(b,x,p-1)
            assert all(t-p < -L or t-p in pred for t in pred)
            assert shape(pred)==I
            assert move(bs[i],x+p,-1)==pred
            assert move(bs[i+1],x,-1)==pred
            for j,c in enumerate(bs):
                removals=[t for t in c if t%p==x%p and t-1>=-L and t-1 not in c]
                assert len(removals)==(j in (i,i+1))
            yield 'unit_gap'
            continue
        v=byres[(x-1)%p];u=byres[(y+1)%p]
        if v==x-p-1:
            u=x
        else:
            assert u==y+p+1
            v=y
        assert u-v==p+1
        pred=move(b,u,-1)
        tt=tops(pred,p)
        assert tt==[u-1 if z==u else v+1 if z==v else z for z in ts]
        new=[]
        for z,c,w in zip(ts,bs,tt):
            rem=u+p if z==u else v+1 if z==v else u
            assert [t for t in c if t%p==u%p and t-1>=-L and t-1 not in c]==[rem]
            d=move(c,rem,-1)
            assert d==move(pred,w,p)
            new.append(shape(d))
        assert meet(new[i],new[i+1])==I
        yield 'paired' if x==u and y==v else 'left' if x==u else 'right'
    return ls

def contains(a,b):
    return len(a)>=len(b) and all(x>=y for x,y in zip(a,b))

@lru_cache(None)
def skew(a,b):
    if not contains(a,b):return 0
    if a==b:return 1
    return sum(skew(a[:i]+((x-1,) if x>1 else ())+a[i+1:],b)
               for i,x in enumerate(a)
               if x>(a[i+1] if i+1<len(a) else 0)
               and x>(b[i] if i<len(b) else 0))

def main():
    # Enumerate small-hook cores without enumerating all partitions up to p^2/4:
    # each nonempty core has first part w, height <=p-w; enumerate directly.
    def tails(cap,l):
        yield ()
        if l:
            for x in range(1,cap+1):
                for t in tails(x,l-1):yield (x,)+t
    for p in (2,3,5,7,11,13):
        counts=Counter();nc=0
        for a in [()]+[(w,)+t for w in range(1,p) for t in tails(w,p-w-1)]:
            nc+=1;counts.update(check_core(a,p))
        print('transitions',p,nc,dict(counts),flush=True)
    for p in (2,3,5,7,11,13):
        cases=edges=0
        for s in range(p):
            for a in partitions(s):
                B=betas(a,len(a)+3*p+5)
                ls=[shape(move(B,x,p)) for x in tops(B,p)]
                for k in range(1,p):
                    for mu in partitions(k):
                        M=[skew(l,mu) for l in ls];m=0
                        for i,c in enumerate(M[:-1]):
                            m=c-m
                            assert m>=0 and (m>0)==(c>0 and M[i+1]>0)
                            edges+=1
                        assert M[-1]==m
                        cases+=1
        print('multiplicities',p,cases,edges,flush=True)
        skew.cache_clear()

if __name__=='__main__':main()
