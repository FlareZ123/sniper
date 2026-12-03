"""Exact core generating functions for induced-minimal forest zero forcing.
Requires Python 3 and NetworkX. See forest-obstruction-structure-agent39.md.
"""
from collections import Counter
from functools import lru_cache
from itertools import permutations, product
from math import comb
import argparse
import networkx as nx


def partitions(n,lo=1):
    if n==0:
        yield ()
    for i in range(lo,n+1):
        for p in partitions(n-i,i):
            yield (i,)+p


def multiset_orders(values):
    counts=Counter(values)
    def rec(prefix):
        if len(prefix)==len(values):
            yield tuple(prefix);return
        for k in sorted(counts):
            if counts[k]:
                counts[k]-=1
                yield from rec(prefix+[k])
                counts[k]+=1
    yield from rec([])


def canonical(T,hub_labels=None):
    """Colored vertex and edge AHU code; no graph isomorphism oracle."""
    labels=hub_labels or {}
    def root(u,p):
        cs=sorted(T[u][v]['s']+root(v,u) for v in T[u] if v!=p)
        return '('+labels.get(u,T.nodes[u]['c'])+''.join(cs)+')'
    return min(root(u,None) for u in nx.center(T))


def cores(h,m):
    """Connected decorated cores with h hubs and m path-interior vertices."""
    if h==m==0:return {}
    seen={}
    for parts in partitions(m):
        for c in range(max(h,1)):
            # quotient type -1 = H; 0 = two-vertex connector; k>0 = path with k M's
            types=(-1,)*h+(0,)*c+parts
            n=len(types)
            if not n:continue
            for Q in ([nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)):
                for order in multiset_orders(types):
                    if any(order[u]==0 and (Q.degree(u)<2 or any(order[v]!=-1 for v in Q[u])) for u in Q):continue
                    base=nx.Graph(); blocks={};i=0
                    for u,k in enumerate(order):
                        colors=['H'] if k==-1 else ['L']+['M']*k+['L']
                        block=list(range(i,i+len(colors)));i+=len(colors);blocks[u]=block
                        base.add_nodes_from((v,{'c':s}) for v,s in zip(block,colors))
                        base.add_edges_from((a,b,{'s':'0'}) for a,b in zip(block,block[1:]))
                    opts=[]
                    for u,v in Q.edges:
                        U=blocks[u];V=blocks[v]
                        if order[u]!=-1 and order[v]!=-1:
                            U=U[1:-1];V=V[1:-1]
                        opts.append(list(product(U,V)))
                    for links in product(*opts):
                        T=base.copy();T.add_edges_from((a,b,{'s':'1'}) for a,b in links)
                        code=canonical(T)
                        if code not in seen:seen[code]=T
    return seen


def cycle_lengths(p):
    todo=set(range(len(p)));out=[]
    while todo:
        v=min(todo);u=v;k=0
        while u in todo:
            todo.remove(u);k+=1;u=p[u]
        out.append(k)
    return tuple(sorted(out))


def orbit_counts(T,tmax):
    H=[v for v in T if T.nodes[v]['c']=='H']
    M=sum(T.nodes[v]['c']=='M' for v in T)
    L=len(T)-len(H)-M
    t0=M+L//2+2*len(H)
    minimum=sum(max(0,3-sum(T.nodes[v]['c']=='L' for v in T[u])) for u in H)
    shift=t0+minimum
    out=[0]*(tmax+1)
    if shift>tmax:return out
    ref=canonical(T,{v:f'H{i}:' for i,v in enumerate(H)})
    count=0
    for p in permutations(range(len(H))):
        if canonical(T,{v:f'H{p[i]}:' for i,v in enumerate(H)})!=ref:continue
        count+=1
        coeff=[0]*(tmax-shift+1);coeff[0]=1
        for length in cycle_lengths(p):
            for i in range(length,len(coeff)):coeff[i]+=coeff[i-length]
        for i,k in enumerate(coeff):out[i+shift]+=k
    assert count and all(k%count==0 for k in out)
    return [k//count for k in out]


def table(dmax,tmax):
    C=[[0]*(tmax+1) for _ in range(dmax+1)]
    C[0][1]=1
    for d in range(1,dmax+1):
        for h in range(d//3+1):
            m=d-3*h;K=cores(h,m)
            for T in K.values():
                for i,k in enumerate(orbit_counts(T,tmax)):C[d][i]+=k
            print('cores',d,h,m,len(K),flush=True)
    F=[[0]*(tmax+1) for _ in range(dmax+1)]
    F[0]=[1]*(tmax+1) # arbitrary K2 components
    for d in range(1,dmax+1):
        for t in range(1,tmax+1):
            k=C[d][t]
            if not k:continue
            for D in range(dmax,d-1,-1):
                for T in range(tmax,t-1,-1):
                    for j in range(1,min(D//d,T//t)+1):
                        F[D][T]+=comb(k+j-1,j)*F[D-j*d][T-j*t]
    return C,F


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--defect',type=int,default=8);ap.add_argument('--tmax',type=int,default=40);args=ap.parse_args()
    C,F=table(args.defect,args.tmax)
    for d in range(args.defect+1):
        print('d',d,'tree',C[d]);print('d',d,'forest',F[d])
