#!/usr/bin/env python3
"""Exact finite upper bounds for the marked five- and six-residual cores.

No numerical solver, external data, or outside-word cutoff. Core subsets with
fewer than four points may have arbitrary further support points. The relaxation
forgets marks between missing letters and imposes only necessary conditions.
"""
from collections import Counter
from itertools import combinations, product


def subsets(a, lo=0, hi=None):
    a=tuple(a)
    if hi is None: hi=len(a)
    return [frozenset(s) for k in range(lo,hi+1) for s in combinations(a,k)]


def core_maxima(T):
    T=tuple(map(frozenset,T))
    core=sorted(set.union(*(set(t) for t in T)))
    caps={s:4-sum(s<=t for t in T) for s in subsets(core,2,2)}
    patterns=[s for s in subsets(core,1,4) if all(1<=len(s&t)<=2 for t in T)]
    maxima=Counter()
    for homes in product(*(sorted(t) for t in T)):
        feasible=[]
        for s in patterns:
            hchoices=tuple(s)+((-1,) if len(s)<4 else ())
            if any(all(len(s&t)==2 or h in s&t or g in s&t
                       for t,g in zip(T,homes)) for h in hchoices):
                # Identical core projections of size >=3 cannot coexist.
                # Otherwise bound multiplicity by every shared core-pair cap.
                assert len(s)>=2
                mult=1 if len(s)>=3 else caps[s]
                feasible.extend([s]*mult)
        n=len(feasible)
        pairs=[subsets(s,2,2) for s in feasible]
        adjacency=[0]*n
        for i,j in combinations(range(n),2):
            s,t=feasible[i],feasible[j]
            z=len(s&t)
            if z<=2 and (z or max(len(s),len(t))<4):
                adjacency[i]|=1<<j
        counts=Counter()
        best=0
        def visit(candidates,k):
            nonlocal best
            best=max(best,k)
            while candidates and k+candidates.bit_count()>best:
                bit=candidates&-candidates; candidates^=bit
                i=bit.bit_length()-1
                if any(counts[a]>=caps[a] for a in pairs[i]): continue
                counts.update(pairs[i]);visit(candidates&adjacency[i],k+1)
                counts.subtract(pairs[i])
        visit((1<<n)-1,0)
        maxima[best]+=1
    return len(patterns),dict(sorted(maxima.items()))


def main():
    five=[(0,1,2),(0,3,4),(0,5,6),(1,3,5),(1,4,6)]
    six=[(0,3,4),(0,5,6),(1,3,5),(1,4,6),(2,3,6),(2,4,5)]
    seven=six+[(0,1,2)]
    for S in subsets(range(7)):
        # A Fano blocking set contains a line.
        if all(S&set(t) for t in seven): assert any(set(t)<=S for t in seven)
    print('PASS 128 Fano blocking-set subsets')
    for T,want in [(five,(21,{2:4,3:17,4:142,5:80})),
                   (six,(10,{1:146,2:575,3:8}))]:
        result=core_maxima(T)
        assert result==want,(len(T),result,want)
        print(f't={len(T)} patterns={result[0]} home-assignment maxima={result[1]}')
    print('PASS all 972 marked core home assignments; q<=5 for t=5, q<=3 for t=6')



# Additional home-family finite upper bounds. These functions are also called
# by the module entry point below; all candidate points are symbolic indices.
from collections import defaultdict


def home4_maxima():
    """Four home letters; <=5 pairs sharing an outside word.
    Pad each external support privately to size three. The non-private points
    give an edge-disjoint packing of 2- and 3-cliques on the four home letters.
    """
    v=tuple(range(4)); cliques=subsets(v,2,3)
    results=defaultdict(Counter)
    for mask in range(1<<len(cliques)):
        C=[s for i,s in enumerate(cliques) if mask>>i&1]
        edges=[e for s in C for e in subsets(s,2,2)]
        if len(set(edges))!=len(edges) or len(edges)>5: continue
        d=len(edges)
        used=[sum(i in s for s in C) for i in v]
        if max(used)>3: continue
        for i,k in enumerate(used): C += [frozenset([i])]*(3-k)
        H=[frozenset(j for j,s in enumerate(C) if i in s) for i in v]
        n=len(C); opts=[]
        for S in subsets(range(n),3,4):
            I=[S&t for t in H]
            if any(len(s) not in (1,2) for s in I): continue
            homes=frozenset(h for h in S if all(len(s)==2 or h in s for s in I))
            if homes: opts.append((S,homes))
        N=len(opts); E=[0]*N
        for i,j in combinations(range(N),2):
            S,hs=opts[i]; T,ht=opts[j]; I=S&T
            if len(I) not in (1,2): continue
            if len(I)==1 and not (I&(hs|ht)) and max(len(S),len(T))==4: continue
            E[i]|=1<<j
        caps={s:4-sum(s<=t for t in H) for s in subsets(range(n),2,2)}
        pp=[subsets(s,2,2) for s,h in opts]
        counts=Counter(); best=0
        def visit(P,k):
            nonlocal best
            best=max(best,k)
            while P and k+P.bit_count()>best:
                b=P&-P; P^=b; i=b.bit_length()-1
                if any(counts[a]>=caps[a] for a in pp[i]): continue
                counts.update(pp[i]); visit(P&E[i],k+1); counts.subtract(pp[i])
        visit((1<<N)-1,0)
        results[d][best]+=1
    return {d:dict(sorted(r.items())) for d,r in sorted(results.items())}


def home2_disjoint_maximum():
    """Two home letters with disjoint external supports. A missing letter has
    >=3 core points and its home inside the core, so at most one external slot.
    A singleton without a home forces equality of external slots; transitive
    equality cannot coexist with a two-point core intersection.
    """
    H=[frozenset(range(3)),frozenset(range(3,6))]
    V=[]
    for S in subsets(range(6),3,4):
        I=[S&t for t in H]
        if any(len(x) not in (1,2) for x in I): continue
        V.extend((S,h) for h in sorted(S) if all(len(x)==2 or h in x for x in I))
    N=len(V); E=[0]*N
    caps={s:4-sum(s<=t for t in H) for s in subsets(range(6),2,2)}
    P=[subsets(s,2,2) for s,h in V]
    for i,j in combinations(range(N),2):
        s,h=V[i]; t,g=V[j]; a=s&t; z=len(a)
        if z not in (1,2): continue
        if z==1 and h not in a and g not in a and max(len(s),len(t))==4: continue
        E[i]|=1<<j
    counts=Counter(); hc=Counter(); best=0; calls=0
    def possible(cl):
        parent={i:i for i in cl if len(V[i][0])==3}
        def root(i):
            while parent[i]!=i: i=parent[i]
            return i
        for i,j in combinations(cl,2):
            s,h=V[i]; t,g=V[j]; a=s&t
            if len(a)==1 and h not in a and g not in a:
                assert i in parent and j in parent
                parent[root(i)]=root(j)
        return all(root(i)!=root(j) or len(V[i][0]&V[j][0])<2
                   for i,j in combinations(parent,2))
    def visit(cand,cl):
        nonlocal best,calls
        calls+=1; best=max(best,len(cl))
        while cand and len(cl)+cand.bit_count()>best:
            b=cand&-cand;cand^=b;i=b.bit_length()-1
            h=V[i][1]
            if hc[h]>=4 or any(counts[a]>=caps[a] for a in P[i]): continue
            if not possible(cl+[i]): continue
            counts.update(P[i]); hc[h]+=1; visit(cand&E[i],cl+[i]); hc[h]-=1; counts.subtract(P[i])
    visit((1<<N)-1,[])
    return N,best,calls


def all_checks():
    main()
    r=home4_maxima()
    want={0:{0:1},1:{0:6},2:{0:12,4:3},3:{0:4,1:4,3:16},
          4:{3:12,4:15},5:{4:6,5:12}}
    assert r==want,r
    print('PASS 91 labeled four-home incidence packings, maxima by double-pair count:',r)
    n,best,calls=home2_disjoint_maximum()
    assert (n,best)==(54,7),(n,best)
    print(f'PASS two disjoint home supports: {n} marked projections, {calls} search nodes, q<={best}')


if __name__=='__main__': all_checks()
