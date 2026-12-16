#!/usr/bin/env python3
"""Exact certificates for small generalized Kneser hitting/cut bounds.

No numerical optimization or third-party packages. Maximal shifted
2-intersecting families are enumerated as maximal cliques. A flow of
integer units certifies the rank-density inequality for every subideal.
"""
from collections import deque
from itertools import combinations
from math import comb


def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0


def bits(P):
    while P:
        x=P&-P
        yield x.bit_length()-1
        P-=x


def maximal_cliques(adj):
    """Bron-Kerbosch with pivoting; yields a bit mask for each maximal clique."""
    def rec(R,P,X):
        if not (P|X):
            yield R
            return
        p=max(bits(P|X),key=lambda p:(P&adj[p]).bit_count())
        for v in bits(P&~adj[p]):
            x=1<<v
            yield from rec(R|x,P&adj[v],X&adj[v])
            P^=x
            X|=x
    yield from rec(0,(1<<len(adj))-1,0)


class Flow:
    def __init__(self,n):
        self.g=[[] for _ in range(n)]
        self.original=[]
    def add(self,u,v,c):
        a=[v,c,len(self.g[v])]
        b=[u,0,len(self.g[u])]
        self.g[u].append(a)
        self.g[v].append(b)
        self.original.append((u,v,c,a))
    def run(self,s,t):
        total=0
        while True:
            par=[None]*len(self.g)
            par[s]=(s,-1)
            q=deque([s])
            while q and par[t] is None:
                u=q.popleft()
                for i,(v,c,rev) in enumerate(self.g[u]):
                    if c>0 and par[v] is None:
                        par[v]=(u,i)
                        q.append(v)
            if par[t] is None:break
            v=t;f=10**100
            while v!=s:
                u,i=par[v];f=min(f,self.g[u][i][1]);v=u
            v=t
            while v!=s:
                u,i=par[v];e=self.g[u][i]
                e[1]-=f;self.g[v][e[2]][1]+=f;v=u
            total+=f
        # Independently check the resulting integer feasible flow, not
        # max-flow optimality or a floating objective.
        bal=[0]*len(self.g)
        for u,v,c,e in self.original:
            f=c-e[1]
            assert 0<=f<=c
            bal[u]-=f;bal[v]+=f
        assert bal[s]==-total and bal[t]==total
        assert all(x==0 for i,x in enumerate(bal) if i not in (s,t))
        return total


def rank_density(n,k):
    """Certify B*|I| <= alpha*d(I) for every shifted 2-intersecting I.

    Here d(I) counts the I-sets containing 1 and contained in [2*k-1],
    and B=binom(2*k-3,k-2) is the half dimension of the wedge space.
    """
    V=list(combinations(range(1,n+1),k))
    masks=[sum(1<<i for i in a) for a in V]
    N=len(V)
    ideals=[sum(1<<j for j,b in enumerate(V) if all(x<=y for x,y in zip(b,a))) for a in V]
    conflicts=[sum(1<<j for j,b in enumerate(masks) if (a&b).bit_count()<2) for a in masks]
    bad=[]
    for I in ideals:
        R=0
        for i in bits(I):R|=conflicts[i]
        bad.append(R)
    valid=[i for i in range(N) if not (ideals[i]&bad[i])]
    W=[V[i] for i in valid];idx={a:i for i,a in enumerate(W)};m=len(W)
    adj=[sum(1<<j for j,l in enumerate(valid) if i!=l and not (ideals[i]&bad[l])) for i in valid]
    assert all((adj[i]>>j&1)==(adj[j]>>i&1) for i in range(m) for j in range(m))
    D=sum(1<<i for i,a in enumerate(W) if a[0]==1 and a[-1]<=2*k-1)
    B=C(2*k-3,k-2);alpha=C(n-2,k-2)
    assert alpha>=B
    down=[]
    for a in W:
        lower=[]
        for x in a:
            if x>1 and x-1 not in a:
                lower.append(idx[tuple(sorted((set(a)-{x})|{x-1}))])
        down.append(lower)
    count=0;totalflow=0
    for R in maximal_cliques(adj):
        count+=1
        s=m;t=m+1;F=Flow(m+2);target=0
        for i in bits(R):
            if D>>i&1:
                F.add(i,t,alpha-B)
            else:
                F.add(s,i,B);target+=B
            for j in down[i]:
                assert R>>j&1
                F.add(i,j,N*B+1)
        got=F.run(s,t)
        assert got==target,('unsaturated',n,k,count,got,target)
        totalflow+=got
    print('rank density PASS',n,k,'valid',m,'maximal',count,'flow',totalflow,flush=True)
    return count


def eigenvalue(n,k,j):
    # Inclusion filtration: finite difference of counts of neighbors
    # containing a fixed j-set at overlap u with the current vertex.
    return sum((-1)**(j-u)*C(j,u)*sum(C(k-u,s-u)*C(n-k-j+u,k-j-(s-u)) for s in range(u,2)) for u in range(j+1))


def cuts(n,k,q):
    N=C(n,k);alpha=C(n-2,k-2);ev=[eigenvalue(n,k,j) for j in range(k+1)]
    gap=ev[0]-max(ev[1:]);M=N-alpha
    assert 2<=q<=N//2
    if q==2:
        assert 2*ev[0]-2>=M
        assert gap*3*(N-3)>=N*M
    else:
        assert gap*q*(N-q)>=N*M
        assert alpha >= (q-1)*C(2*k-3,k-2)
    print('cuts PASS',n,k,q,'N',N,'alpha',alpha,'eigenvalues',ev,flush=True)


if __name__=='__main__':
    for n,k,q in ((9,4,3),(12,5,4),(13,5,3),(14,5,3),(15,5,3)):
        count=rank_density(n,k)
        assert count==(6 if k==4 else 72)
        cuts(n,k,q)
    cuts(10,4,2);cuts(16,5,2)
    for n,k in ((11,4),(17,5)):
        assert 2*eigenvalue(n,k,0)>C(n,k)
        print('degree majority PASS',n,k,flush=True)
