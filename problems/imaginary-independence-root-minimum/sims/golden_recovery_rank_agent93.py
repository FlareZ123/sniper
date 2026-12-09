#!/usr/bin/env python3
"""Matching-slot-resolved clique populations and exterior recovery incidence.

All added rows are necessary for every maximum r-clique to have a disjoint
q-clique. There is no canonical-decomposition restriction. The module uses
the inherited exact orbit-summed profile variables and adds only integer rows.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations
from math import comb
import os

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

@lru_cache(None)
def slot_count(b,v,p,k,j):
    """Choose k left and j right vertices with no common matched pair."""
    return sum(C(p,l)*C(b-p,k-l)*C(v-l,j) for l in range(p+1))

@lru_cache(None)
def occupancy_bounds(r,q,u,v,p,i,j,hset):
    """Bounds for a clique's core count with h unmatched K vertices.

    The exact one-shore count is both lower and upper. For mixed cliques
    matching-only counts give an upper bound; nonmatching nonedges are ignored.
    All h in hset use the same actual number b of matched K neighbors.
    """
    vals=[]
    w=r-q
    for b in range(max(p,u-w),min(u,q,q-v+p)+1):
        x=u-b
        vals.append(sum(C(x,h)*slot_count(b,v,p,i-h,j) for h in hset))
    assert vals
    return (min(vals) if i==0 or j==0 else 0,max(vals))

@lru_cache(None)
def disjoint_cap(r,q,a,b,i,h,s,k):
    """Number of possible r-b core sets disjoint from one q-a core clique.

    The exterior clique has i K vertices, of which h are unmatched.
    The maximum clique has s Q and k unmatched K vertices.
    The only adjacency constraint imposed here is the fixed missing matching.
    """
    w=r-q;j=q-a-i
    if min(a,b,i,j,h,s,k)<0 or h>min(i,w) or i-h+j>q:return 0
    if k>w-h:return 0
    left=r-b-s-k
    if left<0:return 0
    # j slots allow only K, i-h slots only Q, a+h slots either.
    z=a+h
    total=0
    for x in range(z+1):
        for y in range(z-x+1):
            total+=C(z,x)*C(z-x,y)*C(j,left-x)*C(i-h,s-y)
    return C(w-h,k)*total

def hs(r,q,size,a,i,j):
    return tuple(range(max(0,size-a-q),min(i,r-q)+1))

def get_profile(S,lin,r,q,A,i,j):
    """Existing orbit-summed complete core rectangle F_A(j,i)."""
    a=A.bit_count()
    if not A and j==0:return {-1:C(r,i)}
    name='U' if not A else 'M'+str(A)
    return lin(*[(C(k,i),{S.index[name,j,k]:1})
                  for k in range(i,r-a-j+1) if C(k,i)])

def pop_rows(S,lin,r,q,orb,omega):
    """Disaggregate all r- and q-clique counts by actual unmatched K usage."""
    from check_golden_switch_cover_agent51 import states
    w=r-q;sizes=Counter(orb.values())
    clq=tuple(A for A in sorted(sizes) if A.bit_count()==omega[A])
    pop={}
    for A in clq:
        a=A.bit_count();L=sizes[A]
        for size in (q,r):
            for j in range(q-a+1):
                i=size-a-j
                if i<0 or i>r-a:continue
                H=hs(r,q,size,a,i,j)
                if not H:continue
                F=get_profile(S,lin,r,q,A,i,j)
                if len(H)==1:
                    pop[size,A,i,H[0]]=F
                else:
                    for h in H:
                        X=S.var(('recovery-slot-pop',size,A,i,h))
                        pop[size,A,i,h]=X
                        S.add(X,L*C(w,h)*slot_count(q,q,q,i-h,j))
                    S.eq(lin(*[(1,pop[size,A,i,h]) for h in H],(-1,F)))
                if not A:continue
                # Both the singleton strata and prefix/suffix unions use
                # one common b for each underlying marked subset.
                subsets={(h,) for h in H}
                if len(H)>1:
                    subsets.update(H[:z] for z in range(2,len(H)+1))
                    subsets.update(H[z:] for z in range(len(H)-1))
                data=[(u,v,p,S.var(('fixed-overlap',A,u,v,p)))
                      for u in range(r-a+1) for v in range(q-a+1)
                      for p in states(r,q,u,v)]
                for H0 in sorted(subsets):
                    V=lin(*[(1,pop[size,A,i,h]) for h in H0])
                    bound=[(*occupancy_bounds(r,q,u,v,p,i,j,H0),X)
                           for u,v,p,X in data]
                    S.add(lin((1,V),*[(-hi,X) for lo,hi,X in bound if hi]))
                    if i==0 or j==0:
                        S.add(lin((-1,V),*[(lo,X) for lo,hi,X in bound if lo]))
    return pop,clq

def add_rank_rows(S,lin,r,q,e,orb,omega,shape_lam):
    """Exact disjoint-clique incidence and positive-switch rank cuts."""
    from golden_mark_recovery_model_agent93 import read_table
    before=len(S.rows);nv=len(S.indices)
    pop,clq=pop_rows(S,lin,r,q,orb,omega)
    mark_groups=defaultdict(list)
    for B,O in orb.items():
        if B.bit_count()==omega[B]:mark_groups[O].append(B)
    # For each fixed exterior mark set A, orbit-invariant number of
    # possible disjoint maximum mark sets B in the specified orbit.
    dis={(A,B):sum(not A&C for C in mark_groups[B]) for A in clq for B in clq}
    Q=[(A,i,h,X) for (size,A,i,h),X in pop.items() if size==q]
    R=[(B,r-B.bit_count()-i,k,X)
       for (size,B,i,k),X in pop.items() if size==r]
    # Store every demand family as a set of (mark orbit, Q rank, unmatched).
    # All actual r-cliques in such a family need at least one exterior clique.
    fam=set()
    byB=defaultdict(list);byrank=defaultdict(list);bySize=defaultdict(list)
    Rmap={}
    for B,s,k,X in R:
        key=B,s,k;Rmap[key]=X;byB[B].append(key);byrank[B,s].append(key)
        bySize[B.bit_count()].append(key);fam.add((key,))
    for B,items in byB.items():
        fam.add(tuple(sorted(items)))
        for k in range(r-q+1):
            f=tuple(sorted(x for x in items if x[2]==k))
            if f:fam.add(f)
    for items in byrank.values():fam.add(tuple(sorted(items)))
    for items in bySize.values():fam.add(tuple(sorted(items)))
    fam.add(tuple(sorted(Rmap)))
    marked=tuple(sorted(x for x in Rmap if x[0]))
    if marked:fam.add(marked)
    seen=set()
    def row(expr):
        key=tuple(sorted(expr.items()))
        if key not in seen:seen.add(key);S.add(expr)
    for F in sorted(fam):
        terms=[]
        for A,i,h,X in Q:
            a=A.bit_count()
            cap=sum(dis[A,B]*disjoint_cap(r,q,a,B.bit_count(),i,h,s,k)
                    for B,s,k in F)
            if cap:terms.append((-cap,X))
        row(lin(*[(1,Rmap[x]) for x in F],*terms))
    # Stronger: for a positive-demand full switch, an unmarked exterior
    # clique is impossible. The refined MarkCaps table supplies D[d],
    # lower counts for switches requiring at least d marks. The rank
    # signature supplies exact per-rank total counts g_s.
    tab=read_table(os.environ['AGENT93_MARK_RECOVERY_TABLE'],e)
    Q0=[(A.bit_count(),i,X) for A,i,h,X in Q if A and h==0]
    grouped=defaultdict(list)
    for g,a,b,sel in shape_lam:
        D,_=tab[g,a,b]
        # no-cut full switches are unions of balanced missing components.
        # With one component having b>=q-1, all other Q vertices number <=1.
        assert b>=q-1 and a>=b
        zmax=Counter([0])
        if q-b==1:zmax[1]+=1
        if a==b:
            zmax[b]+=1
            if q-b==1:zmax[q]+=1
        for d in range(1,4):
            ranks=tuple(range(d,q-d+1))
            for lo in range(len(ranks)):
                for hi in range(lo+1,len(ranks)+1):
                    I=ranks[lo:hi]
                    demand=max(0,D[d-1]-sum(g[s] for s in ranks if s not in I))
                    if d==1:
                        demand=max(demand,sum(max(0,g[s]-zmax[s]) for s in I))
                    if not demand:continue
                    cap=tuple(sum(min(g[s],C(A,s-i)) for s in I)
                              if A>=d else 0 for A,i,X in Q0)
                    # Valid for each shape; group identical coefficient vectors.
                    grouped[cap].append((demand,sel))
    # Same selector may contribute several interval bounds with identical
    # coefficient vector. Use the maximum, not the sum, for that selector.
    for cap,entries in grouped.items():
        ds={}
        for d,sel in entries:
            key=tuple(sorted(sel.items()))
            ds[key]=max(ds.get(key,0),d)
        row(lin(*[(d,dict(key)) for key,d in ds.items()],
                *[(-c,X) for c,(_,i,X) in zip(cap,Q0) if c]))
    print('RECOVERY RANK',r,q,e,'families',len(fam),'rank cuts',len(grouped),
          'new vars',len(S.indices)-nv,'new rows',len(S.rows)-before,flush=True)
