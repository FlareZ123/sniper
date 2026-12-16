#!/usr/bin/env python3
"""Rank-two residual packing, with high-pivot exceptions and weak marks.
The algorithm uses Edmonds matching from NetworkX at terminal blue pools.
The diagnostics use independent direct subset optimization and packing enumeration.
"""
from collections import Counter
from itertools import combinations, product
from fractions import Fraction
from random import Random
import networkx as nx
from dd2_mark_zeta_agent18 import powerset, residual, strip, brute, graph


def pair(a,b):
    return tuple(sorted((a,b)))


def packing_value(D,C,red,blue,stats=None):
    """Maximum monomer + red/blue pair count. Red is a multigraph counter.
    Distinct units have no red cross-edge; blue edges must be red nonedges.
    Monomers lie in C; both endpoints of pairs are in D-C.
    """
    D=set(D); C=set(C)&D
    H={v:set() for v in D}
    for (a,b),m in red.items():
        if m and a in D and b in D:
            H[a].add(b); H[b].add(a)
    eligible={e for e,m in red.items() if m==1 and set(e)<=D-C}
    K={e for e in blue if set(e)<=D-C and not red[e]}
    def terminal(pool):
        G=nx.Graph(); G.add_nodes_from(pool)
        G.add_edges_from(e for e in K if set(e)<=pool)
        return len(nx.max_weight_matching(G,maxcardinality=True))
    def dfs(V,P):
        if stats is not None:stats['branch_nodes']+=1
        if not V:return terminal(P)
        deg={v:len(H[v]&V) for v in V}
        d=max(deg.values())
        if d==0:return len(V&C)+terminal(P|(V-C))
        v=min(x for x in V if deg[x]==d)
        if d<=2:
            # A degree-two interior with two degree-two neighbors gives 1,3,4,4.
            long=[]
            for x in V:
                if deg[x]==2:
                    y,z=sorted(H[x]&V)
                    if deg[y]==deg[z]==2 and y not in H[z]:long.append(x)
            # The preceding test excludes triangles (neighbor adjacency), and
            # selects an interior of a path >=5 or cycle >=4.
            if long:v=min(long)
            else:
                # Components are isolated vertices, paths of <=4, or triangles.
                Q={v}; stack=[v]
                while stack:
                    x=stack.pop()
                    for y in (H[x]&V)-Q:Q.add(y);stack.append(y)
                if len(Q)==3 and all(deg[x]==2 for x in Q):
                    # At most one blue pair can use this component. A monomer
                    # or red unit therefore dominates all blue-singleton options.
                    if Q&C or any(set(e)<=Q for e in eligible):
                        return 1+dfs(V-Q,P)
                    return max(dfs(V-Q,P|{x}) for x in sorted(Q))
                assert len(Q)<=4
                # At most one red pair in such a connected path.
                choices=[None]+sorted(e for e in eligible if set(e)<=Q)
                best=0
                for e in choices:
                    rem=set(Q)
                    if e is not None:
                        a,b=e;rem-={a,b}|H[a]|H[b]
                    for I in powerset(rem):
                        if any(H[x]&I for x in I):continue
                        if any(not H[x]&I for x in rem-I):continue
                        score=(e is not None)+len(I&C)+dfs(V-Q,P|(I-C))
                        best=max(best,score)
                return best
        # Exclude v; or reserve it as a blue vertex / select monomer;
        # or choose a red pair incident with v.
        closed={v}|(H[v]&V)
        best=dfs(V-{v},P)
        best=max(best,(v in C)+dfs(V-closed,P if v in C else P|{v}))
        for w in sorted(H[v]&V):
            if pair(v,w) in eligible:
                best=max(best,1+dfs(V-closed-{w}-H[w],P))
        return best
    return dfs(D,set())


def direct_pack(D,C,red,blue):
    """Independent brute unit subsets; suitable only for small diagnostics."""
    units=[frozenset({v}) for v in C&D]
    units+= [frozenset(e) for e,m in red.items() if m==1 and set(e)<=D-C]
    units+= [frozenset(e) for e in blue if not red[e] and set(e)<=D-C]
    best=0
    def dfs(i,U,k):
        nonlocal best
        best=max(best,k)
        for j in range(i,len(units)):
            s=units[j]
            if U&s or any(red[pair(a,b)] for a in U for b in s):continue
            dfs(j+1,U|s,k+1)
    dfs(0,set(),0)
    return best


def normalized_saving(RA,RB,UA,UB,nbr,ma,mb,limit=None,stats=None):
    """Exact saving if limit=None; for threshold q>0 use limit=q on free T.
    The high-B and mark witness loops have n^{O(k+w2)} complexity.
    """
    RA,RB,UA,UB=map(set,(RA,RB,UA,UB))
    assert all(nbr[b]<=RA and len(nbr[b])>=2 for b in UB)
    assert all(f<=RB-UB for f in ma) and all(f<=RA-UA for f in mb)
    Q={b for b in RB if len(nbr[b])>=3}
    red=Counter(pair(*nbr[b]) for b in UB-Q)
    free=RA-UA; best=0
    for S in powerset(Q):
        pS=sum(bool(f) and f<=S for f in ma)
        # Unchosen high forced vertices must have an A neighbor outside I.
        outside=[sorted(nbr[b]) for b in sorted((UB&Q)-S)]
        # Avoid every additional mark by omitting one of its low neighbors.
        avoid=[]; singleton=set()
        for f in ma:
            if not f or f<=S or f&(Q-S):continue
            rem=f-S
            assert rem and not rem&Q
            if len(rem)==1:singleton|=rem
            else:avoid.append(sorted(rem))
        covered=set().union(*(nbr[b] for b in S)) if S else set()
        for outs in product(*outside):
            forbidden=set(outs)
            for T in powerset(free-forbidden,limit):
                eT=sum(m for e,m in red.items() if set(e)<=T)
                h=sum(bool(f&T) for f in mb)
                base=len(T)-eT+h-len(S)-pS
                D=UA-forbidden-{x for e,m in red.items() if m and set(e)&T for x in e}
                C=D&covered
                for omit in product(*avoid):
                    banned=singleton|set(omit)
                    blue={pair(*nbr[b]) for b in RB-UB-Q-banned
                          if len(nbr[b])==2 and nbr[b]<=D-C}
                    val=base+packing_value(D,C,red,blue,stats)
                    best=max(best,val)
    return best


def brute_saving(RA,RB,UA,UB,nbr,ma,mb):
    RA,RB,UA,UB=map(set,(RA,RB,UA,UB));best=0
    for I in powerset(RA):
        F={b for b in UB if nbr[b]<=I}
        h=sum(bool(f&I) for f in mb)
        for Z in powerset(RB-F):
            J=Z|F
            covered=set().union(*(nbr[b] for b in J)) if J else set()
            if not I&UA<=covered:continue
            p=sum(bool(f) and f<=J for f in ma)
            best=max(best,len(I)-len(J)+h-p)
    return best


def threshold(g,A,q):
    if q<=0:return True
    RA,RB,UA,UB,ma,mb,C0,_=residual(g,A)
    if q>C0:return False
    return normalized_saving(RA,RB,UA,UB,{b:g[b]&RA for b in RB},ma,mb,q)>=q


def endpoint(g,A):
    gg,AA,cost=strip(g,A);q=residual(gg,AA)[-2]+cost-len(A)
    return threshold(gg,AA,q) and not threshold(gg,AA,q+1)


def verify():
    rng=Random(181829); ct=Counter()
    # Exact rational inequalities for branch and combined uniform exponent.
    B=Fraction(1749,1000);c=Fraction(1691,1000); t=Fraction(81,200);s=B-1
    assert 1/B+4/B**4<1 and 1/B+1/B**3+2/B**4<1
    assert all(m<=B**n for n,m in [(1,1),(2,3),(3,4),(4,6),(3,3)])
    assert (1+t)**31*B**169<c**200
    assert t**(-62)*s**(-169)<c**200
    assert t**(-31)<c**200
    # Red/blue units, including every simple red support on five vertices.
    D=set(range(5)); es=list(combinations(sorted(D),2))
    for mask in range(1<<len(es)):
        red=Counter({e:rng.randint(1,2) for i,e in enumerate(es) if mask>>i&1})
        C={v for v in D if rng.randrange(3)==0};blue={e for e in es if rng.randrange(2)}
        assert packing_value(D,C,red,blue,ct)==direct_pack(D,C,red,blue),(D,C,red,blue)
        ct['packing']+=1
    for _ in range(1200):
        n=rng.randrange(1,10);D=set(range(n));es=list(combinations(sorted(D),2))
        red=Counter({e:rng.randint(1,3) for e in es if rng.random()<.30})
        C={v for v in D if rng.randrange(3)==0};blue={e for e in es if rng.random()<.35}
        assert packing_value(D,C,red,blue,ct)==direct_pack(D,C,red,blue),(D,C,red,blue)
        ct['packing']+=1
    print(dict(ct),flush=True)
    # Abstract residual instances, including high forced/unforced pivots,
    # duplicate red edges, empty and overlapping A/B marks, and free sets.
    for _ in range(650):
        a=rng.randrange(1,8); b=rng.randrange(1,8)
        RA=set(range(a));RB=set(range(b));UA={x for x in RA if rng.randrange(3)}
        high=set(rng.sample(sorted(RB),rng.randrange(min(3,b)+1)))
        nbr={y:set(rng.sample(sorted(RA),rng.randrange(a+1) if y in high else rng.randrange(min(a,2)+1))) for y in RB}
        UB={y for y in RB if len(nbr[y])>=2 and rng.randrange(2)}
        ma=[set(rng.sample(sorted(RB-UB),rng.randrange(len(RB-UB)+1))) for _ in range(rng.randrange(5))]
        mb=[set(rng.sample(sorted(RA-UA),rng.randrange(len(RA-UA)+1))) for _ in range(rng.randrange(5))]
        args=(RA,RB,UA,UB,nbr,ma,mb)
        want=brute_saving(*args)
        got=normalized_saving(*args,stats=ct)
        assert got==want,(args,got,want)
        ct['abstract_optima']+=1
        for q in set([1,2,3,max(1,want),want+1]):
            assert (normalized_saving(*args,limit=q)>=q)==(want>=q),(args,q,want)
            ct['abstract_thresholds']+=1
    print(dict(ct),flush=True)
    for a in range(1,4):
        for b in range(a,5):
            for m in range(1<<(a*b)):
                g,A=graph(a,b,((i,j) for i in range(a) for j in range(b) if m>>(i*b+j)&1))
                assert endpoint(g,A)==(brute(g)==a),(a,b,m)
                ct['endpoints']+=1
    print(dict(ct),'PASS',flush=True)

if __name__=='__main__':verify()
