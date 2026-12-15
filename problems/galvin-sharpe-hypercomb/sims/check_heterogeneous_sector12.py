#!/usr/bin/env python3
"""Exact finite checks of two-boundary fibres and decorated matching polynomials."""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
import random

def add(p,q):
    r=[F(0)]*max(len(p),len(q))
    for k,x in enumerate(p): r[k]+=x
    for k,x in enumerate(q): r[k]+=x
    return trim(r)
def trim(p):
    while len(p)>1 and not p[-1]: p.pop()
    return p
def mul(p,q):
    r=[F(0)]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): r[i+j]+=x*y
    return trim(r)
def prod(ps):
    r=[F(1)]
    for p in ps: r=mul(r,p)
    return r
def logconcave(p):
    assert all(x>0 for x in p),p
    assert all(p[i]*p[i]>=p[i-1]*p[i+1] for i in range(1,len(p)-1)),p

def independent_sets(edges,n):
    masks=[sum(1<<v for v in e) for e in edges]
    for m in range(1<<n):
        if all((m&e).bit_count()<=1 for e in masks):
            yield frozenset(i for i in range(n) if m>>i&1)

def growth(edges,root):
    seen={root}; done=set(); out=[]
    while len(done)<len(edges):
        for i,e in enumerate(edges):
            if i not in done and len(seen & e)==1:
                v,=seen&e
                fresh=e-seen
                out.append((i,v,fresh))
                seen |= e; done.add(i)
                break
        else: raise AssertionError("not a connected incidence tree")
    return out

def fibres(edges,n):
    outer=growth(edges,0)
    classes=defaultdict(list)
    for S in independent_sets(edges,n):
        if len(S)<2: continue
        i,v,fresh=next(t for t in reversed(outer) if t[2]&S)
        u,=fresh&S
        assert v not in S
        prefix=[edges[t[0]] for t in outer[:next(j for j,t in enumerate(outer) if t[0]==i)]]
        inner=growth(prefix,v)
        S1=S-{u}
        f,_,fresh1=next(t for t in reversed(inner) if t[2]&S1)
        w,=fresh1&S1
        key=(i,f,frozenset(S1-{w}))
        classes[key].append((u,w))
        assert u in fresh and w in fresh1
    for (i,f,R),pairs in classes.items():
        v=next(t[1] for t in outer if t[0]==i)
        prev=[edges[t[0]] for t in outer[:next(j for j,t in enumerate(outer) if t[0]==i)]]
        A=next(t[2] for t in outer if t[0]==i)
        B=next(t[2] for t in growth(prev,v) if t[0]==f)
        assert len(pairs)==len(A)*len(B)
        assert set(pairs)=={(a,b) for a in A for b in B}
    return len(classes)

def matching_direct(n,edges,a,b):
    ans=[F(0)]
    for mask in range(1<<len(edges)):
        seen=set(); k=0
        for i,(u,v) in enumerate(edges):
            if mask>>i&1:
                if u in seen or v in seen: break
                seen|={u,v}; k+=1
        else:
            term=prod([[1,b[i]] for i in range(len(edges)) if not mask>>i&1]+
                      [[1,a[v]] for v in range(n) if v not in seen])
            ans=add(ans,[F(0)]*k+term)
    return ans

def matching_dp(n,edges,a,b):
    """Polynomial recurrence with all edge-tooth factors retained."""
    @lru_cache(None)
    def p(mask):
        if not mask:return [F(1)]
        v=(mask&-mask).bit_length()-1
        incident=[i for i,(u,w) in enumerate(edges)
                  if (u==v or w==v) and mask>>u&1 and mask>>w&1]
        rest=mask^(1<<v)
        ans=mul(mul([1,a[v]],prod([[1,b[i]] for i in incident])),p(rest))
        for i in incident:
            u,w=edges[i];other=w if u==v else u
            rem=rest^(1<<other)
            lost=[j for j,(s,t) in enumerate(edges)
                  if j!=i and mask>>s&1 and mask>>t&1 and
                  (s in (v,other) or t in (v,other))]
            term=mul([0,1],mul(prod([[1,b[j]] for j in lost]),p(rem)))
            ans=add(ans,term)
        return ans
    return p((1<<n)-1)

def main():
    rng=random.Random(121215)
    n_fibres=0
    for count in range(1,6):
        for q in range(30):
            sizes=[rng.randrange(2,5) for _ in range(count)]
            edges=[];n=1
            for s in sizes:
                v=rng.randrange(n)
                edges.append({v,*range(n,n+s-1)})
                n+=s-1
            n_fibres+=fibres(edges,n)
    print("two-boundary Cartesian-product fibres:",n_fibres)
    for n in range(1,9):
        for _ in range(80):
            es=[]
            for e in combinations(range(n),2):
                if rng.random()<0.26: es.append(e)
            if len(es)>14: continue
            d=max((sum(v in e for e in es) for v in range(n)),default=0)
            threshold=F(4*(d-1),3) if d>=2 else F(1,3)
            a=[F(rng.randrange(0,20),rng.randrange(1,8)) for _ in range(n)]
            b=[threshold+F(rng.randrange(0,13),rng.randrange(1,8)) for e in es]
            p=matching_direct(n,es,a,b)
            assert p==matching_dp(n,es,a,b),(n,es,a,b,p)
            logconcave(p)
    print("heterogeneous matching polynomial identities and LC: PASS")
if __name__=="__main__":main()
