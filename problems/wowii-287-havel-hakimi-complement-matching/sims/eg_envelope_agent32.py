"""Deterministic diagnostic for the all-graph HH envelope; no proof dependency."""
from itertools import combinations_with_replacement
import random
import networkx as nx

def slacks(a):
    a=sorted((x for x in a if x>0),reverse=True)
    p=0;out=[]
    for t,x in enumerate(a,1):
        p+=x
        out.append(t*(t-1)+sum(min(t,y) for y in a[t:])-p)
    return out

def step(a):
    a=sorted((x for x in a if x>0),reverse=True)
    if not a or len(a)<a[0]+2:return None
    D=a[0]+1
    return sorted((x-(i<D) for i,x in enumerate(a[1:])),reverse=True)

def check(a):
    A=slacks(a);s=min(A,default=0)
    b=step(a);k=1
    while b is not None:
        B=slacks(b);t=min(B,default=0)
        assert s<=t+3,(a,b,A,B)
        if s==t+3 and sum(x>=2 for x in a)>=2:
            assert s in A[2:],(a,b,A,B)
        a,b=b,step(b);A,s=B,t;k+=1
    assert s<=0
    return k

def gamma(g):
    n=len(g);masks=[sum(1<<j for j in g[i]) for i in range(n)];full=(1<<n)-1
    forced=0
    for m in masks:
        if m.bit_count()==1:forced|=m
    dom=0
    for i in range(n):
        if forced>>i&1:dom|=masks[i]
    best=n;seen={}
    def rec(d,c):
        nonlocal best
        if c>=best:return
        if d==full:best=c;return
        if seen.get(d,n)<=c:return
        seen[d]=c
        m=min((masks[i] for i in range(n) if not d>>i&1),key=int.bit_count)
        while m:
            x=m&-m;m-=x;rec(d|masks[x.bit_length()-1],c+1)
    rec(dom,forced.bit_count());return best

def check_graph(g):
    n=len(g);a=sorted((d-1 for _,d in g.degree()),reverse=True);k=check(a)
    ga=gamma(g);nu=len(nx.max_weight_matching(nx.complement(g),maxcardinality=True))
    assert ga-nu<=max(1,(3*(k-1)+1)//2),(n,a,k,ga,nu)
    if sum(x>0 for x in a)>=2:
        assert all(2*ga-n<=v+(i<2) for i,v in enumerate(slacks(a))),(n,a,k,ga)
    if k>=2 and sum(x>=2 for x in a)>=2:
        assert 2*ga-n<=3*(k-1),(n,a,k,ga)

if __name__=='__main__':
    count=0
    for m in range(1,13):
        for a in combinations_with_replacement(range(1,10),m):
            check(a);count+=1
    print('positive excess profiles',count,'PASS',flush=True)
    rng=random.Random(28720261204);count=0
    for _ in range(30000):
        n=rng.randrange(3,80)
        a=[rng.randrange(0,rng.randrange(1,n)) for _ in range(n)]
        check(a);count+=1
    print('random excess profiles',count,'PASS',flush=True)
    count=0
    for g in nx.graph_atlas_g():
        if len(g)>=3 and nx.is_connected(g):check_graph(g);count+=1
    print('atlas graphs',count,'PASS',flush=True)
    count=0
    for _ in range(1000):
        n=rng.randrange(8,31);p=rng.uniform(.01,.7)
        g=nx.gnp_random_graph(n,p,seed=rng.randrange(1<<30))
        c=list(nx.connected_components(g))
        for i in range(1,len(c)):g.add_edge(rng.choice(tuple(c[i])),rng.choice(tuple(c[rng.randrange(i)])))
        check_graph(g);count+=1
    print('random connected graphs',count,'PASS',flush=True)
