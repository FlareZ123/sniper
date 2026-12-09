"""Exact reciprocity checks and rank-two necessary order table."""
from fractions import Fraction as F
from random import Random
import networkx as nx
from weighted_core_agent49 import chain_rational


def heights(N,edges):
    g=nx.DiGraph();g.add_nodes_from(range(N));g.add_edges_from(edges)
    h=[0]*N
    for v in reversed(list(nx.topological_sort(g))):
        if g.out_degree(v): h[v]=1+max(h[z] for z in g.successors(v))
    if all(h[u]==h[v]+1 for u,v in edges):return h


def factor(n):
    i=2;out={}
    while i*i<=n:
        while n%i==0:out[i]=out.get(i,0)+1;n//=i
        i+=1
    if n>1:out[n]=1
    return out


def rank_two_minimum(q):
    """Necessary divisor of m for gcd(m,f)=1, graded, n=2."""
    fac={}
    for k in (q-1,q+1):
        for p,e in factor(k).items():
            v=2*e+1 if p!=2 or k==q-1 else 4*e+1
            fac[p]=max(v,fac.get(p,0))
    return __import__('math').prod(p**e for p,e in fac.items())


def test():
    rng=Random(49);nc=0;bad=0;strict=0
    for N in range(2,8):
        for T in nx.nonisomorphic_trees(N):
            es=list(T.edges())
            for i in range(1<<len(es)):
                edges=[(v,u) if i>>j&1 else (u,v) for j,(u,v) in enumerate(es)]
                h=heights(N,edges)
                if h is None:continue
                w=[rng.randrange(1,5) for _ in range(N)];m=sum(w);n=rng.randrange(2,5)
                d=[1]*N
                for u,v in edges:d[u]-=1
                c=sum((w[i]+m*(n-1)*d[i])*h[i] for i in range(N))
                t=F(rng.randrange(1,5),5)
                assert chain_rational(N,edges,n,w,1/t)==(-1)**(N+1)*t**c*chain_rational(N,edges,n,w,t)
                nc+=1
    for q in range(2,100):
        m=rank_two_minimum(q)
        rad=__import__('math').prod(factor(q*q-1))
        assert (4*m)%((q*q-1)**2*rad)==0
    print(f'PASS {nc} exact graded-tree reciprocal identities; 98 arithmetic divisibility checks')
    print('q -> necessary divisor for gcd(m,f)=1, n=2: ',[(q,rank_two_minimum(q)) for q in (2,3,4,5,7,8,9,11,13,16)])

if __name__=='__main__':test()
