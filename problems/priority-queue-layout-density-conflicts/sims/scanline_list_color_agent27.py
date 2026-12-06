#!/usr/bin/env python3
"""Exact scanline-triangulation List-k coloring of mixed grounded Ls.
Distinct projected endpoints, arbitrary orientations/heights. Standard library.
The literal actual intersection model includes horizontal-horizontal contacts at
identical heights. See proof for endpoint tie perturbation.
"""
from itertools import combinations, product
from random import Random
from collections import Counter

class Model:
    def __init__(self,I,h,side,k):
        n=len(I); self.n=n; self.I=I; self.h=h; self.side=side;self.k=k
        assert sorted(x for lr in I for x in lr)==list(range(1,2*n+1))
        assert all(l<r for l,r in I)
        assert all(0<=x<n for x in h)
        self.G=[set() for _ in I];self.O=[set() for _ in I]
        for u,v in combinations(range(n),2):
            a,b=I[u];c,d=I[v];xu=I[u][side[u]];xv=I[v][side[v]]
            if a<c<b<d or c<a<d<b:self.O[u].add(v);self.O[v].add(u)
            if ((a<xv<b and h[u]<=h[v]) or (c<xu<d and h[v]<=h[u])
                or (h[u]==h[v] and max(a,c)<min(b,d))):
                self.G[u].add(v);self.G[v].add(u)
        self.A=list(product(range(n+1),repeat=k));self.idx={a:i for i,a in enumerate(self.A)}
        self.inf=(n,)*k;self.M=len(self.A);self.zeros=bytes(self.M);self.ones=bytes([1])*self.M
        self.minmaps={};self.boundmasks={};self.calls=0
        self.build()

    def inside(self,v,a,b):return a<self.I[v][0]<=b and a<self.I[v][1]<=b
    def boundary(self,a,b):return tuple(v for v,(l,r) in enumerate(self.I) if (a<l<=b)!=(a<r<=b))
    def contain(self,v,a,b):return self.I[v][0]<=a and self.I[v][1]>b

    def build(self):
        n=self.n;N=2*n
        # Number of entire intervals in each endpoint arc (a,b].
        J=[[0]*(N+1) for _ in range(N+1)]
        ends={r:l for l,r in self.I}
        for a in range(N+1):
            for b in range(a+1,N+1):J[a][b]=J[a][b-1]+int(ends.get(b,-1)>a)
        W=[[0]*(N+1) for _ in range(N+1)];S={}
        for a in range(N):W[a][a+1]=1
        for length in range(2,N+1):
            for a in range(N+1-length):
                b=a+length
                value,c=min((max(W[a][c],W[c][b],b-a-J[a][b]-J[a][c]-J[c][b]),c) for c in range(a+1,b))
                W[a][b]=value;S[a,b]=c
        self.width=W[0][N];self.root=self.node(0,N,S)

    def node(self,a,b,S):
        B=self.boundary(a,b)
        if b-a<=1:return a,b,B,None
        c=S[a,b];L=self.node(a,c,S);R=self.node(c,b,S)
        T=tuple(sorted(set(B)|set(L[2])|set(R[2])))
        D=tuple(v for v in T if v not in B)
        assert all(self.inside(v,a,b) for v in D)
        assert len(T)<=self.width
        assert set(B)<=set(T) and set(L[2])<=set(T) and set(R[2])<=set(T)
        return a,b,B,(c,T,D,L,R)

    def maps(self,mu):
        if mu not in self.minmaps:self.minmaps[mu]=tuple(self.idx[tuple(min(a,c) for a,c in zip(x,mu))] for x in self.A)
        return self.minmaps[mu]
    def boundmask(self,mu):
        # Every internal chord of given color must be strictly lower than the
        # outside-containing bound (closed contact), hence max internal < alpha.
        if mu not in self.boundmasks:self.boundmasks[mu]=bytes(all(a>c for a,c in zip(x,mu)) for x in self.A)
        return self.boundmasks[mu]

    def mincont(self,f,a,b):
        mu=list(self.inf)
        for v,c in f.items():
            if self.contain(v,a,b):mu[c]=min(mu[c],self.h[v])
        return tuple(mu)
    def proper(self,f,L):
        return all(L[v]&(1<<c) for v,c in f.items()) and all(f[u]!=f[v] or v not in self.G[u] for u,v in combinations(f,2))

    def solve_node(self,node,L):
        self.calls+=1
        a,b,B,data=node;out={}
        if data is None:
            for vals in product(range(self.k),repeat=len(B)):
                if self.proper(dict(zip(B,vals)),L):out[vals]=self.ones
            return out
        c,T,D,X,Y=data;left=self.solve_node(X,L);right=self.solve_node(Y,L)
        for vals in product(range(self.k),repeat=len(T)):
            f=dict(zip(T,vals))
            if not self.proper(f,L):continue
            lx=left.get(tuple(f[v] for v in X[2]));ry=right.get(tuple(f[v] for v in Y[2]))
            if lx is None or ry is None:continue
            key=tuple(f[v] for v in B)
            tab=out.setdefault(key,bytearray(self.M))
            mu=self.mincont(f,a,c);nu=self.mincont(f,c,b)
            bound=[-1]*self.k
            for v in D:bound[f[v]]=max(bound[f[v]],self.h[v])
            mask=self.boundmask(tuple(bound));lm=self.maps(mu);rm=self.maps(nu)
            for i,ok in enumerate(mask):
                if ok and lx[lm[i]] and ry[rm[i]]:tab[i]=1
        return {key:bytes(tab) for key,tab in out.items() if any(tab)}

    def solve(self,L,all_alpha=False):
        tab=self.solve_node(self.root,L).get((),self.zeros)
        return tab if all_alpha else tab[self.idx[self.inf]]

    def count_node(self,node,L,probes):
        a,b,B,data=node;out={}
        if data is None:
            return {vals:(1,)*self.M for vals in product(range(self.k),repeat=len(B))
                    if self.proper(dict(zip(B,vals)),L)}
        c,T,D,X,Y=data;left=self.count_node(X,L,probes);right=self.count_node(Y,L,probes)
        for vals in product(range(self.k),repeat=len(T)):
            f=dict(zip(T,vals))
            if not self.proper(f,L):continue
            lx=left.get(tuple(f[v] for v in X[2]));ry=right.get(tuple(f[v] for v in Y[2]))
            if lx is None or ry is None:continue
            key=tuple(f[v] for v in B);tab=out.setdefault(key,[0]*self.M)
            mu=self.mincont(f,a,c);nu=self.mincont(f,c,b)
            bound=[-1]*self.k
            for v in D:bound[f[v]]=max(bound[f[v]],self.h[v])
            mask=self.boundmask(tuple(bound));lm=self.maps(mu);rm=self.maps(nu)
            # At the split gap, only triangle chords plus inherited bounds can
            # be active. A probe predicate on their color-minima is evaluated.
            prob=probes.get(c)
            if prob is not None:
                rho=list(self.inf)
                for v,col in f.items():
                    l,r=self.I[v]
                    if l<=c<r:rho[col]=min(rho[col],self.h[v])
                pm=self.maps(tuple(rho))
            for i,ok in enumerate(mask):
                if ok and (prob is None or prob[pm[i]]):tab[i]+=lx[lm[i]]*ry[rm[i]]
        return {key:tuple(tab) for key,tab in out.items() if any(tab)}

    def count(self,L,probes=None):
        probes=probes or {}
        tab=self.count_node(self.root,L,probes).get((),(0,)*self.M)
        return tuple(v if all(probes[p][i] for p in (0,2*self.n) if p in probes) else 0 for i,v in enumerate(tab))

    def brute(self,L,all_alpha=False,probes=None,count=False):
        out=[0]*(self.M if all_alpha else 1);f={};A=self.A if all_alpha else [self.inf];probes=probes or {}
        def visit(j):
            if j==self.n:
                m=[-1]*self.k
                for v,c in f.items():m[c]=max(m[c],self.h[v])
                P=[]
                for p,t in probes.items():
                    rho=list(self.inf)
                    for v,c in f.items():
                        l,r=self.I[v]
                        if l<=p<r:rho[c]=min(rho[c],self.h[v])
                    P.append((t,self.maps(tuple(rho))))
                for i,a in enumerate(A):
                    if all(x>y for x,y in zip(a,m)) and all(t[pm[self.idx[a]]] for t,pm in P):
                        if count:out[i]+=1
                        else:out[i]=1
                return not count and all(out)
            for c in range(self.k):
                if L[j]&(1<<c) and all(f.get(v,-1)!=c for v in self.G[j]):
                    f[j]=c
                    if visit(j+1):del f[j];return True
                    del f[j]
            return False
        visit(0)
        if count:return tuple(out) if all_alpha else out[0]
        return bytes(out) if all_alpha else out[0]


def perturb(I,h,s):
    """Closed endpoints -> distinct rank endpoints; preserve literal L graph."""
    keys=[]
    for i,(l,r) in enumerate(I):
        assert l<r
        keys.append(((l,0,int(s[i]==0),h[i] if s[i]==0 else 0,i),i,0))
        keys.append(((r,1,int(s[i]==0),-h[i] if s[i]==1 else 0,i),i,1))
    out=[[0,0] for _ in I]
    for rank,(_,i,j) in enumerate(sorted(keys),1):out[i][j]=rank
    return [tuple(x) for x in out]

def closed_edges(I,h,s):
    E=set()
    for u,v in combinations(range(len(I)),2):
        a,b=I[u];c,d=I[v];xu=I[u][s[u]];xv=I[v][s[v]]
        if (xu==xv or (a<=xv<=b and h[u]<=h[v]) or (c<=xu<=d and h[v]<=h[u])
             or (h[u]==h[v] and max(a,c)<=min(b,d))):E.add((u,v))
    return E

def main():
    rng=Random(270408);stats=Counter()
    for _ in range(1600):
        n=rng.randrange(1,20);I=[tuple(sorted(rng.sample(range(8),2))) for i in range(n)]
        h=[rng.randrange(n) for i in range(n)];s=[rng.randrange(2) for i in range(n)]
        J=perturb(I,h,s);E=closed_edges(I,h,s);F=closed_edges(J,h,s)
        assert E==F,(I,h,s,E^F)
        stats['tie_graphs']+=1;stats['tie_pairs']+=n*(n-1)//2
    for _ in range(400):
        n=rng.randrange(1,9);k=rng.choice((2,3,3,4));p=list(range(1,2*n+1));rng.shuffle(p)
        I=[tuple(sorted(p[2*i:2*i+2])) for i in range(n)];h=[rng.randrange(n) for i in range(n)];s=[rng.randrange(2) for i in range(n)]
        m=Model(I,h,s,k);L={v:rng.randrange(1,1<<k) for v in range(n)}
        A=m.solve(L,True);B=m.brute(L,True);assert A==B,(I,h,s,L)
        stats['full_tables']+=1;stats['threshold_entries']+=m.M;stats['width_max']=max(stats['width_max'],m.width)
    for _ in range(250):
        n=rng.randrange(1,13);p=list(range(1,2*n+1));rng.shuffle(p)
        I=[tuple(sorted(p[2*i:2*i+2])) for i in range(n)];h=[rng.randrange(n) for i in range(n)];s=[rng.randrange(2) for i in range(n)]
        m=Model(I,h,s,3);L={v:rng.randrange(1,8) for v in range(n)}
        assert m.solve(L)==m.brute(L)
        stats['decisions']+=1;stats['triangles']+=m.calls
    for _ in range(150):
        n=rng.randrange(1,8);k=rng.choice((2,3,3,4));p=list(range(1,2*n+1));rng.shuffle(p)
        I=[tuple(sorted(p[2*i:2*i+2])) for i in range(n)];h=[rng.randrange(n) for i in range(n)];s=[rng.randrange(2) for i in range(n)]
        m=Model(I,h,s,k);L={v:rng.randrange(1,1<<k) for v in range(n)}
        probes={rng.randrange(2*n+1):bytes(rng.randrange(2) for _ in range(m.M)) for j in range(rng.randrange(4))}
        A=m.count(L,probes);B=m.brute(L,True,probes,True);assert A==B,(I,h,s,L)
        stats['count_tables']+=1;stats['count_entries']+=m.M
    for q in range(1,8):
        n=3*q;I=[(i+1,2*n-i) for i in range(n)];h=[(i//q)*q+(q-1-i%q) for i in range(n)]
        m=Model(I,h,[0]*n,3)
        assert m.width==1 and all(len(g)==2*q for g in m.G) and m.solve(dict.fromkeys(range(n),7))
        stats['dense_laminar']+=1
    print(dict(sorted(stats.items())))
if __name__=='__main__':main()
