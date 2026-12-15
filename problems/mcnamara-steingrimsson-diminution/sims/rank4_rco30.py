#!/usr/bin/env python3
"""Independent exact regression for coatom overlap localization and rank-four RCO.
Run next to coatom_cut30.py. Safety is checked in the actual permutation poset.
No duplicate-block characterization or hybrid path theorem is used in the test.
"""
from functools import lru_cache
from itertools import combinations
import argparse
import time
from coatom_cut30 import sep, std, occurrences, proper_connected

E = ()

@lru_cache(None)
def pats(t):
    return frozenset(occurrences(t)) | {E}

@lru_cache(None)
def children(t):
    if len(t) <= 1:
        return 1, (t,) if t else ()
    for q in (1, -1):
        cuts = [0] + [i for i in range(1,len(t)) if (max(t[:i]) < min(t[i:]) if q==1 else min(t[:i]) > max(t[i:]))] + [len(t)]
        if len(cuts)>2:
            return q, tuple(std(t[a:b]) for a,b in zip(cuts,cuts[1:]))
    raise AssertionError(t)

@lru_cache(None)
def factors(t,q):
    if not t: return ()
    if len(t)==1: return (t,)
    sign, cs=children(t)
    return cs if q==sign else (t,)

def join(q, cs):
    out=[]
    if q==1:
        n=0
        for c in cs:
            out.extend(v+n for v in c);n+=len(c)
    else:
        n=sum(map(len,cs))
        for c in cs:
            n-=len(c);out.extend(v+n for v in c)
    return tuple(out)

@lru_cache(None)
def coatoms(t):
    return tuple(sorted({std(t[:i]+t[i+1:]) for i in range(len(t))}))

@lru_cache(None)
def bad_bottoms(t):
    bad=set()
    for u in pats(t):
        for x in pats(u):
            if x and len(u)-len(x)>=3 and not proper_connected(x,u):
                bad.update(pats(x))
    return frozenset(bad)

@lru_cache(None)
def above_coatoms(s,t):
    return frozenset(z for z in coatoms(t) if s in pats(z))

@lru_cache(None)
def interval_below(s,t):
    return frozenset(x for x in pats(t) if s in pats(x))

@lru_cache(None)
def mandatory(s,q,parts,i):
    fs=factors(s,q)
    pre=join(q,parts[:i]);post=join(q,parts[i+1:])
    l=max(j for j in range(len(fs)+1) if join(q,fs[:j]) in pats(pre))
    r=min(j for j in range(len(fs)+1) if join(q,fs[j:]) in pats(post))
    return join(q,fs[l:r]) if l<r else E

@lru_cache(None)
def rco(s,t,required=frozenset()):
    """Independent brute exact dual recursive atom order with a fixed prefix set.
    Return a valid first order or None. Directly implements both axioms.
    """
    cs=above_coatoms(s,t)
    assert required<=cs
    if not cs: return ()
    def go(left,prev,covered,earlier_elements):
        if not left: return prev
        choices=left & required if left & required else left
        for c in sorted(choices):
            req=above_coatoms(s,c) & covered
            common=interval_below(s,c) & earlier_elements
            witness=frozenset().union(*(interval_below(s,z) for z in req))
            if not common<=witness:continue
            if rco(s,c,req) is None:continue
            ans=go(left-{c},prev+(c,),covered|above_coatoms(s,c),earlier_elements|interval_below(s,c))
            if ans is not None:return ans
        return None
    return go(cs,(),frozenset(),frozenset())

def local_order(s,t):
    """Use local full RCOs in large children, then small coatom positions."""
    q,ps=children(t)
    C=above_coatoms(s,t)
    out=[];large=False
    for i,T in enumerate(ps):
        if len(T)<3:continue
        b=mandatory(s,q,ps,i)
        assert len(T)-len(b)<=len(t)-len(s)
        assert b not in bad_bottoms(T)
        loc=rco(b,T)
        assert loc is not None,(s,t,T,b)
        for Y in loc:
            c=join(q,ps[:i]+(Y,)+ps[i+1:]);assert c in C
            assert c not in out
            out.append(c);large=True
    if not large:return None
    for i,T in enumerate(ps):
        if len(T)>=3:continue
        for Y in coatoms(T):
            c=join(q,ps[:i]+(Y,)+ps[i+1:])
            if c in C and c not in out:out.append(c)
    assert frozenset(out)==C
    return tuple(out)

@lru_cache(None)
def connected_required(s,c,S):
    if len(S)<=1:return True
    lower={z:above_coatoms(s,z) for z in S}
    seen={next(iter(S))}
    while True:
        nxt={z for z in S-seen if any(lower[z]&lower[y] for y in seen)}
        if not nxt:return seen==S
        seen|=nxt

def verify(maxn):
    totals=[0]*5
    for n in range(2,maxn+1):
        counts=[0]*5;start=time.time()
        for t in sep(n):
            q,ps=children(t)
            for i,T in enumerate(ps):
                if len(T)<3:continue
                for Y,Yp in combinations(coatoms(T),2):
                    c=join(q,ps[:i]+(Y,)+ps[i+1:]);e=join(q,ps[:i]+(Yp,)+ps[i+1:])
                    assert c!=e
                    actual=set(coatoms(c))&set(coatoms(e))
                    expected={join(q,ps[:i]+(Z,)+ps[i+1:]) for Z in set(coatoms(Y))&set(coatoms(Yp))}
                    assert actual==expected,(t,i,Y,Yp,actual,expected)
                    counts[0]+=1
            for s in pats(t):
                if len(t)-len(s)!=4 or s in bad_bottoms(t):continue
                counts[1]+=1
                order=local_order(s,t)
                if order is None:
                    counts[2]+=1
                    assert rco(s,t) is not None,(s,t)
                    continue
                prev=set();lower=set()
                for c in order:
                    req=above_coatoms(s,c)&lower
                    common=interval_below(s,c)&prev
                    witness=frozenset().union(*(interval_below(s,z) for z in req))
                    assert common<=witness,(s,t,c,order)
                    assert connected_required(s,c,req),(s,t,c,req)
                    assert rco(s,c,req) is not None,(s,t,c,req)
                    counts[3]+=1
                    prev.update(interval_below(s,c));lower.update(above_coatoms(s,c))
                counts[4]+=1
        totals=[a+b for a,b in zip(totals,counts)]
        print(f'n={n}: overlap pairs, safe rank4, no-large, rooted checks, constructed = {counts}; {time.time()-start:.2f}s',flush=True)
    print('PASS:',totals,flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--maxn',type=int,default=7);args=p.parse_args();verify(args.maxn)
