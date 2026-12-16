#!/usr/bin/env python3
"""Literal tests of the two-potential saturated regular-five entropy bound.

The diagnostic reconstructs the mixed quotient/residue code and checks the
resource marking, injection, rank-loss and path-budget inequalities. It is
not a finite-computation premise of the asymptotic proof.
"""
from collections import Counter
from dataclasses import dataclass,field
from itertools import combinations,product
from math import log,log2
from random import Random
from regular_profiles_agent107 import profile_dp,literal_stats,layouts
from regular_threshold_agent107 import random_word


def positions(w):
    p={}
    for i,a in enumerate(w):p.setdefault(a,[]).append(i)
    return p


def active(w):
    p=positions(w)
    return [frozenset(a for a,ix in p.items() if ix[0]<g<=ix[-1])
            for g in range(len(w)+1)]


def equal_gaps(w):
    return [g for g in range(1,len(w)) if w[g-1]==w[g]]


def components(w):
    A=active(w);cuts=[i for i,a in enumerate(A) if not a]
    return [w[i:j] for i,j in zip(cuts,cuts[1:])]


def pairs(gaps,A,right):
    p=[(i,j) for i,j in combinations(gaps,2) if not A[i]&A[j]]
    return sorted(p,key=(lambda x:(-x[0],x[1])) if right else (lambda x:(x[1],x[0])))


@dataclass
class Node:
    w:tuple
    child:list=field(default_factory=list)
    # region record for each of the five maximum copies: E gap or child
    reg:list=field(default_factory=list)
    selected:list=field(default_factory=list)
    gaps:list=field(default_factory=list)
    images:list=field(default_factory=list)
    d:int=-1
    right:bool=False
    marked:bool=True
    n:int=0
    p:int=0
    Q:int=0
    A:list=field(default_factory=list)
    slots:list=field(default_factory=list)
    P:int=0
    PQ:int=0
    code:list=field(default_factory=list)


def tree(w,orig,high):
    v=Node(w);x=max(w);v.n=len(w)//5;v.A=active(w);v.slots=equal_gaps(w);v.Q=len(v.slots)
    rem=tuple(a for a in w if a!=x);blocks=components(rem)
    v.child=[tree(z,orig,high) for z in blocks]
    bounds=[0]
    for c in v.child:bounds.append(bounds[-1]+len(c.w))
    v.selected=[[] for c in v.child];v.gaps=[]
    # Actual positions of lower tokens in full parent, and insertion gaps.
    loc=[];g=0
    for i,a in enumerate(w):
        if a==x:
            if g in bounds:v.reg.append(('E',bounds.index(g)))
            else:
                c=next(j for j in range(len(blocks)) if bounds[j]<g<bounds[j+1])
                v.reg.append(('I',c));v.selected[c].append(g-bounds[c])
            v.gaps.append(g)
        else:loc.append(i);g+=1
    assert len(v.reg)==5
    assert all(len(s)<=2 for s in v.selected)
    ds=[i for i,s in enumerate(v.selected) if len(s)==2]
    assert len(ds)<=1
    if ds:
        v.d=ds[0];v.right=v.reg[0]==('I',v.d)
        assert v.right != (v.reg[-1]==('I',v.d))
    d,a,neighbor=orig[x]
    v.marked=not (len(v.child)==1 and v.d==0 and d==a==1 and not (neighbor&high))
    if not v.marked:
        assert all(g in v.child[0].slots for g in v.selected[0])
        assert v.Q<=v.child[0].Q
    else:assert v.Q<=sum(c.Q for c in v.child)+4
    v.p=int(v.marked)+sum(c.p for c in v.child)
    assert v.p>=1 and v.Q<=4*v.p
    v.P=sum(not v.A[i]&v.A[j] for i,j in combinations(range(1,len(w)),2))
    v.PQ=sum(not v.A[i]&v.A[j] for i,j in combinations(v.slots,2))
    for j,c in enumerate(v.child):
        v.images.append({g:loc[bounds[j]+g-1]+1 for g in range(1,len(c.w))})
    return v


def loss(v,j,useQ):
    c=v.child[j];gs=c.slots if useQ else list(range(1,len(c.w)))
    M=v.images[j].copy()
    if useQ:
        for g in v.selected[j]:M.pop(g,None)
        assert all(M[g] in v.slots for g in gs if g in M)
    R=0
    for i,k in combinations(gs,2):
        if c.A[i]&c.A[k]:continue
        if i not in M or k not in M or v.A[M[i]]&v.A[M[k]]:R+=1
    return R


def flatten(v):
    yield v
    for c in v.child:yield from flatten(c)


def encode(v):
    for c in v.child:encode(c)
    for j,c in enumerate(v.child):
        if not v.selected[j]:v.code.append(('N',));continue
        if len(v.selected[j])==1:v.code.append(('S',v.selected[j][0]));continue
        useQ=not v.marked
        ps=pairs(c.slots if useQ else range(1,len(c.w)),c.A,v.right)
        r=1+ps.index(tuple(v.selected[j]));R=loss(v,j,useQ)
        assert r<=R+(c.Q if useQ else len(c.w))
        if useQ:D=v.p
        else:D=len(v.w) if j==max(range(len(v.child)),key=lambda i:v.child[i].n) else len(c.w)
        q,z=divmod(r-1,D);v.code.append(('D',q+1,z+1))


def decode(v):
    X=[decode(c) for c in v.child];w=tuple(a for x in X for a in x)
    bounds=[0]
    for x in X:bounds.append(bounds[-1]+len(x))
    G=[]
    for t,j in v.reg:
        if t=='E':G.append(bounds[j])
    for j,code in enumerate(v.code):
        t=code[0]
        if t=='N':continue
        if t=='S':G.append(bounds[j]+code[1]);continue
        q,z=code[1:];useQ=not v.marked
        D=v.p if useQ else (len(v.w) if j==max(range(len(v.child)),key=lambda i:v.child[i].n) else len(X[j]))
        rank=(q-1)*D+z;A=active(X[j]);gs=equal_gaps(X[j]) if useQ else range(1,len(X[j]))
        pair=pairs(gs,A,v.right)[rank-1];G.extend(bounds[j]+i for i in pair)
    cnt=Counter(G);x=max(v.w)
    return tuple(a for g in range(len(w)+1) for a in (x,)*cnt[g]+((w[g],) if g<len(w) else ()))


def check(w):
    k=len(w)//5;pos=positions(w);A=active(w)
    assert literal_stats(w) is not None and len(literal_stats(w)[1])==1
    orig={}
    for a,P in pos.items():
        constrained=[i for i in P if any(b<a and pos[b][0]<i<pos[b][-1] for b in pos)]
        d=sum(i not in (P[0],P[-1]) for i in constrained);e=len(constrained)-d
        ns=set()
        for i in constrained:
            assert w[i-1]==w[i+1]<a;ns.add(w[i-1])
        orig[a]=(d,e,ns)
    assert sum(d for d,e,ns in orig.values())==k-1
    assert sum(e for d,e,ns in orig.values())<=k+3
    high={a for a,(d,e,ns) in orig.items() if d>=2};h=len(high)
    low=tuple(a for a in w if a not in high);N=k-h
    roots=[tree(v,orig,high) for v in components(low)]
    nodes=[v for r in roots for v in flatten(r)]
    p=sum(v.marked for v in nodes);q=sum(v.d<0 for v in nodes)
    assert h+1<=q and q<=p<=min(N,11*q)
    assert sum(v.p for v in roots)==p and len(nodes)==N
    assert sum(log(v.n/v.p) for v in nodes if not v.marked)+N+1e-8>=N*log(N/p)
    rq=gq=0;Rs=0.;Rall=0.
    for v in nodes:
        if not v.child:continue
        j=max(range(len(v.child)),key=lambda i:v.child[i].p);c=v.child[j]
        R=loss(v,j,True);extra=v.Q-(c.Q-sum(g in c.slots for g in v.selected[j]))
        assert 0<=extra<=4*(v.p-c.p+1)
        assert v.PQ<=c.PQ-R+extra*v.Q;Rs+=R/v.p
        j=max(range(len(v.child)),key=lambda i:v.child[i].n);c=v.child[j]
        R=loss(v,j,False)
        assert v.P<=c.P-R+(len(v.w)-len(c.w))*len(v.w);Rall+=R/len(v.w)
    for r in roots:encode(r);assert decode(r)==r.w
    for v in nodes:
        if v.d<0:continue
        z=v.code[v.d][1]
        if v.marked:gq+=z
        else:rq+=z
    assert Rs<=32*(N+p*(1+log2(p)))+1e-8
    assert Rall<=10*N*(1+log2(N))+1e-8
    assert rq<=40*(N+p*(1+log2(p)))
    assert gq<=20*N*(1+log2(N))
    return N,p,q,rq,gq,h


def literal_words(k):
    """Independent event-triple enumeration, positive full-word inflations."""
    if k==1:yield (1,)*5;return
    L=3*(k-1)+2
    def walk(a,free,triples):
        if a==k:
            F=[0]*k;M=[0]*k;R=[0]*k
            for b,(f,m,r) in enumerate(triples):F[b],M[b],R[b]=f,m,r
            F[k-1],R[k-1]=0,L-1
            par=[min(b for b in range(k) if F[b]<F[a] and R[a]<R[b]) for a in range(k-1)]
            ew=[None]*L
            for a in range(k):ew[F[a]]=ew[R[a]]=a
            for a in range(k-1):ew[M[a]]=par[a]
            pos=[[] for _ in range(k)]
            for i,b in enumerate(ew):pos[b].append(i)
            if any(sum(F[a]<p<R[a] for p in pos[b])>1 for a in range(k) for b in range(a+1,k)):return
            for a in range(k-1):
                p=par[a];wit=[b for b in range(p) if F[b]<M[a]<R[b]]
                if not wit or max(wit,key=lambda b:R[b])!=a:return
            w=[ew[0]]
            for i in range(L-1):
                b=min(a for a in range(k) if F[a]<=i<R[a])
                if ew[i]!=b and ew[i+1]!=b:w.append(b)
                w.append(ew[i+1])
            ff=[w.index(a) for a in range(k)];rr=[len(w)-1-w[::-1].index(a) for a in range(k)]
            free=[[] for _ in range(k)];con=[0]*k
            for i,a in enumerate(w):
                if any(ff[b]<i<rr[b] for b in range(a)):con[a]+=1
                else:free[a].append(i)
            from regular_profiles_agent107 import compositions
            lengths=[compositions(5-con[a],len(free[a])) for a in range(k)]
            for cc in product(*lengths):
                z=[1]*len(w)
                for a,c in enumerate(cc):
                    for i,t in zip(free[a],c):z[i]=t
                yield tuple(a+1 for a,t in zip(w,z) for _ in range(t))
            return
        for t in combinations(free,3):
            yield from walk(a+1,tuple(i for i in free if i not in t),triples+(t,))
    yield from walk(1,tuple(range(1,L-1)),())


def main():
    count=0;highcases=0;rescases=0;gencases=0;both=0
    for k in range(1,5):
        cc=0
        for w in literal_words(k):
            N,p,q,rq,gq,h=check(w);cc+=1;highcases+=bool(h);rescases+=bool(rq);gencases+=bool(gq);both+=bool(rq and gq)
        count+=cc
        print('exhaustive',k,cc,flush=True)
    assert count==1+12+284+10068
    rng=Random(107)
    for _ in range(120):
        w=random_word(rng.randrange(5,61),5,rng)
        N,p,q,rq,gq,h=check(w);highcases+=bool(h);rescases+=bool(rq);gencases+=bool(gq);both+=bool(rq and gq)
    print('PASS',count,'literal saturated words and 120 recursive words; high/resource/generic/both',highcases,rescases,gencases,both)

if __name__=='__main__':main()
