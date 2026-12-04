#!/usr/bin/env python3
"""Exact uniform facet diagnostic; requires networkx. No floating-point ranks."""
from itertools import product, combinations
from math import gcd
import networkx as nx
import argparse

class AffineRank:
    def __init__(self,n):
        self.n=n; self.origin=None; self.basis={}
    def add(self,x):
        if self.origin is None: self.origin=x; return
        if len(self.basis)==self.n-1: return
        z=[a-b for a,b in zip(x,self.origin)]
        for p,b in sorted(self.basis.items()):
            if z[p]:
                a,c=b[p],z[p]
                z=[a*i-c*j for i,j in zip(z,b)]
                g=0
                for i in z: g=gcd(g,i)
                if g>1: z=[i//g for i in z]
        if any(z): self.basis[next(i for i,x in enumerate(z) if x)]=z
    def rank(self): return -1 if self.origin is None else len(self.basis)

def expected(G,v,S,u,k):
    S=set(S); s=len(S); r=k-u
    if r==s*u: return s==1
    assert 0<=r<s*u
    N={w:set(G[w]) for w in G}; D={i:len(S&N[i]) for i in S}
    if u*max(D.values())+2*u-1>k or (r==0 and s>1): return False
    for w in N[v]-S:
        I=S&N[w]
        if any(u*D[i]+2*u>k for i in I): return False
        if u==1 and len(I)>r: return False
    W=set(G)-N[v]-{v}; U={i for i in S if D[i]==s-1}
    if u>=2: return all(len(U&N[w])<=s*u-r for w in W)
    if r==0: return True
    if r==1: return all(not S<=N[w] for w in W)
    if s>=r+2: return True
    assert s==r+1
    if any(len(U&N[w])>=2 for w in W): return False
    H=nx.complement(G.subgraph(S))
    if r%2 and all(H.degree(i)==1 for i in H):
        return all(not S<=N[w] for w in W)
    return True

def verify(G,u,full):
    n=len(G); N=[tuple(G[v]) for v in range(n)]
    C=([(v,N[v]) for v in range(n) if N[v]] if full else
       [(v,S) for v in range(n) for t in range(1,len(N[v])+1)
        for S in combinations(N[v],t)])
    faces={(v,S,k):AffineRank(n) for v,S in C
           for k in range(u,u*(len(S)+1)+int(full))}
    points=0
    for x in product(range(u+1),repeat=n):
        threshold=max([u+sum(x[w] for w in N[v]) for v in range(n) if x[v]==u]+[u])
        for v,S in C:
            W=len(S)*u; mass=sum(x[w] for w in S)
            if mass==W:
                if x[v]==u-1: ks=range(max(u,threshold),u+W+int(full))
                else: ks=(u+W,) if full else ()
            elif x[v]==u: ks=(u+mass,)
            else: ks=()
            for k in ks:
                if k<threshold: continue
                assert mass+(W-k+u)*(x[v]-u+1)==W
                faces[v,S,k].add(x)
        points+=1
    for (v,S,k),F in faces.items():
        pred=expected(G,v,S,u,k); got=F.rank()==n-1
        if got!=pred: raise AssertionError((list(G.edges()),v,S,u,k,pred,F.rank(),n))
    return points,len(faces)

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-n',type=int,default=5)
    ap.add_argument('--max-u',type=int,default=3)
    ap.add_argument('--full',action='store_true')
    a=ap.parse_args()
    for u in range(1,a.max_u+1):
        gs=ps=fs=0
        for G in nx.graph_atlas_g():
            if not 0<len(G)<=a.max_n: continue
            p,f=verify(G,u,a.full);gs+=1;ps+=p;fs+=f
        print(f'u={u}: {gs} graph types, {ps} vectors, {fs} facet tests PASS',flush=True)
if __name__=='__main__': main()
