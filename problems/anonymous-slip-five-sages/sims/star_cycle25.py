#!/usr/bin/env python3
"""Exact cycle-word and overlapping histogram support channels.

All added restrictions are logical consequences of the full coloring model
and slice unary domains; they do not require the table to be exact.
"""
from functools import lru_cache
from itertools import product,combinations
from geometry107 import P,V,SV,VS,TV,FF
from translate25 import H,count
import numpy as np

def domains(vs,R):
    D=[7]*100
    for i,v in enumerate(vs):D[int(v)]=sum(1<<int(c) for c in set(R[:,i]))
    return tuple(D)

@lru_cache(maxsize=16384)
def patterns(ds):
    d={}
    for w in product(*[tuple(c for c in range(3) if z>>c&1) for z in ds]):
        d.setdefault(count(list(w)),[]).append(w)
    return d

@lru_cache(maxsize=32768)
def project(ds,inds):
    return {h:sum(1<<x for x in {sum(w[i]*3**j for j,i in enumerate(inds)) for w in W})
            for h,W in patterns(ds).items()}

def local_types(q,D):
    ds=[tuple(D[v] for v in w) for w in SV]
    allowed=[]
    for s,x in enumerate(ds):
        support=patterns(x)
        keep={h:z for h,z in q.Z[s].items() if h in support}
        for h,z in q.Z[s].items():
            if h not in support:q.add(-z)
        q.add(*keep.values())
        allowed.append(keep)
    return ds,allowed

def overlap_cuts(q,ds,A):
    """Two type selections must admit the same word on common views.
    Also project the intersection to each shared color when it is narrower
    than the support of either single type alone."""
    for s,t in FF:
        common=sorted(set(SV[s])&set(SV[t]))
        assert len(common) in (1,2)
        L=project(ds[s],tuple(SV[s].index(v) for v in common))
        R=project(ds[t],tuple(SV[t].index(v) for v in common))
        if len(common)==2:
            masks=[[sum(1<<w for w in range(9) if w//(3**i)%3==c) for c in range(3)] for i in range(2)]
        for h,x in A[s].items():
            l=L[h]
            for k,y in A[t].items():
                if h==k:continue # full conflict inequality already present
                r=R[k];z=l&r
                if not z:q.add(-x,-y)
                elif len(common)==2:
                    # Exclude an extra shared color only if both individual
                    # type channels allow it but joint word support forbids it.
                    for i,v in enumerate(common):
                        for c,bit in enumerate(masks[i]):
                            if (l&bit) and (r&bit) and not(z&bit):q.add(-x,-y,-q.x(v,c))

def cycle_groups():
    I={p:i for i,p in enumerate(P)}
    for p in P:
        if p[0]!=0:continue
        ss=[I[p[i:]+p[:i]] for i in range(5)]
        vv=sorted({v for s in ss for v in SV[s][1:4]})
        assert len(vv)==5
        yield ss,vv

def exact_cycle_words(q,D):
    """Each cyclic word selects the five view colors and five interior
    triple sums. Forward and reverse support preserve every actual word."""
    for ss,vs in cycle_groups():
        inds=[[vs.index(v) for v in SV[s][1:4]] for s in ss]
        words=list(product(*[tuple(c for c in range(3) if D[v]>>c&1) for v in vs]))
        rows=[]
        for w in words:
            hs=[count([w[i] for i in ix]) for ix in inds]
            if any(h not in q.Q[s] for s,h in zip(ss,hs)):continue
            rows.append(tuple(dict.fromkeys([q.x(v,c) for v,c in zip(vs,w)]+[q.Q[s][h] for s,h in zip(ss,hs)])))
        if not rows:q.add();continue
        sels=[q.var() for r in rows];q.add(*sels)
        sup={}
        for z,r in zip(sels,rows):
            for x in r:q.add(-z,x);sup.setdefault(x,[]).append(z)
        fields=[[q.x(v,c) for c in range(3)] for v in vs]+[list(q.Q[s].values()) for s in ss]
        for field in fields:
            for x in field:q.add(-x,*sup.get(x,[]))

def star_geometry(v):
    ss=VS[v]
    adj={s:[] for s in ss}
    for s,t in combinations(ss,2):
        other=(set(SV[s])&set(SV[t]))-{v}
        if other:
            assert len(other)==1
            u=next(iter(other));adj[s].append((t,u));adj[t].append((s,u))
    assert all(len(adj[s])==2 for s in ss)
    order=[min(ss)];edges=[]
    t,u=min(adj[order[0]])
    while t!=order[0]:
        assert t not in order
        edges.append(u);order.append(t)
        t,u=next((x,e) for x,e in adj[t] if x!=order[-2])
    edges.append(u)
    assert len(order)==len(edges)==6 and len(set(edges))==6
    return order,edges

STARS={v:star_geometry(v) for v in TV}

@lru_cache(maxsize=None)
def mat(h,c,dl,dr):
    return tuple(sum((1<<b) for b in range(3) if (dl>>a&1) and (dr>>b&1)
        and h[a]-(a==c)>=1 and h[b]-(b==c)>=1+(a==b)) for a in range(3))

def mul(A,B):
    return tuple((B[0] if a&1 else 0)|(B[1] if a&2 else 0)|(B[2] if a&4 else 0) for a in A)

@lru_cache(maxsize=32768)
def path_nogoods(spec,c,maxlen):
    # spec[i] = (left domain, right domain, supported histogram types)
    M=[{h:mat(h,c,l,r) for h in hs if h[c]>0} for l,r,hs in spec]
    cur={(): (1,2,4)}
    out=[]
    for k in range(1,maxlen+1):
        nxt={}
        for word,B in cur.items():
            for h,A in M[k-1].items():
                if h in word:continue
                C=mul(B,A);w=word+(h,)
                if any(C):nxt[w]=C
                else:
                    # Minimal by contiguous subinterval. Shorter forbidden
                    # words are emitted at their own starts.
                    suffix=(1,2,4)
                    for i,t in enumerate(w[1:],1):suffix=mul(suffix,M[i][t])
                    if any(suffix):out.append(w)
        cur=nxt
    return tuple(out)

def star_paths(q,D,A):
    for v,(ss,ee) in STARS.items():
        for c in range(3):
            if not(D[v]>>c&1):continue
            for i in range(6):
                # Longer intervals for fixed center/edge domains, shorter
                # all-domain cuts elsewhere.
                lim=4 if D[v].bit_count()==1 or any(D[ee[(i+j)%6]]!=7 for j in range(3)) else 3
                ix=[(i+j)%6 for j in range(lim)]
                spec=tuple((D[ee[(j-1)%6]],D[ee[j]],tuple(A[ss[j]])) for j in ix)
                for w in path_nogoods(spec,c,lim):
                    q.add(-q.x(v,c),*(-A[ss[j]][h] for j,h in zip(ix,w)))

def strengthen(q,vs,R):
    D=domains(vs,R)
    ds,A=local_types(q,D)
    exact_cycle_words(q,D)
    overlap_cuts(q,ds,A)
    star_paths(q,D,A)
