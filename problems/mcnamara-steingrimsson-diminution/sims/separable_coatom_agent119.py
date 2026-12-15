#!/usr/bin/env python3
"""Exact test of one explicit coatom ordering, not a search for orders."""
from functools import lru_cache
from itertools import combinations, product
from collections import Counter

@lru_cache(None)
def std(x):
    return tuple(sorted(x).index(v)+1 for v in x)

@lru_cache(None)
def coatoms(t):
    return tuple(dict.fromkeys(std(t[:i]+t[i+1:]) for i in range(len(t))))

@lru_cache(None)
def ds(t):
    if not t:
        return frozenset([()])
    return frozenset([t]).union(*(ds(c) for c in coatoms(t)))

@lru_cache(None)
def sep(n):
    if n==0: return ((),)
    if n==1: return ((1,),)
    out=set()
    for k in range(1,n):
        for a in sep(k):
            for b in sep(n-k):
                out.add(a+tuple(v+k for v in b))
                out.add(tuple(v+n-k for v in a)+b)
    return tuple(sorted(out))

def signcut(t,q,k):
    return max(t[:k])<min(t[k:]) if q==1 else min(t[:k])>max(t[k:])

def decomposable(t,q):
    return any(signcut(t,q,k) for k in range(1,len(t)))

@lru_cache(None)
def bad_lowers(t):
    ret=set()
    n=len(t)
    for k in range(3,n//2+1):
        for i in range(n-2*k+1):
            x=t[i:i+2*k]
            if max(x)-min(x)+1!=2*k: continue
            a,b=x[:k],x[k:]
            if std(a)!=std(b): continue
            q=1 if max(a)<min(b) else -1 if min(a)>max(b) else 0
            if q and not decomposable(a,q):
                ret.add(std(t[:i]+t[i+k:]))
    return ret

@lru_cache(None)
def unsafe(t):
    return frozenset().union(*(ds(s) for u in ds(t) for s in bad_lowers(u)))

@lru_cache(None)
def pos_order(t):
    if len(t)<2: return tuple(range(len(t)))
    for q in (1,-1):
        cuts=[k for k in range(1,len(t)) if signcut(t,q,k)]
        if cuts:
            z=[0]+cuts+[len(t)]
            children=list(zip(z,z[1:]))
            ordered=sorted(children,key=lambda ab:ab[1]-ab[0]<3)
            return tuple(a+i for a,b in ordered for i in pos_order(std(t[a:b])))
    raise ValueError(t)

@lru_cache(None)
def order(t):
    return tuple(dict.fromkeys(std(t[:i]+t[i+1:]) for i in pos_order(t)))

def top_condition(s,t,C):
    prior=set()
    for c in C:
        common=ds(c)&prior
        covered=set().union(*(ds(z) for z in coatoms(c) if z in prior))
        fail=[x for x in common-covered if s in ds(x)]
        if fail: return c,max(fail,key=len)
        prior|=ds(c)
    return None

def layered(w):
    out=[]
    k=0
    for m in w:
        out.extend(range(k+m,k,-1));k+=m
    return tuple(out)

def adjacency(s,c,d):
    return any(s in ds(z) and z in ds(d) for z in coatoms(c))

def occ(p,t):
    return [I for I in combinations(range(len(t)),len(p))
            if std(tuple(t[i] for i in I))==p]

def sccs(p,t,A,B):
    I=[i for i in range(len(p)) if A[i]!=B[i]]
    adj={i:{i} for i in I}
    for i in I:
        for j in I:
            if i==j: continue
            u,v=B[i],A[j]
            if ((u<v)!=(i<j)) or u==v or ((t[u]<t[v])!=(p[i]<p[j])):
                adj[j].add(i)
    for k in I:
        for j in I:
            if k in adj[j]: adj[j]|=adj[k]
    return {frozenset(j for j in adj[i] if i in adj[j]) for i in I}

def classify_scc(p,u,A,B,C):
    I=sorted(C)
    a=[A[i] for i in I];b=[B[i] for i in I]
    vals=[p[i] for i in I]
    av=[u[i] for i in a];bv=[u[i] for i in b]
    sep_pos=(max(a)<min(b) or max(b)<min(a))
    sep_val=(max(av)<min(bv) or max(bv)<min(av))
    sign=0
    if sep_pos and sep_val:
        sign=1 if (max(a)<min(b))==(max(av)<min(bv)) else -1
    return (I[-1]-I[0]+1==len(I) and max(vals)-min(vals)+1==len(I)
            and not set(a)&set(b) and sep_pos and sep_val
            and bool(sign) and not decomposable(std(tuple(vals)),sign))

def gf2_rank(vecs):
    basis={}
    for v in vecs:
        while v:
            k=v.bit_length()-1
            if k in basis: v^=basis[k]
            else: basis[k]=v;break
    return len(basis)

def homology(s,t):
    v=sorted([p for p in ds(t) if p!=s and p!=t and s in ds(p)],key=lambda p:(len(p),p))
    e=[(i,j) for i in range(len(v)) for j in range(i+1,len(v)) if v[i] in ds(v[j])]
    em={a:k for k,a in enumerate(e)}
    f=[(i,j,k) for i,j in e for k in range(j+1,len(v)) if (j,k) in em]
    d1=gf2_rank((1<<i)|(1<<j) for i,j in e)
    d2=gf2_rank((1<<em[i,j])|(1<<em[j,k])|(1<<em[i,k]) for i,j,k in f)
    return len(v),len(e),len(f),d1,d2,len(e)-d1-d2,len(f)-d2

def main():
    s,t=(1,2,3),(3,4,1,6,7,2,5)
    assert homology(s,t)==(25,75,52,24,50,1,2)
    subintervals=nontrivial=0
    for u in ds(t):
        if s not in ds(u): continue
        for p in ds(u):
            if s not in ds(p): continue
            if len(u)-len(p)>=3:
                v,e,f,d1,d2,h1,h2=homology(p,u)
                assert v-d1==1
                subintervals+=1
            for A,B in combinations(occ(p,u),2):
                for C in sccs(p,u,A,B):
                    if len(C)<2: continue
                    assert len(C)==2 and classify_scc(p,u,A,B,C)
                    nontrivial+=1
    assert (subintervals,nontrivial)==(14,12)
    print("Nonseparable boundary: 14 connected subintervals, 12 signed two-SCCs, Betti (1,2)",flush=True)

    # Root incompatibility of the explicit candidate, not failure of all RAOs.
    t=(1,4,2,3);s=(1,);c=(1,3,2)
    C=[x for x in order(t) if s in ds(x)]
    prior=set().union(*(ds(x) for x in C[:C.index(c)]))
    req={z for z in coatoms(c) if z in prior and s in ds(z)}
    assert req=={(1,2)} and order(c)==((2,1),(1,2))
    t=(2,1,3,6,4,5);s=(2,1);c=(2,1,3,5,4)
    assert s not in unsafe(t)
    C=[x for x in order(t) if s in ds(x)]
    prior=set().union(*(ds(x) for x in C[:C.index(c)]))
    req={z for z in coatoms(c) if z in prior and s in ds(z)}
    assert req=={(2,1,3,4)}
    promoted=sorted([x for x in order(c) if s in ds(x)],key=lambda x:x not in req)
    assert top_condition(s,c,promoted)
    print("Verified both rooted-order counterexamples",flush=True)

    for k in range(1,8):
        checks=0
        for w in product((1,2),repeat=k):
            t=layered(w)
            for s in ds(t):
                C=[c for c in coatoms(t) if s in ds(c)]
                for c,d in zip(C,C[1:]):
                    assert adjacency(s,c,d),(w,s,c,d)
                    checks+=1
        print("small-word length",k,"adjacent checks",checks,flush=True)

    counts=[]
    for n in range(4,8):
        cnt=0
        for t in sep(n):
            C=order(t)
            for s in ds(t)-unsafe(t):
                if not s or len(t)-len(s)<3: continue
                assert top_condition(s,t,[c for c in C if s in ds(c)]) is None,(s,t)
                cnt+=1
        counts.append(cnt)
        print("size",n,"safe intervals",cnt,flush=True)
    assert counts==[22,268,2864,28398],counts
    print("PASS universal first-level order and strategy-boundary regressions",flush=True)

if __name__=="__main__":
    main()
