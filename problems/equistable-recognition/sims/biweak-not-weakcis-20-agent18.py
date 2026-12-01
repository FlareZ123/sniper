"""Exact maximal-set checker for the 20-vertex companion counterexample."""
from itertools import combinations
def max_sets(adj):
    n=len(adj); V=(1<<n)-1; out=[]
    def bk(R,P,X):
        if not (P|X): out.append(R); return
        U=P|X; pivot=(U&-U).bit_length()-1
        cand=P&~adj[pivot]
        while cand:
            b=cand&-cand; v=b.bit_length()-1; cand-=b
            bk(R|b,P&adj[v],X&adj[v]); P-=b; X|=b
    bk(0,V,0)
    return out
def good(adj,S):
    outside=((1<<len(adj))-1)^S
    return all(S&adj[u]&adj[v] for u,v in combinations(range(len(adj)),2)
               if outside>>u&1 and outside>>v&1 and adj[u]>>v&1)
def pairs(adj):
    return [(1<<u)|(1<<v) for u,v in combinations(range(len(adj)),2) if adj[u]>>v&1]
def mask(s): return sum(1<<v for v in s)
def main():
    g=[{0,1},{2,3},{4},{5,6},{7},{8,9}]
    H={frozenset((u,v)) for i in range(6) for u in g[i] for v in g[(i+1)%6]}
    ns=[{2,3,7},{4,8,9},{0,6},{0,5},{1,6},{1,5},
        {2,6,9},{3,5,9},{3,6,8},{2,5,8}]
    a=[0]*20
    def add(u,v): a[u]|=1<<v; a[v]|=1<<u
    for u,v in combinations(range(10),2):
        if frozenset((u,v)) not in H: add(u,v)
    for z,N in enumerate(ns,10):
        for v in N: add(z,v)
    c=[((1<<20)-1)^x^(1<<i) for i,x in enumerate(a)]
    cl=max_sets(a); st=max_sets(c); gc=[K for K in cl if good(c,K)]; gs=[I for I in st if good(a,I)]
    assert (len(pairs(a)),len(cl),len(gc),len(st),len(gs))==(55,13,12,27,18)
    assert all(any(K&p==p for K in gc) for p in pairs(a))
    assert all(any(I&p==p for I in gs) for p in pairs(c))
    C=mask({0,1,4,7}); X=mask({2,3,5,6,8,9})
    assert [K for K in gc if K&3==3]==[C]
    assert [K for K in gc if K&(3<<5)==3<<5]==[X]
    q=3<<10
    assert any(I&q==q for I in gs)
    assert all(not(I&C and I&X) for I in st if I&q==q)
    assert all(any(K>>v&1 and all(K&I for I in st) for K in cl) for v in range(20))
    print("20 55 13 12 27 18; both weak triangle, forced sides, special nonedge obstruction, normality PASS")
if __name__=="__main__": main()
