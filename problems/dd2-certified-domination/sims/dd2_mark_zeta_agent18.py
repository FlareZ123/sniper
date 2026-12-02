#!/usr/bin/env python3
"""Exact signed mark-union transform for the certified-domination endpoint.
Standalone standard-library certificate; no numerical arithmetic or external solver.
"""
from collections import Counter
from itertools import combinations
from random import Random
from math import comb


def add(a,b,scale=1):
    for k,v in b.items():
        nv=a.get(k,0)+scale*v
        if nv: a[k]=nv
        elif k in a: del a[k]
    return a


def mul(a,b,q):
    z={}
    for (i,j),x in a.items():
        for (k,l),y in b.items():
            if i+k<=q: z[i+k,j+l]=z.get((i+k,j+l),0)+x*y
    return {k:v for k,v in z.items() if v}


def union_transform(nbr,single,marks,u,q,audit=True):
    """P[D][j,p] counts pivot sets covering D, size j, mark penalty p.
    nbr[b] is a u-bit demand neighborhood; marks are B-vertex bit masks.
    single[b] is the multiplicity of singleton penalties; all other marks nonempty.
    """
    one={(0,0):1}; yminus={(0,1):1,(0,0):-1}; m=len(nbr)
    unions={0:one}
    for f in marks:
        nxt={U:dict(c) for U,c in unions.items()}
        for U,c in unions.items():
            V=U|f
            if V.bit_count()<=q: add(nxt.setdefault(V,{}),mul(c,yminus,q))
        unions=nxt
    if audit:
        assert len(unions)<=sum(comb(len(marks),k) for k in range(min(q,len(marks))+1))
    allD=(1<<u)-1
    table=[{} for _ in range(1<<u)]
    ratio=[{(j,j*t):(-1)**(j-1) for j in range(1,q+1)} for t in single]
    for U,c in unions.items():
        v=U; cover=0; z=c
        while v:
            bit=v&-v; b=bit.bit_length()-1; v^=bit
            cover|=nbr[b]; z=mul(z,ratio[b],q)
        add(table[allD^cover],z)
    # Superset zeta: sum signed union weights avoiding T.
    for i in range(u):
        bit=1<<i
        for T in range(1<<u):
            if not T&bit: add(table[T],table[T|bit])
    # Multiply by unrestricted optional-selection factors for pivots avoiding T.
    for T in range(1<<u):
        z=table[T]
        for b in range(m):
            if not nbr[b]&T: z=mul(z,{(0,0):1,(1,single[b]):1},q)
        if T.bit_count()%2: z={k:-v for k,v in z.items()}
        table[T]=z
    # Subset zeta: inclusion-exclusion over demand vertices not covered.
    for i in range(u):
        bit=1<<i
        for D in range(1<<u):
            if D&bit: add(table[D],table[D^bit])
    if audit: assert all(v>0 for z in table for v in z.values())
    return table


def direct_table(nbr,single,marks,u,q):
    ans=[{} for _ in range(1<<u)]
    for Z in range(1<<len(nbr)):
        j=Z.bit_count()
        if j>q: continue
        cover=0; p=sum(f&Z==f for f in marks)
        for b,n in enumerate(nbr):
            if Z>>b&1: cover|=n; p+=single[b]
        D=cover
        while True:
            ans[D][j,p]=ans[D].get((j,p),0)+1
            if D==0:break
            D=(D-1)&cover
    return ans


def powerset(xs,k=None):
    xs=tuple(xs); k=len(xs) if k is None else min(k,len(xs))
    for i in range(k+1):
        for z in combinations(xs,i): yield set(z)


def residual(g,A):
    V=set(range(len(g))); B=V-A
    L={v for v in V if len(g[v])==1}; S=set().union(*(g[v] for v in L)) if L else set()
    W={v for v in S if len(g[v]&L)==1}; R=V-(L|S)
    U=R-(set().union(*(g[v] for v in S)) if S else set())
    RA,RB=R&A,R&B; UA,UB=U&A,U&B
    ma=[g[w]&R for w in W&A]; mb=[g[w]&R for w in W&B]
    C0=len(S)+len(RA)+len(mb)+sum(not f for f in ma)
    return RA,RB,UA,UB,ma,mb,C0,len(S)


def threshold(g,A,q):
    if q<=0:return True
    RA,RB,UA,UB,ma,mb,C0,_=residual(g,A)
    if q>C0:return False
    bs=sorted(RB); us=sorted(UA); bpos={b:i for i,b in enumerate(bs)}
    upos={v:i for i,v in enumerate(us)}
    bm=lambda s:sum(1<<bpos[b] for b in s)
    um=lambda s:sum(1<<upos[v] for v in s)
    single=[sum(f=={b} for f in ma) for b in bs]
    marks=[bm(f) for f in ma if len(f)>=2]
    table=union_transform([um(g[b]&UA) for b in bs],single,marks,len(us),q)
    inf=len(g)+len(ma)+1
    best=[min((j+p for j,p in z),default=inf) for z in table]
    for I in powerset(RA,2*q+sum(single)):
        F={b for b in UB if g[b]<=I}
        covered=set().union(*(g[b] for b in F)) if F else set()
        D=um((I&UA)-covered); h=sum(bool(f&I) for f in mb)
        if best[D]<inf and len(I)-len(F)+h-best[D]>=q:return True
    return False


def strip(g,A):
    removed={v for v in range(len(g)) if not g[v] or (len(g[v])==1 and len(g[next(iter(g[v]))])==1)}
    keep=sorted(set(range(len(g)))-removed); ids={v:i for i,v in enumerate(keep)}
    return [{ids[x] for x in g[v]} for v in keep],{ids[v] for v in keep if v in A},len(removed)


def endpoint(g,A):
    gg,AA,cost=strip(g,A); C0=residual(gg,AA)[-2]; q=C0+cost-len(A)
    return threshold(gg,AA,q) and not threshold(gg,AA,q+1)


def brute(g):
    for k in range(len(g)+1):
        for X in powerset(range(len(g)),k):
            if len(X)!=k:continue
            if all((bool(g[v]&X) if v not in X else len(g[v]-X)!=1) for v in range(len(g))):return k
    raise AssertionError('all vertices should work')


def residual_opt(g,A):
    RA,RB,UA,UB,ma,mb,_,s=residual(g,A); best=len(g)
    for X in powerset(RA|RB):
        if any(v not in X and not g[v]&X for v in UA|UB):continue
        best=min(best,s+len(X)+sum(f<=X for f in ma+mb))
    return best


def graph(a,b,edges):
    g=[set() for _ in range(a+b)]
    for i,j in edges:g[i].add(a+j);g[a+j].add(i)
    return g,set(range(a))


def verify():
    from time import monotonic
    rng=Random(181813); counts=Counter(); start=monotonic()
    # Exact polynomial equality, not just threshold decisions. Duplicate, nested,
    # common-core, disjoint and arbitrary marks, also q=0 and empty demand set.
    for _ in range(1200):
        m=rng.randrange(9);u=rng.randrange(7);q=rng.randrange(m+1)
        nbr=[rng.randrange(1<<u) for _ in range(m)]
        single=[rng.randrange(4) for _ in range(m)]
        marks=[rng.randrange(1<<m) for _ in range(rng.randrange(12))]
        marks=[f for f in marks if f.bit_count()>=2]
        x=union_transform(nbr,single,marks,u,q);y=direct_table(nbr,single,marks,u,q)
        assert x==y,(nbr,single,marks,u,q,x,y)
        counts['polynomials']+=len(x)
    print('polynomial checks',dict(counts),flush=True)
    # All labelled bipartite graphs up to 3x4; compare original certified definition.
    for a in range(1,4):
        for b in range(a,5):
            for m in range(1<<(a*b)):
                g,A=graph(a,b,((i,j) for i in range(a) for j in range(b) if m>>(i*b+j)&1))
                assert endpoint(g,A)==(brute(g)==a),(a,b,m)
                counts['endpoints']+=1
    # Adversarial residual cores with independently sampled weak supports/attachments.
    for _ in range(250):
        a=rng.randrange(2,7);b=rng.randrange(2,7)
        g,A=graph(a,b,((i,j) for i in range(a) for j in range(b) if i<2 or j<2 or rng.random()<.35))
        B=set(range(a,a+b))
        for side,opp,core in [(A,B,list(B)),(B,A,list(A))]:
            for _ in range(rng.randrange(6)):
                w=len(g);l=w+1;g.extend([{l},{w}]);side.add(w);opp.add(l)
                for v in rng.sample(core,rng.randint(1,len(core))):g[v].add(w);g[w].add(v)
        if len(A)>len(B):A=B
        opt=residual_opt(g,A); C0=residual(g,A)[-2]
        assert endpoint(g,A)==(opt==len(A))
        counts['endpoints']+=1
        for q in set([1,2,3,4,C0-len(A),C0-len(A)+1]):
            assert threshold(g,A,q)==(opt<=C0-q),(g,A,q,C0,opt)
            counts['thresholds']+=1
    print('all checks',dict(counts),'seconds',round(monotonic()-start,2),'PASS',flush=True)

if __name__=='__main__':verify()
