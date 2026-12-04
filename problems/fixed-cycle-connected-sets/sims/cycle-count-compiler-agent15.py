"""Exact simple-cycle count compiler. Pure Python; independent DFS on small graphs.
The proof of asymptotic bounds is analytic, not inferred from these tests.
"""
from math import factorial, comb, prod

def constants(h):
    A=sum(prod(range(h-1-j,h-1)) for j in range(h-1))
    D=sum(comb(h,j)*factorial(j-1)//2 for j in range(3,h+1))
    # falling factorial (h-2)_j; empty product = 1
    return A,D

def binary_params(p):
    P,C=1,0
    for bit in bin(p)[3:]:
        b=int(bit); P,C=2*P+b,C+1+2*b*P
    assert P==p and C<=2*p-2
    return C

def plan(d,h):
    """Return list of (p,q) amplifier pieces and residual triangle count."""
    A,D=constants(h); pieces=[]
    while d>0:
        q,B=1,A
        while B*B<d:q,B=q+1,B*A
        p=(d-q*D+2)//(B+2)
        if p<1:break
        used=p*B+binary_params(p)+q*D
        assert 0<used<=d
        r=d-used
        assert r*r<(A+2)**2*d
        pieces.append((p,q));d=r
    return pieces,d

class Graph:
    def __init__(self):self.adj=[set()]
    def vertex(self):self.adj.append(set());return len(self.adj)-1
    def edge(self,u,v):
        assert u!=v and v not in self.adj[u]
        self.adj[u].add(v);self.adj[v].add(u)
    def clique(self,root,h):
        vs=[root]+[self.vertex() for _ in range(h-1)]
        for i,u in enumerate(vs):
            for v in vs[i+1:]:self.edge(u,v)
        return vs[1]
    def piece(self,p,q,h):
        s=0;t=self.vertex();self.edge(s,t)
        for bit in bin(p)[3:]:
            t=self.clique(t,3)
            if bit=="1":self.edge(s,t)
        for _ in range(q):t=self.clique(t,h)
        self.edge(s,t)

def compile_graph(d,h=3):
    pieces,r=plan(d,h);G=Graph()
    for p,q in pieces:G.piece(p,q,h)
    for _ in range(r):G.clique(0,3)
    return G

def exact_cycles(G):
    count=0
    for s in range(len(G.adj)):
        def dfs(v,visited):
            nonlocal count
            for w in G.adj[v]:
                if w==s:
                    if len(visited)>=3:count+=1
                elif w>s and w not in visited:
                    visited.add(w);dfs(w,visited);visited.remove(w)
        dfs(s,{s})
    assert count%2==0
    return count//2

def run():
    for h in range(3,7):
        A,D=constants(h)
        assert A==sum(factorial(h-2)//factorial(h-2-j) for j in range(h-1))
        for d in range(1,151):
            G=compile_graph(d,h)
            assert exact_cycles(G)==d,(d,h)
        for d in [10**k+i for k in (3,6,12,30,100,300) for i in (0,1,123)]:
            pieces,r=plan(d,h)
            assert sum(p*A**q+binary_params(p)+q*D for p,q in pieces)+r==d
            assert all(p>=1 and q>=1 for p,q in pieces)
        print("PASS h=",h, "A=",A,"D=",D)
if __name__=="__main__":run()
