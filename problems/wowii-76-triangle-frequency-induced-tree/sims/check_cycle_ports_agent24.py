from itertools import combinations

def expand(q, edges, ell):
    n=q*ell; adj=[0]*n; port=[0]*q
    def edge(a,b):
        adj[a]|=1<<b; adj[b]|=1<<a
    for v in range(q):
        for i in range(ell):edge(v*ell+i,v*ell+(i+1)%ell)
    for u,v in edges:
        assert port[u]<ell and port[v]<ell
        edge(u*ell+port[u],v*ell+port[v]);port[u]+=1;port[v]+=1
    return adj

def connected(adj,s):
    x=s&-s; seen=x
    while x:
        b=x&-x;x-=b
        z=adj[b.bit_length()-1]&s&~seen
        seen|=z;x|=z
    return seen==s

def induced_tree_number(adj):
    n=len(adj)
    for k in range(n,0,-1):
        for vs in combinations(range(n),k):
            s=sum(1<<v for v in vs)
            if sum((adj[v]&s).bit_count() for v in vs)!=2*(k-1):continue
            if connected(adj,s):return k
    raise AssertionError('empty graph')

def max_degree_subtree(q,edges,d):
    adj=[0]*q
    for u,v in edges:adj[u]|=1<<v;adj[v]|=1<<u
    best=0
    for s in range(1,1<<q):
        if s.bit_count()<=best:continue
        if any((adj[v]&s).bit_count()>d for v in range(q) if s>>v&1):continue
        if connected(adj,s):best=s.bit_count()
    return best

def stats(adj):
    n=len(adj); degrees=[a.bit_count() for a in adj]
    tri=[sum((adj[v]&adj[w]).bit_count() for w in range(n) if adj[v]>>w&1)//2 for v in range(n)]
    assert connected(adj,(1<<n)-1)
    return n,sum(degrees)//2,max(degrees),max(tri),tri.count(max(tri)),sum(degrees)//n

def main():
    e3=[(0,1),(0,2),(0,3),(1,4),(1,5)]
    g=expand(6,e3,3)
    assert stats(g)==(18,23,3,1,18,2)
    assert induced_tree_number(g)==8
    print('Triangle witness: n=18, m=23, maxdeg=3, triangle frequency=18, floor average=2, tree=8 (exhaustive descending-size search).')
    e4=[(0,1),(1,2),(2,3),(0,4),(0,8),(0,12),(4,5),(4,6),(4,7),(8,9),(8,10),(8,11),(12,13),(12,14),(12,15)]
    g=expand(16,e4,4)
    assert stats(g)==(64,79,3,0,64,2)
    assert max_degree_subtree(16,e4,3)==10
    print('Square witness: n=64, m=79, maxdeg=3, triangle frequency=64, floor average=2, quotient optimum=10, tree=30 by theorem.')
    try:import networkx as nx
    except ImportError:return
    cases=0
    for q in range(2,7):
        for T in nx.nonisomorphic_trees(q):
            edges=list(T.edges())
            for ell in (3,4):
                if max(dict(T.degree()).values())>ell or q*ell>18:continue
                g=expand(q,edges,ell)
                assert induced_tree_number(g)==(ell-1)*max_degree_subtree(q,edges,ell-1)
                cases+=1
    print('Direct graph-vs-quotient checks:',cases)
if __name__=='__main__':main()
