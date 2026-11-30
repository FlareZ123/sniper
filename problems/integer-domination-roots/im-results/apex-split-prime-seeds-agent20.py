#!/usr/bin/env python3
"""Construct a connected logarithmic-order apex-split graph with D(G,-1)=Q.

Returns ordinary zero-indexed vertices/edges.  The proof of the rooted
arithmetic gadgets and the apex-split transfer is in the adjacent note.
No dependency or search is used.
"""
from functools import lru_cache

class Graph:
    def __init__(self):
        self.adj=[]
    def add(self,neighbors=()):
        u=len(self.adj); self.adj.append(set())
        for v in neighbors:
            assert 0<=v<u
            self.adj[u].add(v);self.adj[v].add(u)
        return u
    def clique(self,n):
        vs=[]
        for _ in range(n):vs.append(self.add(vs))
        return vs
    def edges(self):
        return [(u,v) for u,ns in enumerate(self.adj) for v in sorted(ns) if u<v]

def independence_seed(w):
    J=Graph()
    if w==0:
        u=J.add()
        for _ in range(3):u=J.add([u])
        return J
    root=J.clique(2)[0]
    L=abs(w)-1
    for bit in (bin(L)[2:] if L else ""):
        x,y,t=J.clique(3)
        J.adj[root].add(x);J.adj[x].add(root)
        J.clique(2)
        if bit=="1":
            root=J.add(sorted(J.adj[root]|{root}))
        for _ in range(6):root=J.add([root])
    if w>0:J.clique(2)
    return J

def apex_split_seed(Q):
    assert Q%2==1
    w=(1-Q)//2; J=independence_seed(w); value=w
    if len(J.edges())%2:
        J.clique(2);value=-value
    if (-1)**len(J.adj)*value!=w:
        J.clique(4)
        # C4, not K4: remove the two opposite diagonals.
        a,b,c,d=range(len(J.adj)-4,len(J.adj))
        for u,v in [(a,c),(b,d)]:
            J.adj[u].remove(v);J.adj[v].remove(u)
        value=-value
    assert len(J.edges())%2==0 and (-1)**len(J.adj)*value==w
    H=Graph(); C=H.clique(len(J.adj))
    A=[H.add([u,v]) for u,v in J.edges()]
    apex=H.add(A)
    return J,H,apex

def signed_independence(J):
    """Independent exact deletion recurrence, for small regression inputs."""
    adj=[sum(1<<v for v in ns) for ns in J.adj]
    @lru_cache(None)
    def f(mask):
        if not mask:return 1
        # Factor disconnected induced components.
        comp=mask&-mask; frontier=comp
        while frontier:
            u=(frontier&-frontier).bit_length()-1
            frontier^=1<<u
            new=adj[u]&mask&~comp
            comp|=new;frontier|=new
        if comp!=mask:return f(comp)*f(mask^comp)
        u=max((i for i in range(len(adj)) if mask>>i&1),
              key=lambda i:(adj[i]&mask).bit_count())
        return f(mask&~(1<<u))-f(mask&~((1<<u)|adj[u]))
    return f((1<<len(adj))-1)

if __name__=="__main__":
    import sys
    if len(sys.argv)>1:
        Q=int(sys.argv[1]);J,H,apex=apex_split_seed(Q)
        print(len(H.adj),len(H.edges()),apex)
        for u,v in H.edges():print(u,v)
    else:
        for Q in range(-127,128,2):
            J,H,apex=apex_split_seed(Q)
            value=signed_independence(J)
            assert (-1)**len(J.edges())-2*(-1)**len(J.adj)*value==Q
            assert all(J.adj)
        print("128 independent exact signed-value regressions pass")
