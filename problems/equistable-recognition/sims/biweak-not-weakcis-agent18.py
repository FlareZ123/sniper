"""Standalone integer-bitset checker of the 30-vertex counterexample."""
from itertools import combinations

def construct():
    groups=[set(range(2*g,2*g+2)) for g in range(6)]
    C=groups[0]|groups[2]|groups[4]; X=groups[1]|groups[3]|groups[5]
    H=[set() for _ in range(12)]
    for g in range(6):
        for u in groups[g]:
            for v in groups[(g+1)%6]:
                H[u].add(v);H[v].add(u)
    neighborhoods=[groups[1]|groups[4],groups[2]|groups[5]]
    for a,b in [(0,3),(1,5),(1,3),(5,3)]:
        for u in sorted(groups[a]):
            for v in sorted(groups[b]):
                neighborhoods.append({u,v})
    adj=[0]*(12+len(neighborhoods))
    def edge(u,v):
        adj[u]|=1<<v;adj[v]|=1<<u
    for u,v in combinations(range(12),2):
        if v not in H[u]: edge(u,v)
    for z,N in enumerate(neighborhoods,12):
        for v in N: edge(z,v)
    return adj,C,X,groups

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
    n=len(adj); outside=((1<<n)-1)^S
    for u,v in combinations(range(n),2):
        if outside>>u&1 and outside>>v&1 and adj[u]>>v&1:
            if not (S&adj[u]&adj[v]): return False
    return True

def pairs(adj):
    return [(1<<u)|(1<<v) for u,v in combinations(range(len(adj)),2) if adj[u]>>v&1]

def covers(family,pairs):
    return all(any(m&p==p for m in family) for p in pairs)

def mask(s):
    return sum(1<<v for v in s)

def main():
    adj,C,X,groups=construct()
    n=len(adj); V=(1<<n)-1
    comp=[V^adj[i]^(1<<i) for i in range(n)]
    cl=max_sets(adj);st=max_sets(comp)
    gc=[m for m in cl if good(comp,m)]
    gs=[m for m in st if good(adj,m)]
    assert (n,len(pairs(adj)),len(cl),len(gc),len(st),len(gs))==(30,82,21,20,37,26)
    assert covers(gc,pairs(adj)) and covers(gs,pairs(comp))
    ec,ex=mask(groups[0]),mask(groups[3])
    assert [m for m in gc if m&ec==ec]==[mask(C)]
    assert [m for m in gc if m&ex==ex]==[mask(X)]
    q=(1<<12)|(1<<13)
    assert any(m&q==q for m in gs)
    assert all(not(m&mask(C) and m&mask(X)) for m in st if m&q==q)
    strong=[m for m in cl if all(m&z for z in st)]
    assert all(any(m>>v&1 for m in strong) for v in range(n))
    print("n",n,"edges",len(pairs(adj)),"max cliques",len(cl),"good",len(gc),
          "max stable sets",len(st),"good",len(gs))
    print("both weak triangle, forced sides, special nonedge obstruction, normality PASS")

if __name__=="__main__": main()
