#!/usr/bin/env python3
"""Exact leaky-forcing type enumerator for arbitrary signed weighted trees.
No external libraries for solver; optional diagnostics use networkx.
Coefficients indexed by white-type count, so L(z)=z^N Q(1/z).
"""
from collections import defaultdict, Counter
from itertools import product
import random


def poly_add(a, b):
    if len(a) < len(b): a.extend([0]*(len(b)-len(a)))
    for i, v in enumerate(b): a[i] += v


def poly_mul(a, b):
    c = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if y: c[i+j] += x*y
    return c


def put(tab, key, vals):
    if key not in tab: tab[key] = vals.copy()
    else: poly_add(tab[key], vals)


def type_poly(adj, weights, signs, ell, root=0, stats=None):
    """Return exact Q coefficients. adj must be a nonempty tree.
    D[a,b] is min cost of a NONEMPTY fort profile in subtree, with root x=a
    and parent x=b. Cost cap L=ell+1 merges infeasibility and all >ell.
    Accumulator A[a,c] uses child root count c capped at 2; for a=0 require
    some selected descendant, for a=1 allow empty descendants.
    """
    m=len(adj); assert m and len(weights)==m==len(signs) and ell>=0
    L=ell+1
    p=[-2]*m; p[root]=-1; order=[root]
    for v in order:
        for u in adj[v]:
            if u!=p[v]:
                assert p[u]==-2
                p[u]=v; order.append(u)
    assert len(order)==m
    tabs=[None]*m
    sizes=[]; mergestates=[]
    for v in reversed(order):
        # For a=0, no selected child anywhere yet, all nonempty entries infeasible.
        # For a=1, empty descendant choice contributes zero initially.
        acc={(L,L,L,0,L,L): [1]}
        E=[0,0]   # cost when all descendants x=0, for root x=a
        for u in adj[v]:
            if p[u]!=v: continue
            nxt={}
            eu=[0,min(L,weights[u])]
            for A,P in acc.items():
                for D,Q in tabs[u].items():
                    # If a=0: keep nonempty choices, allow empty child independently.
                    R=[L]*6
                    for a in range(2):
                        empty=eu[a]
                        # a=1 has no requirement on descendants, so child root zero
                        # may be empty or nonempty. For a=0 track the all-empty cost.
                        if a==0:
                            for c in range(3):
                                R[c]=min(R[c], min(L,A[c]+min(empty,D[a])))
                                R[min(2,c+1)]=min(R[min(2,c+1)],min(L,A[c]+D[2+a]))
                            # Previously all children empty, new child nonempty.
                            R[0]=min(R[0],min(L,E[0]+D[0]))
                            R[1]=min(R[1],min(L,E[0]+D[2]))
                        else:
                            for c in range(3):
                                R[3+c]=min(R[3+c],min(L,A[3+c]+min(empty,D[a])))
                                R[3+min(2,c+1)]=min(R[3+min(2,c+1)],min(L,A[3+c]+D[2+a]))
                    put(nxt,tuple(R),poly_mul(P,Q))
            E=[min(L,E[a]+eu[a]) for a in range(2)]
            acc=nxt; tabs[u]=None
            mergestates.append(len(acc))
        tab={}
        for A,P in acc.items():
            D=[]
            for a,b in product(range(2),repeat=2):
                D.append(min(min(L,A[3*a+c]+(weights[v]-a if signs[v]*a+b+c==1 else 0))
                             for c in range(3)))
            # s_v=0 disallows root membership in a fort; s_v=1 allows it.
            put(tab,tuple(D[:2]+[L,L]),P)
            put(tab,tuple(D),[0]+[weights[v]*x for x in P])
        tabs[v]=tab;sizes.append(len(tab))
    ans=[]
    for D,P in tabs[root].items():
        if D[0]==L and D[2]==L: poly_add(ans,P)
    while len(ans)>1 and ans[-1]==0:ans.pop()
    if stats is not None:stats.append((max(sizes),max(mergestates,default=1)))
    return ans


def beta_table(adj,weights,signs):
    m=len(adj); masks=[sum(1<<j for j in a) for a in adj]
    b=[0]*(1<<m)
    for X in range(1,1<<m):
        b[X]=sum(weights[i]-(X>>i&1) for i in range(m)
                 if (masks[i]&X).bit_count()+signs[i]*(X>>i&1)==1)
    return b


def subset_minima(beta, N):
    """Minimum beta over every NONEMPTY subset, empty gets infinity N+1."""
    b=beta.copy();b[0]=N+1
    for s in range(1,len(b)):
        q=s
        while q:
            x=q&-q;q-=x;b[s]=min(b[s],b[s^x])
    return b


def exact_type_poly(adj,weights,signs,ell):
    m=len(adj);b=subset_minima(beta_table(adj,weights,signs),sum(weights));ans=[0]*(m+1)
    for S,value in enumerate(b):
        if S==0 or value>ell:
            x=1
            for i,w in enumerate(weights):
                if S>>i&1:x*=w
            ans[S.bit_count()]+=x
    while len(ans)>1 and ans[-1]==0:ans.pop()
    return ans


def expand(adj,w,sg):
    groups=[];n=0
    for k in w: groups.append(list(range(n,n+k)));n+=k
    g=[set() for _ in range(n)]
    for i in range(len(adj)):
        for a in groups[i]:
            if sg[i]:g[a].update(set(groups[i])-{a})
            for j in adj[i]:g[a].update(groups[j])
    return g


def exact_expanded_poly(g,ell):
    n=len(g);b=subset_minima(beta_table(g,[1]*n,[0]*n),n);ans=[0]*(n+1)
    for S,value in enumerate(b):
        if not S or value>ell:ans[S.bit_count()]+=1
    while len(ans)>1 and ans[-1]==0:ans.pop()
    return ans


def check():
    import networkx as nx
    rng=random.Random(251225);counts=Counter();stats=[]
    for n in range(1,9):
        print("testing order",n,flush=True)
        for j in range(8):
            if n==1:G=nx.empty_graph(1)
            elif j==0:G=nx.path_graph(n)
            elif j==1:G=nx.star_graph(n-1)
            else:G=nx.from_prufer_sequence([rng.randrange(n) for _ in range(n-2)])
            adj=[list(G[v]) for v in range(n)]
            w=[rng.randint(1,9) for v in range(n)];sg=[rng.randrange(2) for v in range(n)]
            for ell in sorted({0,1,2,3,rng.randrange(sum(w)+1),sum(w)}):
                a=type_poly(adj,w,sg,ell,rng.randrange(n),stats)
                b=exact_type_poly(adj,w,sg,ell)
                assert a==b,(n,j,adj,w,sg,ell,a,b)
                counts['type_cases']+=1;counts['type_masks']+=1<<n
            if n<=5:
                w=[rng.randint(1,3) for v in range(n)];g=expand(adj,w,sg)
                for ell in sorted({0,1,2,len(g)}):
                    a=type_poly(adj,w,sg,ell)
                    b=exact_expanded_poly(g,ell)
                    assert a==b,(n,j,adj,w,sg,ell,a,b)
                    counts['expanded_cases']+=1;counts['expanded_masks']+=1<<len(g)
    # Large types, sparse output, exact weights; no expanded graph materialized.
    for n in (30,60):
        adj=[[] for _ in range(n)]
        for i in range(1,n):
            j=rng.randrange(i);adj[i].append(j);adj[j].append(i)
        w=[rng.choice([1,2,3,7,10**40]) for _ in range(n)];sg=[rng.randrange(2) for _ in range(n)]
        a=type_poly(adj,w,sg,4,stats=stats);assert a[0]==1 and all(v>=0 for v in a)
        counts['large_cases']+=1
    print(dict(counts));print('largest subtree table / child accumulator',max(a for a,b in stats),max(b for a,b in stats));print('PASS')


if __name__=='__main__':check()
