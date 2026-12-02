#!/usr/bin/env python3
"""Independent graph-atlas and join-of-matchings verification of t-path matroid criteria."""
from itertools import combinations, product
from functools import lru_cache
import networkx as nx


def path_bases(G,t):
    n=len(G); adj=[sum(1<<int(w) for w in G[v]) for v in range(n)]
    states=[{1<<v} for v in range(n)]
    # DP with end vertex; no permutation enumeration needed.
    for _ in range(1,t):
        nxt=[set() for _ in range(n)]
        for v in range(n):
            for m in states[v]:
                b=adj[v]&~m
                while b:
                    w=b&-b;b-=w
                    nxt[w.bit_length()-1].add(m|w)
        states=nxt
    return set().union(*states) if n else set()


def matroid(B):
    if not B: return None
    for a in B:
        for b in B:
            x=a&~b
            while x:
                u=x&-x;x-=u;y=b&~a
                while y:
                    v=y&-y;y-=v
                    if (a^u)|v in B: break
                else:return False
    return True


def structure(G):
    active=[G.subgraph(c).copy() for c in nx.connected_components(G) if len(c)>=3]
    if not active:return None,[]
    if len(active)!=1:return False,[]
    H=active[0]
    if len(H)==4 and nx.is_isomorphic(H,nx.path_graph(4)):
        return True,None
    blocks=[]
    for c in nx.connected_components(nx.complement(H)):
        J=H.subgraph(c)
        if max(dict(J.degree()).values(),default=0)>1:return False,[]
        e=J.number_of_edges(); l=len(c)-2*e
        blocks.append((e,l))
    return True,blocks


def cap_rank(n,e,T):return min(n,(T+e)//2,2*T//3)


def predicted_t(blocks,t):
    N=sum(2*e+l for e,l in blocks); T=t+1; c=T//2
    if sum(cap_rank(2*e+l,e,T) for e,l in blocks)<t:return None
    for e,l in blocks:
        n=2*e+l; O=N-n; L=max(0,t-O)
        for p in range(e+1):
            for u in range(e-p+1):
                for v in range(l+1):
                    s=2*p+u+v; w=2*s-p
                    if s<c:continue
                    if w==T and s>=L and cap_rank(n,e,T)>s:return False
                    if w==T-1 and (s>=L or (s==L-1 and u>0)) and cap_rank(n-u,e-u,T)>s:return False
    return True


def persistent(blocks):
    N=sum(2*e+l for e,l in blocks)
    for e,l in blocks:
        O=N-2*e-l
        if (e>=1 and l>=2 and O>=2) or (e>=2 and l>=1 and O>=1) or (e>=3 and O>=1):return False
    return True


def make_join(blocks):
    G=nx.Graph(); k=0; prev=[]
    for e,l in blocks:
        v=list(range(k,k+2*e+l));k+=len(v)
        G.add_nodes_from(v);G.add_edges_from((v[2*i],v[2*i+1]) for i in range(e))
        G.add_edges_from(product(prev,v));prev+=v
    return G


def main():
    cases=class3=family=nonmonotone=0; first_gap=None
    for G in nx.graph_atlas_g():
        n=len(G)
        true=matroid(path_bases(G,3)); pred,blocks=structure(G)
        assert true==pred,(G.edges(),true,pred,blocks)
        cases+=1
        if not true:continue
        class3+=1
        if blocks is None:continue
        actual=[]
        for t in range(3,n+1):
            a=matroid(path_bases(G,t));b=predicted_t(blocks,t)
            assert a==b,(G.edges(),blocks,t,a,b)
            actual.append(a);family+=1
        assert persistent(blocks)==all(x is not False for x in actual)
        if len(actual)>=2:assert persistent(blocks)==(actual[1] is not False)
    print('atlas graphs',cases,'nonzero I3 matroidal',class3,'higher length tests',family)
    # Additional arbitrary join-of-matchings configurations (including noncanonical blocks).
    extra=0
    for n in range(3,10):
        # Two and three blocks, all possible edge/isolated counts, sorted up to block permutation.
        types=[(e,l) for e in range(n//2+1) for l in range(n+1) if 1<=2*e+l<=n]
        for r in (2,3):
            for blocks in __import__('itertools').combinations_with_replacement(types,r):
                if sum(2*e+l for e,l in blocks)!=n:continue
                G=make_join(blocks);actual=[]
                for t in range(3,n+1):
                    a=matroid(path_bases(G,t));b=predicted_t(blocks,t)
                    assert a==b,(blocks,t,a,b);extra+=1;actual.append(a)
                assert persistent(blocks)==all(x is not False for x in actual)
                if len(actual)>=2:assert persistent(blocks)==(actual[1] is not False)
    print('additional join-length tests',extra)
    # Search for failure of two-consecutive-length implication without the I3 hypothesis.
    for G in nx.graph_atlas_g():
        vals=[matroid(path_bases(G,t)) for t in range(2,len(G)+1)]
        for j in range(len(vals)-2):
            if vals[j] is True and vals[j+1] is True and any(x is False for x in vals[j+2:]):
                if first_gap is None:first_gap=(len(G),list(G.edges()),vals,j+2)
                nonmonotone+=1
    print('nonmonotone after two consecutive matroidal lengths',nonmonotone,'first',first_gap)
    print('PASS')

if __name__=='__main__':main()
