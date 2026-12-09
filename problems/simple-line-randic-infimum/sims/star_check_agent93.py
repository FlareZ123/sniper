from fractions import Fraction as F
from itertools import combinations
from collections import Counter
import networkx as nx
import random


def weights(t,s,d):
    tau=F(2,t+s)
    if s<t-1:return min(tau,F(1,d+1)),F(1)
    if d==s:return tau,F(1)
    if d<=2*t-1:return F(1,d+1),F(1)
    if 4*d<=t*(2*t-1):return F(2*t-1,2*t*d),F(1)
    return F(1,d),F(1,2)


def const(t,s,d,x,a):
    k=min(t,d);tau=F(2,t+s)
    return tau*((d+k*a)*x-1)-(d+k*a*a)*x*x/2+(t-k)*tau*tau/2


def scalar_check():
    count=0
    for t in range(3,41):
        for s in range(1,t):
            ds=list(range(s,3*t+1))+[max(s,t*(2*t-1)//4+j) for j in range(-2,3)]+[10*t*t,10**7]
            for d in ds:
                x,a=weights(t,s,d);C=const(t,s,d,x,a)
                assert x<=F(1,d) and (C==0 if d==s else C>0),(t,s,d,C)
                for D in (d,max(d,t),max(d,2*t-1),max(d,2*t),max(d,t*(2*t-1)//4+1),max(d,10*t*t),10**7):
                    y,b=weights(t,s,D)
                    assert F(1,D)>=(d-1+a+b)*x*y,(t,s,d,D,x,y,a,b)
                count+=1
    print('scalar parameter-degree cases',count)


def alpha_neighborhood(g,v):
    h=nx.complement(g.subgraph(g[v]));return max(map(len,nx.find_cliques(h)),default=0)


def check(g,t,s,critical=False):
    n=len(g);d=dict(g.degree());tau=F(2,t+s)
    k={v:min(t,d[v]) for v in g}
    xa={v:((F(1,d[v]+1),F(1)) if critical else weights(t,s,d[v])) for v in g}
    x={v:xa[v][0] for v in g};a={v:xa[v][1] for v in g}
    sv={v:sum((x[u] for u in g[v]),F(0)) for v in g}
    z={v:sv[v]+k[v]*(a[v]*x[v]-tau) for v in g}
    D={v:sum((x[u]**2 for u in g[v]),F(0))+2*sum((x[u]*x[w] for u,w in combinations(g[v],2) if g.has_edge(u,w)),F(0))-sv[v]**2/k[v] for v in g}
    C={v:const(t,s,d[v],x[v],a[v]) for v in g}
    c={frozenset([u,v]):len(set(g[u])&set(g[v])) for u,v in g.edges()}
    W={frozenset([u,v]):F(1,max(d[u],d[v]))-(c[frozenset([u,v])]+a[u]+a[v])*x[u]*x[v] for u,v in g.edges()}
    J=sum((F(1,max(d[u],d[v])) for u,v in g.edges()),F(0));S=J-F(2*s,(t+s)**2)*n
    assert S==sum(z[v]**2/(2*k[v])+D[v]/2+C[v] for v in g)+sum(W.values())
    assert all(v>=0 for v in D.values()) and all(v>=0 for v in W.values()) and S>0
    assert all(W[frozenset([u,v])]+x[u]*x[v]>=(min(d[u],d[v])-1-c[frozenset([u,v])])*x[u]*x[v] for u,v in g.edges())
    for v in g:
        if critical and t==3 and d[v]==4:
            assert z[v]**2/(2*t)+D[v]/2+sum(W[frozenset([u,v])] for u in g[v])/2>=F(2,175)
        else:assert C[v]>=0
    if n<=12:
        for v in g:
            if d[v]<t:continue
            for I in combinations(g[v],t):
                if any(g.has_edge(u,w) for u,w in combinations(I,2)):continue
                cover=[sum(z==u or g.has_edge(z,u) for u in I) for z in g[v]]
                assert min(cover)>=1
                assert sum(d[u] for u in I)-d[v]==sum(d[u]-1-c[frozenset([v,u])] for u in I)+sum(z-1 for z in cover)
                assert sum(min(F(1),F(d[u],d[v])) for u in I)>=1
    return S


def main():
    scalar_check();C=Counter()
    gs=[g for g in nx.graph_atlas_g() if len(g)>=2 and nx.is_connected(g)]
    rng=random.Random(930812)
    for i in range(120):
        n=rng.randrange(8,19);g=nx.gnp_random_graph(n,rng.uniform(.15,.85),seed=rng.randrange(10**9))
        if nx.is_connected(g):gs.append(g)
    for g in gs:
        amax=max(alpha_neighborhood(g,v) for v in g);delta=min(dict(g.degree()).values())
        for t in range(max(3,amax),max(3,amax)+3):
            for s in range(1,min(delta,t-1)+1):
                check(g,t,s);C['offdiag']+=1
            if delta>=t+1:
                check(g,t,t,True);C['critical_strict_delta']+=1
    print('graphs',len(gs),dict(C),'PASS exact fractions')

if __name__=='__main__':main()
