#!/usr/bin/env python3
"""Exact checks for WOWII 290 and equality classification. Python 3, NetworkX."""
from random import Random
import networkx as nx

def first_zero(degrees):
    s=sorted(degrees,reverse=True);k=0
    while 0 not in s and s:
        d,*s=s
        assert 0<d<=len(s)
        s=sorted([x-1 if i<d else x for i,x in enumerate(s)],reverse=True)
        assert min(s,default=0)>=0
        k+=1
    return k

def gamma_t(g):
    n=len(g);ix={v:i for i,v in enumerate(g)}
    N=[sum(1<<ix[u] for u in g[v]) for v in g]
    full=(1<<n)-1;unions=[0]*(1<<n);t=n
    for s in range(1,1<<n):
        low=s&-s;v=low.bit_length()-1
        unions[s]=unions[s^low]|N[v]
        if unions[s]==full:t=min(t,s.bit_count())
    return t

def equality_condition(g,k,D):
    n=len(g);deg=dict(g.degree());M={v for v in g if deg[v]>=2}
    if D==2:
        return not all(x==2 for x in deg.values()) and n in (3,4,6,7,10)
    if k==1:
        S={v for v in M if any(deg[w]==1 for w in g[v])}
        Q=g.subgraph(M)
        R={v for v in M if any(Q.degree(w)==1 for w in Q[v])}
        return len(M)==D and M==S|R
    if D==3 and k==2:
        if n!=9 or not nx.is_tree(g) or list(deg.values()).count(3)!=1:return False
        center=next(v for v in g if deg[v]==3)
        return sorted(nx.shortest_path_length(g,center,v) for v in g if deg[v]==1)==[2,3,3]
    return False

def check(g):
    deg=dict(g.degree());D=max(deg.values());m=sum(x>=2 for x in deg.values())
    k=first_zero(deg.values());t=gamma_t(g)
    assert D>=2 and k>=1 and t<=k*D,(g.edges(),D,k,t)
    if D>=3:assert m<=k*D,(g.edges(),D,k,m)
    actual=(t==k*D);pred=equality_condition(g,k,D)
    assert actual==pred,(g.edges(),D,k,t,m,pred)
    return int(actual)

def main():
    rng=Random(2902026)
    groups={
      'atlas':(g for g in nx.graph_atlas_g() if len(g)>2 and nx.is_connected(g)),
      'trees':(g for n in range(3,13) for g in nx.nonisomorphic_trees(n)),
      'random':(nx.gnp_random_graph(n,p,seed=rng.randrange(1<<32)) for n in range(8,15) for p in (0.25,0.4,0.55,0.7,0.85) for _ in range(20)),
    }
    for key,gs in groups.items():
        total=eq=0
        for g in gs:
            if not nx.is_connected(g):continue
            eq+=check(g);total+=1
        print(key,total,eq,flush=True)
    print('PASS')
if __name__=='__main__':main()
