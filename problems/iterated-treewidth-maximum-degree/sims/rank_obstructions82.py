"""Exact bit-mask elimination test for starred iterated treewidth, Agent82.
No random search or external solver. Python 3.10+.
"""
from functools import lru_cache

E1=[(0,1),(0,2),(0,3),(0,4),(0,7),(1,2),(1,4),(1,6),(2,3),(2,5),(3,4),(3,5),(3,6),(4,5),(5,7),(6,7)]
E2=[(0,2),(0,4),(0,6),(0,7),(0,10),(0,11),(0,12),(1,4),(1,5),(1,6),(1,7),(1,10),(1,11),(1,12),(2,5),(2,6),(2,7),(2,8),(2,9),(3,5),(3,6),(3,7),(3,8),(3,10),(3,11),(4,5),(4,6),(4,8),(4,9),(4,11),(4,12),(5,9),(5,11),(5,12),(6,7),(6,9),(6,10),(7,8),(7,10),(7,12),(8,11),(8,12),(9,10),(9,11),(10,11),(10,12)]
COL=[0,0,1,0,2,2,1,2,0,0,2,1,1]
def bits(m):
    while m:
        x=m&-m
        m-=x
        yield x.bit_length()-1

class G:
    def __init__(self,n,edges):
        self.adj=[0]*n
        self.whole=(1<<n)-1
        for u,v in edges:
            assert 0<=u<v<n and not (self.adj[u]>>v&1)
            self.adj[u]|=1<<v
            self.adj[v]|=1<<u

    @lru_cache(None)
    def fill(self,w,r,v):
        old=w^r
        seen=0
        front=self.adj[v]&old
        nb=self.adj[v]&r
        while front:
            x=front&-front
            front-=x
            u=x.bit_length()-1
            seen|=x
            front|=self.adj[u]&old&~seen
            nb|=self.adj[u]&r
        return nb|(1<<v)

    @lru_cache(None)
    def clique(self,m):
        return all(not (m&~(1<<v)&~self.adj[v]) for v in bits(m))

    @lru_cache(None)
    def rank(self,w,k):
        if k==0:
            return self.clique(w)
        if self.clique(w):
            return True
        return self.elim(w,w,k)

    @lru_cache(None)
    def elim(self,w,r,k):
        if not r:
            return True
        return any(self.rank(self.fill(w,r,v),k-1) and self.elim(w,r^(1<<v),k)
                   for v in bits(r))

if __name__=="__main__":
    a,b=G(8,E1),G(13,E2)
    assert max((m&((1<<v)-1)).bit_count() for v,m in enumerate(a.adj))<=3
    assert max(map(int.bit_count,a.adj))==5
    assert all(sum(COL[v]==COL[u] for v in bits(m))<=1 for u,m in enumerate(b.adj))
    for g,k in [(a,2),(b,3)]:
        assert not g.rank(g.whole,k)
        assert g.rank(g.whole,k+1)
        print(len(g.adj), "rank", k+1, "verified", flush=True)
