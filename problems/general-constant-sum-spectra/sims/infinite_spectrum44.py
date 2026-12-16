"""Diagnostics of the structural infinite-group criteria against exact finite
subset counts. For |2A| > |E|*|A[2]| the same proofs apply to finite groups.
Only standard library and sibling magic_count44.py are needed.
"""
from itertools import combinations, product
from math import gcd
from magic_count44 import profile, components, subset_signature, count, group_data


def structural(n, edges, order, outside_double, t):
    """The criterion for infinite 2A, with finite A[2] of size t."""
    def compat(H):
        _,_,_,D,odd=profile(n,H)
        return D%order==0 and not (odd and outside_double)
    if not compat(edges): return False
    # Identify original connected component per edge, independently via union-find.
    parent=list(range(n))
    def root(x):
        while x!=parent[x]: x=parent[x]
        return x
    for u,v in edges: parent[root(u)]=root(v)
    _,b,u,_,_=profile(n,edges)
    single={}
    for i,e in enumerate(edges):
        H=edges[:i]+edges[i+1:]
        _,bb,uu,_,_=profile(n,H)
        bridge=bb+uu>b+u
        # A bridge with bipartite side: projection {0}.
        if bridge and bb>b and compat(H): return False
        # A nonbridge turning a nonbipartite component bipartite.
        if not bridge and bb>b and compat(H):
            if t==1: return False
            single.setdefault(root(e[0]),[]).append(i)
    if t==2:
        for group in single.values():
            for i,j in combinations(group,2):
                H=tuple(e for k,e in enumerate(edges) if k not in (i,j))
                if not compat(H): return False
    return True


def test():
    groups=[(101,), (202,), (202,2), (404,), (404,2)]
    types=[]
    for inv in groups:
        types.append(set(group_data(inv,h) for h in product(*(range(k) for k in inv))))
    graphs=tests=0
    for n in range(1,6):
        E=tuple(combinations(range(n),2))
        for mask in range(1<<len(E)):
            G=tuple(e for i,e in enumerate(E) if mask>>i&1)
            sig=subset_signature(n,G)
            for ts in types:
                for K,t,d,o in ts:
                    assert K//t>len(G)*t
                    a=structural(n,G,d,o,t)
                    b=count(sig,K,t,d,o)>0
                    assert a==b,(n,G,K,t,d,o,a,b)
                    tests+=1
            graphs+=1
    # Explicit triangle/square bouquet across all groups of order >=3 below 24.
    G=((0,1),(1,2),(0,2),(0,3),(3,4),(4,5),(0,5))
    sig=subset_signature(6,G); btests=0
    for inv in [(k,) for k in range(3,24)]+[(2,2),(2,4),(2,6),(4,4),(2,2,2),(3,3),(2,3)]:
        for h in product(*(range(k) for k in inv)):
            K,t,d,o=group_data(inv,h)
            a=t>2 or (t==2 and d!=2)
            assert a==(count(sig,K,t,d,o)>0),(inv,h)
            btests+=1
    print(f'PASS: {graphs} graphs, {tests} finite large-group structural equivalences, {btests} bouquet spectrum checks')

if __name__=='__main__': test()
