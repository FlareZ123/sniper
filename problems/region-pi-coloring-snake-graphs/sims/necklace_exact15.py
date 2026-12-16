"""Eventual exact palette capacity of uniform two-arc necklaces (Agent15).

A block has center c and a petals joining c to hub O, b joining c to I.
The two hub colors are 0,1. t is the number of other available colors.
Requires Python 3 and NetworkX only for the integral pair allocation.
"""
from itertools import combinations
import random
import networkx as nx


def threshold(a,b):
    a,b=max(a,b),min(a,b)
    assert b>=1 and a+b>=3
    return 2*a*(a+b+3)+1


def capacity(t,a,b):
    a,b=max(a,b),min(a,b)
    C=t*(t-1)//2
    if a==b:
        return t//a+C//a
    s=(t+1)//a
    return s+(C+t-b*s)//a


def pair_allocation(colors, demands):
    """Assign distinct unordered pairs to an endpoint, by integral flow."""
    N=len(colors)
    assert sum(demands.values())<=N*(N-1)//2
    assert max(demands.values())-min(demands.values())<=N/2
    # Source to each color, color to its incident unordered pairs, then sink.
    G=nx.DiGraph(); S=-1;T=-2
    for x in colors:
        G.add_edge(S,x,capacity=demands[x]);
    for x,y in combinations(colors,2):
        e=(x,y)
        G.add_edge(x,e,capacity=1); G.add_edge(y,e,capacity=1)
        G.add_edge(e,T,capacity=1)
    val,fl=nx.maximum_flow(G,S,T,flow_func=nx.algorithms.flow.preflow_push)
    assert val==sum(demands.values())
    return {x:sorted(e[0] if e[1]==x else e[1] for e,z in fl[x].items() if z) for x in colors}


def construct(t,a,b,k=None):
    """Return blocks (center, O-petal colors, I-petal colors) at optimal capacity.
    For smaller k retain a small hub-marker subcollection and truncate.
    """
    if a<b:
        return [(c,B,A) for c,A,B in _swap_hub_colors(construct(t,b,a,k))]
    assert t>=threshold(a,b)
    F=list(range(2,t+2)); C=t*(t-1)//2
    K=capacity(t,a,b); k=K if k is None else k
    assert 2*(a+b+1)<=k<=K
    n0=t//a if a==b else (t+1)//a
    nF=K-n0
    # Pair palette of special centers, disjoint globally, each group of size a.
    pool=F[:a*n0]
    if a*n0>t: pool.append(1)
    O=[pool[i*a:(i+1)*a] for i in range(n0)]
    I=[[y for y in O[(i+1)%n0] if y!=1][:b] for i in range(n0)]
    assert all(len(L)==a for L in O) and all(len(L)==b for L in I)
    X={y for L in I for y in L}
    assert len(X)==b*n0
    blocks=[(0,A,B) for A,B in zip(O,I)]
    # For equal arc lengths, no non-special shared triples are used.
    delta=set() if a==b else set(F)-X
    nx0={x:nF//t+(i<nF%t) for i,x in enumerate(F)}
    d={x:a*nx0[x]-(x in delta) for x in F}
    if a>b: assert C-(a-1)<=sum(d.values())<=C
    else: assert C-(a-1)<=sum(d.values())<=C
    Q=pair_allocation(F,d)
    for x in F:
        L=Q[x]+([1] if x in delta else [])
        n=nx0[x]
        assert len(L)==a*n and len(Q[x])>=b*n
        for i in range(n):
            blocks.append((x,L[a*i:a*(i+1)],L[b*i:b*(i+1)]))
    assert len(blocks)==K
    # For any sufficiently large smaller k, retain enough distinct colors on
    # both global hubs to avoid collision with any individual block center.
    keep=set()
    for side in (1,2):
        seen=set()
        for i,row in enumerate(blocks):
            fresh=set(row[side])-seen
            if fresh:
                keep.add(i); seen.update(fresh)
            if len(seen)>=a+b+1:break
        assert len(seen)>=a+b+1
    assert len(keep)<=2*(a+b+1)
    idx=sorted(keep)+[i for i in range(K) if i not in keep]
    out=[blocks[i] for i in idx[:k]]
    assert validate(t,a,b,out)
    return out


def _swap_hub_colors(blocks):
    swap=lambda x:1-x if x<2 else x
    return [(swap(c),[swap(x) for x in A],[swap(x) for x in B]) for c,A,B in blocks]


def validate(t,a,b,blocks):
    """Independent literal-graph signature and properness check."""
    from bases15 import graph_from_bundles
    G=graph_from_bundles([(a,b)]*len(blocks),2)
    colors=[0,1]+[c for c,A,B in blocks]
    for c,A,B in blocks:
        assert len(A)==a and len(B)==b
        colors.extend(A); colors.extend(B)
    if len(G)!=len(colors) or not all(0<=x<t+2 for x in colors):return False
    if any(colors[x]==colors[y] for x,N in enumerate(G) for y in N):return False
    sets=[frozenset(colors[y] for y in N|{x}) for x,N in enumerate(G)]
    return len(set(sets))==len(G)


def relaxation_bound(t,a,b):
    """Independent aggregate necessary-count scan (ignores final signatures).
    Returns max k under constraints on special counts, shared triple pool,
    distinct internal pairs, and the common-hub-color bound.
    """
    assert a>=b
    C=t*(t-1)//2
    # Same-color hub case.
    best=(t+2)*(t+1)//2//(a+b)
    for s0 in range((t+1)//a+1):
        for s1 in range((t+1)//b+1):
            if a*s0+b*s1>2*t+1:continue # even weaker than pair supply
            R=t-b*s0-a*s1
            if R<0:continue
            lo,hi=0, C+R+1
            while lo+1<hi:
                n=(lo+hi)//2
                E=max(0,a*n-C)+max(0,b*n-C)
                if E<=R:lo=n
                else:hi=n
            best=max(best,s0+s1+lo)
    return best


def selftest():
    tested=0; carry=0; reductions=0; countchecks=0
    # Capacity checks for many (small) parameters independent of construction.
    for a in range(2,13):
        for b in range(1,a+1):
            for t in range(threshold(a,b),threshold(a,b)+2*a+1):
                K=capacity(t,a,b); R=relaxation_bound(t,a,b)
                if a>b:assert R==K,(t,a,b,K,R)
                else:
                    assert K<=R<=K+1,(t,a,b,K,R)
                    carry+=R>K
                countchecks+=1
    # Full literal graph constructions, including special equal-arc residues.
    for a,b in [(2,1),(2,2),(3,1),(3,2),(3,3),(4,1),(4,2),(4,3),(4,4),(5,5)]:
        t0=threshold(a,b)
        for t in [t0,t0+1,t0+2]:
            K=capacity(t,a,b); blocks=construct(t,a,b)
            assert len(blocks)==K and validate(t,a,b,blocks)
            tested+=1
            for k in [2*(a+b+1),K//2,K-1]:
                # Independently re-select marker blocks from maximal witness.
                keep=set()
                for side in (1,2):
                    seen=set()
                    for i,row in enumerate(blocks):
                        fresh=set(row[side])-seen
                        if fresh:keep.add(i);seen.update(fresh)
                        if len(seen)>=a+b+1:break
                    assert len(seen)>=a+b+1
                idx=list(keep)+[i for i in range(K) if i not in keep]
                assert validate(t,a,b,[blocks[i] for i in idx[:k]])
                reductions+=1
    print('aggregate count checks',countchecks,'genuine carry obstructions',carry,flush=True)
    print('literal capacity witnesses',tested,'truncations',reductions,flush=True)

if __name__=='__main__':selftest()
