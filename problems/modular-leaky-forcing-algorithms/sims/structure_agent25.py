#!/usr/bin/env python3
"""Finite diagnostics for exact cycle formula, forest factorization,
complement-girth class and all-leak nonunimodality.
"""
from collections import Counter
from math import comb,gcd
import random
from tree_dp_agent25 import beta_table,subset_minima,exact_type_poly,poly_mul


def choose(n,k):return comb(n,k) if 0<=k<=n else 0


def cycle_formula(m,t,l):
    g=gcd(m,2); h=(m+1)//2; N=m*t
    if l>=2*t:return {N:1},{N:1}
    if m%2==0 or l<2*t-2:
        q=[choose(m//g,k)*t**k for k in range(m//g)]
        Q=[1]
        for _ in range(g):Q=poly_mul(Q,q)
        return {N-k:a for k,a in enumerate(Q) if a},{N-(m-g):(m//g)**g*t**(m-g)}
    P={}
    for k in range(1,m+1):
        a=(choose(m,k)-m*choose(h-2,k-1))*t**(m-k)
        if a:P[m*(t-1)+k]=a
    M={m*(t-1)+2:m*t**(m-2)}
    if h>=5:
        assert m*choose(h-3,2)%3==0
        M[m*(t-1)+3]=m*choose(h-3,2)//3*t**(m-3)
    return P,M


def check_cycles():
    cnt=Counter()
    for m in range(5,15):
        adj=[[(i-1)%m,(i+1)%m] for i in range(m)];full=(1<<m)-1
        for t in range(2,6):
            N=m*t; b=subset_minima(beta_table(adj,[t]*m,[0]*m),N)
            for l in range(2*t+1):
                P=Counter();M=Counter()
                for S,c in enumerate(b):
                    if c<=l:continue
                    k=N-S.bit_count();w=t**S.bit_count();P[k]+=w
                    if all(b[S|1<<i]<=l for i in range(m) if not S>>i&1):M[k]+=w
                assert (dict(P),dict(M))==cycle_formula(m,t,l),(m,t,l,P,M,cycle_formula(m,t,l))
                cnt['cycle_cases']+=1;cnt['cycle_profiles']+=1<<m
    return cnt


def forest_poly(n,edges):
    F=[0]*(len(edges)+1)
    for S in range(1<<len(edges)):
        parent=list(range(n))
        def find(a):
            while parent[a]!=a:a=parent[a]
            return a
        ok=True
        for i,(u,v) in enumerate(edges):
            if S>>i&1:
                x,y=find(u),find(v)
                if x==y:ok=False;break
                parent[x]=y
        if ok:F[S.bit_count()]+=1
    while len(F)>1 and F[-1]==0:F.pop()
    return F


def check_forest():
    import networkx as nx
    cnt=Counter()
    for G in nx.graph_atlas_g():
        n=len(G);edges=list(G.edges())
        if not n or n+len(edges)>13:continue
        adj=[[] for _ in range(n+len(edges))]
        for j,(u,v) in enumerate(edges,n):
            adj[j]=[u,v];adj[u].append(j);adj[v].append(j)
        F=forest_poly(n,edges);C=[1]
        for A in nx.connected_components(G):C=poly_mul(C,[comb(len(A),i) for i in range(len(A))])
        Q=poly_mul(C,F);Q=[x*2**i for i,x in enumerate(Q)]
        assert Q==exact_type_poly(adj,[2]*len(adj),[0]*len(adj),0),(G.edges(),Q)
        cnt['incidence_cases']+=1;cnt['incidence_profiles']+=1<<len(adj)
    return cnt


def check_dense():
    import networkx as nx
    rng=random.Random(251225);cnt=Counter()
    for K in nx.graph_atlas_g():
        n=len(K)
        if not n or any(v for v in nx.triangles(K).values()):continue
        if any(len(set(K[u])&set(K[v]))>1 for u in K for v in K if u<v):continue
        H=nx.complement(K);adj=[list(H[v]) for v in H];w=[rng.randint(1,8) for v in H];s=[rng.randrange(2) for v in H]
        b=subset_minima(beta_table(adj,w,s),sum(w))
        assert all(c==0 for S,c in enumerate(b) if S.bit_count()>=5)
        cnt['dense_cases']+=1;cnt['dense_profiles']+=1<<n
    return cnt


def check_nonunimodal():
    adj=[[2,3,4,5],[2,3,4,5]]+[[0,1] for _ in range(4)]
    cnt=Counter()
    for l in range(31):
        c=l+2; A=16*c*c;w=[A,A]+[c]*4
        Q=exact_type_poly(adj,w,[1]*6,l)
        exp=[1,2*A+4*c,A*A+8*A*c+6*c*c,8*c**3+0,0]
        exp[3]=4*c**3+12*A*c*c;exp[4]=c**4+8*A*c**3
        assert Q==exp and Q[4]>Q[3] and Q[2]>Q[3],(l,Q,exp)
        cnt['nonunimodal_cases']+=1;cnt['nonunimodal_profiles']+=64
    return cnt


if __name__=='__main__':
    for f in (check_cycles,check_forest,check_dense,check_nonunimodal): print(f.__name__,dict(f()),'PASS',flush=True)
