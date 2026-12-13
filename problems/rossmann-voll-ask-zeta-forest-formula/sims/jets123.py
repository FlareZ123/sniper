"""Exact fourth-log-jet theorem diagnostics for simple graphs.
No floating point or symbolic approximation. All derivatives are integers.
"""
from itertools import combinations, product
from math import comb
import networkx as nx

def rank(g,b):
    n=len(g); par=list(range(n+1)); wt=0
    def find(x):
        while x!=par[x]:
            par[x]=par[par[x]]; x=par[x]
        return x
    for w,u,v in sorted([(b[u]+b[v],u,v) for u,v in g.edges]+[(b[u],u,n) for u in g],reverse=True):
        x,y=find(u),find(v)
        if x!=y: par[x]=y; wt+=w
    return wt-sum(b)

def count_C(g):
    p=c=m=0
    for u in combinations(g.nodes,4):
        h=g.subgraph(u); d=sorted(dict(h.degree()).values())
        if d==[1,1,2,2]: p+=1
        elif d==[2,2,2,2]: c+=1
        elif d==[1,1,1,1]: m+=1
    return 4*p+8*c+8*m

def derivatives(g,k):
    n=len(g); out=[1,0,0,0,0]
    for s in range(1,min(4,n)+1):
        for U in combinations(range(n),s):
            for heights in product(range(1,k+1),repeat=s):
                b=[0]*n
                for u,v in zip(U,heights): b[u]=v
                a=sum(heights)-s-rank(g,b)
                for j in range(s,5):
                    out[j]+=sum((-1)**(s-h)*comb(s,h)*(a+h)**j for h in range(s+1))
    return out

def conv(a,b):
    return [sum(a[i]*b[k-i] for i in range(k+1)) for k in range(len(a))]

def check(g,K=5):
    ds=[derivatives(g,k) for k in range(K+1)]
    H=[[0]+[ds[k][j]-ds[k-1][j] for k in range(1,K+1)] for j in range(1,5)]
    h1,h2,h3,h4=H; h11=conv(h1,h1); h111=conv(h11,h1); h1111=conv(h111,h1)
    J=[h1,[a-b for a,b in zip(h2,h11)],
       [a-3*b+2*c for a,b,c in zip(h3,conv(h1,h2),h111)],
       [a-4*b-3*c+12*d-6*e for a,b,c,d,e in zip(h4,conv(h1,h3),conv(h2,h2),conv(h11,h2),h1111)]]
    C=count_C(g)
    M=[0]*(K+1)
    for k in range(1,K+1):
        for j in range(1,5):
            v=ds[1][j]*k**(j-1)
            if j==4: v+=2*C*(k-k**3)
            assert J[j-1][k]==v,(g.edges,k,j,J[j-1][k],v)
        M[k]=J[3][k]-sum(M[d]*(k//d)**3 for d in range(1,k) if k%d==0)
        if k>1:
            q=k; mult=1; p=2
            while p*p<=q:
                if q%p==0:
                    mult*=1-p*p
                    while q%p==0: q//=p
                p+=1
            if q>1: mult*=1-q*q
            assert M[k]==2*C*k*mult,(g.edges,k,M[k],2*C*k*mult)
    return 4*K,K-1

def main():
    graphs=[g for g in nx.graph_atlas_g() if len(g)<=5]
    graphs += [nx.path_graph(n) for n in range(6,10)]
    graphs += [nx.cycle_graph(n) for n in range(6,10)]
    graphs += [nx.complete_graph(6),nx.complete_bipartite_graph(3,4),nx.star_graph(7),nx.disjoint_union(nx.path_graph(3),nx.path_graph(4))]
    jets=mom=0
    for g in graphs:
        a,b=check(g,6); jets+=a;mom+=b
    print(f'{len(graphs)} graphs; {jets} exact universal log-jet identities; {mom} exact Euler-moment identities PASS')
if __name__=='__main__':main()
