"""Diagnostics for positive-target stacking on block graphs with source-specific block costs.
Standard library; deterministic seed. Blocks are cliques glued in a tree at cutvertices.
"""
from functools import lru_cache
from fractions import Fraction as F
import random

class Graph:
    def __init__(self,blocks,cost):
        self.blocks=blocks;self.cost=cost;self.n=max(v for b in blocks for v in b)+1
        self.inc=[[] for _ in range(self.n)];self.adj=[[] for _ in range(self.n)]
        for B,vs in enumerate(blocks):
            for v in vs:
                self.inc[v].append(B)
                self.adj[v].extend((w,cost[B,v]) for w in vs if w!=v)
    def orient(self,r):
        order=[];children={}
        def visit(v,parent):
            ch=[(B,[w for w in self.blocks[B] if w!=v]) for B in self.inc[v] if B!=parent]
            children[v]=ch
            for B,ws in ch:
                for w in ws:visit(w,B)
            order.append(v)
        visit(r,None);assert len(order)==self.n
        return order,children
    def weights(self,r,D):
        order,ch=self.orient(r);w={r:1}
        for v in reversed(order):
            for B,ws in ch[v]:
                for a in ws:w[a]=w[v]*self.cost[B,v]
        return sum(D[v]*a for v,a in w.items())

def check(G,D,C,r):
    order,ch=G.orient(r); A={};bal={};subN={};sup={}
    for v in order:
        A[v]=D[v];bal[v]=C[v]-D[v];subN[v]=C[v];sup[v]=set([v]) if C[v] else set()
        for B,ws in ch[v]:
            q=G.cost[B,v];a=sum(A[w] for w in ws)
            A[v]+=q*a
            b=sum(bal[w]//G.cost[B,w] if bal[w]>=0 else bal[w] for w in ws)
            bal[v]+=b if b>=0 else q*b
            subN[v]+=sum(subN[w] for w in ws)
            for w in ws:sup[v]|=sup[w]
        assert bal[v]+A[v]>=0
    def phi(v,z,allowed):
        vals=[z] if v in allowed else [F(0)]
        for B,ws in ch[v]:
            a=sum(A[w] for w in ws);q=G.cost[B,v]
            X=max(z/q,z-(q-1)*a)
            for w in ws:
                if not sup[w]&allowed:continue
                k=G.cost[B,w]
                y=max(X,k*X-(k-1)*A[w]+k-1)
                vals.append(phi(w,y,allowed))
        return max(vals)
    for v in order:assert subN[v]<=phi(v,F(A[v]+bal[v]),sup[v])
    if sup[r]:
        W=max(G.weights(v,D) for v in sup[r])
        assert phi(r,F(A[r]-1),sup[r])==W-1
        if sum(C)>=W:assert bal[r]>=0
    return bal[r]>=0

def random_graph(rng,n):
    blocks=[];used=1
    while used<n:
        k=rng.randint(1,min(3,n-used));blocks.append([rng.randrange(used)]+list(range(used,used+k)));used+=k
    cost={(B,v):rng.randint(2,5) for B,vs in enumerate(blocks) for v in vs}
    return Graph(blocks,cost)

def literal(G,D):
    @lru_cache(None)
    def solve(C):
        if all(c>=d for c,d in zip(C,D)):return True
        if sum(C)<sum(D):return False
        for v in range(G.n):
            for w,q in G.adj[v]:
                if C[v]>=q:
                    p=list(C);p[v]-=q;p[w]+=1
                    if solve(tuple(p)):return True
        return False
    return solve

def main():
    rng=random.Random(274827);lit=0;env=0;threshold=0
    for n in range(2,7):
        for j in range(20):
            G=random_graph(rng,n);D=tuple(rng.randint(1,3) for _ in range(n));solve=literal(G,D)
            for _ in range(100):
                C=tuple(rng.randint(0,5) for _ in range(n));ans=solve(C);lit+=1
                for r in range(n):assert check(G,D,C,r)==ans;env+=1
            for _ in range(10):
                A=[v for v in range(n) if rng.random()<.5] or [rng.randrange(n)]
                W=max(G.weights(v,D) for v in A)
                C=[0]*n
                for v in A:C[v]=1
                cuts=sorted([0,W-len(A)]+[rng.randint(0,W-len(A)) for _ in range(len(A)-1)])
                for i,v in enumerate(A):C[v]+=cuts[i+1]-cuts[i]
                assert sum(C)==W
                for r in range(n):assert check(G,D,C,r);threshold+=1
                s=max(A,key=lambda v:G.weights(v,D));C=[0]*n;C[s]=W-1
                for r in range(n):assert not check(G,D,C,r);threshold+=1
    print(lit,'literal configuration checks;',env,'root/envelope checks;',threshold,'exact threshold/witness checks PASS')
if __name__=='__main__':main()
