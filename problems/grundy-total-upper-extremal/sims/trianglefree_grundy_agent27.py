"""Independent exact regression for triangle-free-complement staircase theorem."""
from itertools import combinations, permutations
from functools import lru_cache
from math import comb
import networkx as nx


def gamma(G):
    n = len(G)
    adj = [sum(1 << v for v in G[u]) for u in range(n)]
    @lru_cache(None)
    def dp(covered):
        return max((1 + dp(covered | a) for a in adj if a & ~covered), default=0)
    return dp(0)


def staircase(H, t):
    for a,b in H.edges:
        for a,b in ((a,b),(b,a)):
            if min(H.degree(a),H.degree(b)) < t+1:
                continue
            for A in permutations(set(H[a])-{b},t):
                for B in permutations(set(H[b])-{a},t):
                    if all(H.has_edge(B[i],A[j]) for i in range(t) for j in range(i,t)) and all(not H.has_edge(B[i],A[i-1]) for i in range(1,t)):
                        return True
    return False


def bicliques(H,r,s):
    ans=0
    for X in combinations(H,r):
        common=set.intersection(*(set(H[x]) for x in X))
        ans+=comb(len(common),s)
    return ans


def model(t):
    H=nx.Graph(); H.add_nodes_from(range(2*t+2)); a,b=0,1
    A=list(range(2,t+2)); B=list(range(t+2,2*t+2))
    H.add_edges_from([(a,b)]+[(a,x) for x in A]+[(b,y) for y in B]+[(B[i],A[j]) for i in range(t) for j in range(i,t)])
    return H


def main():
    atlas=tests=0
    for H in nx.graph_atlas_g():
        if len(H)<2 or max(dict(H.degree()).values())==len(H)-1 or any(nx.triangles(H).values()):
            continue
        G=nx.complement(H); g=gamma(G); atlas+=1
        expected=2 if max(dict(H.degree()).values())<=1 else 4
        for t in range(2,(len(H)-2)//2+1):
            if staircase(H,t): expected=max(expected,t+3)
        assert expected==g,(H.edges,g,expected)
        if g>=5:
            for r in range(2,g-1):
                for s in range(2,g-r+1):
                    assert bicliques(H,r,s)>=2*comb(g,r+s)
                    tests+=1
    modeltests=0
    for t in range(2,7):
        H=model(t); L=t+3
        if t<=4: assert staircase(H,t)
        if t<=5: assert gamma(nx.complement(H))==L
        for r in range(2,L):
            for s in range(2,L):
                assert bicliques(H,r,s)==2*comb(L,r+s),(t,r,s)
                modeltests+=1
    print(f'{atlas} triangle-free atlas complements, {tests} biclique lower-bound checks, {modeltests} sharp model counts: PASS')
if __name__=='__main__': main()
