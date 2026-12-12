"""Exact Bernstein-positive gap check, all simple unlabeled graphs <=7 vertices.
Requires networkx (graph_atlas_g). No floating-point arithmetic.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from math import comb, factorial, prod
import networkx as nx

@lru_cache(None)
def partitions(mask):
    if not mask:
        return ((),)
    a=mask & -mask; rem=mask^a; sub=rem; ret=[]
    while True:
        b=sub|a
        ret.extend((b,)+p for p in partitions(mask^b))
        if sub==0: break
        sub=(sub-1)&rem
    return tuple(ret)

def profiles(g):
    n=len(g); N=1<<n
    adj=[sum(1<<j for j in g[i]) for i in range(n)]
    ind=[True]*N; z=[None]*N; z[0]=[1]; ome=[0]*N
    for s in range(1,N):
        a=s&-s; i=a.bit_length()-1
        ind[s]=ind[s^a] and not (adj[i]&s)
        r=[0]*(s.bit_count()+1); sub=s^a
        while True:
            b=sub|a
            if ind[b]:
                for k,v in enumerate(z[s^b]): r[k+1]+=v
            if not sub: break
            sub=(sub-1)&(s^a)
        z[s]=r
        ome[s]=sum((-1)**(s.bit_count()-k)*factorial(k-1)*r[k]
                   for k in range(1,len(r)))
    assert all(o>=0 for o in ome)
    p=Counter()
    for part in partitions(N-1):
        v=prod(ome[b] for b in part)
        if v: p[tuple(sorted(b.bit_count() for b in part))]+=v
    return p

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def seq_for(g):
    n=len(g); a=defaultdict(lambda:[0]*(n+1))
    for profile,multiplicity in profiles(g).items():
        es=[[1]]
        for b in profile:
            es.append([0]); h=[1]*b
            for j in range(len(es)-1,0,-1):
                arr=mul(es[j-1],h)
                es[j]+=[0]*max(0,len(arr)-len(es[j]))
                for i,c in enumerate(arr): es[j][i]+=c
        for j,cs in enumerate(es):
            for i,c in enumerate(cs): a[n-len(profile)+j,j][i]+=multiplicity*c
    return [[a[j,k] for k in range(j+1)] for j in range(n+1)]

def gap(seq,j,k):
    c=[0]*(2*len(seq[0][0])-1)
    for t in range(k+1):
        if t<=j and k-t<=j:
            for i,v in enumerate(mul(seq[j][t],seq[j][k-t])): c[i]+=j*v
        if t<=j-1 and k-t<=j+1:
            for i,v in enumerate(mul(seq[j-1][t],seq[j+1][k-t])): c[i]-=(j+1)*v
    while len(c)>1 and c[-1]==0: c.pop()
    return c

def bernstein_clear(c):
    # (1+t)^d g(t/(1+t)); coefficient of t^k is the following integer.
    d=len(c)-1
    return [sum(c[i]*comb(d-i,k-i) for i in range(k+1)) for k in range(d+1)]

def main():
    graphs=Counter(); checks=Counter(); degree=0
    for idx,g in enumerate(nx.graph_atlas_g()):
        n=len(g); graphs[n]+=1
        seq=seq_for(g)
        for j in range(1,n):
            for k in range(2*j+1):
                c=gap(seq,j,k); degree=max(degree,len(c)-1)
                assert min(bernstein_clear(c))>=0, (idx,j,k,c)
                checks[n]+=1
    print('networkx',nx.__version__)
    print('graphs',sorted(graphs.items()),'total',sum(graphs.values()))
    print('gap coefficient polynomials',sorted(checks.items()),'total',sum(checks.values()))
    print('maximum degree',degree)
if __name__=='__main__': main()
