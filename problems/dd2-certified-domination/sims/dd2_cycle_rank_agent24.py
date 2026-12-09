#!/usr/bin/env python3
"""Exact subset certificates for DD2 cyclic-rank gap frontier."""
import random
from itertools import combinations
import networkx as nx

def values(G):
    n=len(G); V=list(G); idx={v:i for i,v in enumerate(V)}
    nei=[sum(1<<idx[w] for w in G[v]) for v in V]
    L=[i for i in range(n) if nei[i].bit_count()==1]
    S={nei[i].bit_length()-1 for i in L}
    R=set(range(n))-set(L)-S
    Rmask=sum(1<<i for i in R)
    W={i for i in S if sum(bool(nei[i]&(1<<j)) for j in L)==1}
    dd2=all(nei[i]&Rmask for i in W)
    U=Rmask
    for i in S: U &= ~nei[i]
    g=n; c=n
    for k in range(len(R)+1):
        if len(S)+k>max(g,c): break
        for T in combinations(R,k):
            X=sum(1<<i for i in T)
            if any(not (X&(nei[j]|(1<<j))) for j in R if U&(1<<j)): continue
            g=min(g,len(S)+k)
            p=sum(((nei[i]&Rmask)&~X)==0 for i in W)
            c=min(c,len(S)+k+p)
    return g,c,dd2

def brute(G):
    n=len(G); V=list(G); idx={v:i for i,v in enumerate(V)}; full=(1<<n)-1
    N=[sum(1<<idx[w] for w in G[v]) for v in V]
    a=n; b=n; dd2=False
    for k in range(1,n+1):
        if k>max(a,b) and dd2: break
        for T in combinations(range(n),k):
            m=sum(1<<i for i in T); rest=full^m
            if any(not (N[j]&m) for j in range(n) if rest&(1<<j)): continue
            a=min(a,k)
            out=[(N[i]&rest).bit_count() for i in T]
            if all(t!=1 for t in out): b=min(b,k)
            if all(t>=2 for t in out): dd2=True
    return a,b,dd2

def fan(g,r,d):
    G=nx.Graph(); G.add_node('v')
    if g==1:
        G.add_edges_from([('v','l0'),('v','l1')])
    else:
        for i in range(d):
            G.add_edges_from([('v',('s',i)),(('s',i),('l',i))])
        for i in range(g-d-1):
            nx.add_path(G,['v',('a',i),('b',i),('t',i),('u',i)])
    for i in range(r):
        G.add_edges_from([('v',('z',i)),(('z',i),('w',i)),(('w',i),'v')])
    return G

def bipartite_fan(g,r,d):
    if g==1:
        assert r==d==0
        return nx.path_graph(3)
    G=nx.Graph(); G.add_node('v'); k=g-d-1
    assert k>=1
    for i in range(d):
        nx.add_path(G,['v',('s',i),('l',i)])
    for i in range(k):
        G.add_edge(('t',i),('u',i))
        for j in range(1+(r if i==0 else 0)):
            nx.add_path(G,['v',('a',i,j),('b',i,j),('t',i)])
    return G

def edge_tight_fan(g,r,d):
    assert d>0 and 0<=r<=d and g>=max(2*d+2-r,d+r+1)
    q=d+1-r; mult=[1]*q
    for j in range(r): mult[j%q]+=1
    lv=[d]+[max(1,t-1) for t in mult]
    lv[0]+=g-1-sum(lv)
    assert lv[0]>=d
    G=nx.Graph()
    for i,t in enumerate(mult,1):
        for j in range(t): nx.add_path(G,[0,('e',i,j),i])
    for i,t in enumerate(lv):
        for j in range(t): nx.add_path(G,[i,('s',i,j),('l',i,j)])
    return G

def check(G,strict=False):
    n=len(G); r=G.number_of_edges()-n+1; g,c,dd2=values(G)
    if strict: assert (g,c,dd2)==brute(G),(G.edges(),(g,c,dd2),brute(G))
    if dd2:
        assert 0<=c-g<=min(g-1,max(0,(g+r-2)//2)),(G.edges(),g,c,r)
        d=c-g
        if nx.is_bipartite(G) and d>0: assert d<=g-2
        if d>0 and n==2*c+1-r:
            assert r<=d and g>=max(2*d+2-r,d+r+1)
        if g>=2 and d==g-1:
            assert n>=2*c+1
    return g,c,dd2

def main():
    rng=random.Random(241202)
    count=0; pos=0; largest=-999; example=None
    for G in nx.graph_atlas_g():
        if len(G)<3 or not nx.is_connected(G): continue
        g,c,dd2=check(G,True); count+=1
        if dd2: pos+=c>g; largest=max(largest,2*c-len(G))
    print('atlas',count,'positive gaps',pos,'max 2c-n',largest,flush=True)
    for _ in range(2500):
        k=rng.randint(3,14); G=nx.random_tree(k,seed=rng.randrange(1<<32)) if hasattr(nx,'random_tree') else nx.random_labeled_tree(k,seed=rng.randrange(1<<32))
        choices=list(nx.non_edges(G)); rng.shuffle(choices); G.add_edges_from(choices[:rng.randrange(min(len(choices),12)+1)])
        for i in range(k):
            for j in range(rng.choices([0,1,2],[4,5,1])[0]): G.add_edge(i,(i,j))
        g,c,dd2=check(G,len(G)<=12)
        if dd2 and 2*c-len(G)>largest: largest=2*c-len(G); example=list(G.edges())
    print('2500 seeded leaf-decorated connected graphs; max 2c-n',largest,example,flush=True)
    count=0
    for g in range(1,8):
        for r in range(7):
            for d in range(min(g-1,max(0,(g+r-2)//2))+1):
                G=fan(g,r,d)
                if sum(G.degree(v)>1 and not any(G.degree(w)==1 for w in G[v]) for v in G)<=15:
                    assert values(G)==(g,g+d,True),(g,r,d,values(G))
                    count+=1
    print('explicit frontier fans exactly checked',count,flush=True)
    n_b=n_e=0
    for g in range(1,9):
        for r in range(7):
            for d in range(min(g-2,max(0,(g+r-2)//2))+1) if g>1 else ([0] if not r else []):
                G=bipartite_fan(g,r,d)
                assert nx.is_bipartite(G) and G.number_of_edges()-len(G)+1==r
                if sum(G.degree(v)>1 and not any(G.degree(w)==1 for w in G[v]) for v in G)<=15:
                    assert values(G)==(g,g+d,True),(g,r,d,values(G))
                    n_b+=1
                if d>0 and r<=d and g>=max(2*d+2-r,d+r+1):
                    G=edge_tight_fan(g,r,d)
                    assert len(G)==2*(g+d)+1-r
                    assert G.number_of_edges()-len(G)+1==r
                    assert values(G)==(g,g+d,True),(g,r,d,values(G))
                    n_e+=1
    print('bipartite and edge-tight frontier fans checked',n_b,n_e,flush=True)
    print('PASS',flush=True)

if __name__=='__main__': main()
