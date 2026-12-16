"""Rational-base diagnostics and h=3 lower-family verification (NetworkX 3.6.1)."""
from fractions import Fraction as F
from itertools import combinations
import networkx as nx

def qcoeff(m,n,q):
    R=(m+q*q)/(m+q)
    a=q*(q-1)*m/((m+q)*(m-1));b=(q-1)*R/(n-1)
    return a,R-a-b,b

def qdiag(g,q):
    d=dict(nx.all_pairs_shortest_path_length(g));h=max(max(v.values()) for v in d.values())
    if h<2:return 0
    S=[u for u in g if all(g.has_edge(v,w) for v,w in combinations(g[u],2))]
    diam=[(a,b) for a,b in combinations(S,2) if d[a][b]==h]
    R=2*q*q/(q*q+1) if h==2 else (q**(h-1)+q*q)/(q**(h-1)+q)
    cases=0
    for x in g:
        if x in S:continue
        p=max(d[x].values()); k=d[x]
        def test(sources,coeffs):
            assert min(coeffs)>=0 and sum(coeffs)<=R
            for w in g:
                assert sum(c*q**d[u][w] for u,c in zip(sources,coeffs))>=q**k[w]
        if h==2:
            u,v=next((u,v) for u,v in combinations(g[x],2) if not g.has_edge(u,v))
            T=nx.minimum_node_cut(g,u,v)
            K=next(set(K) for K in nx.connected_components(g.subgraph(set(g)-T)) if u in K)
            s=next(s for s in S if s in K); t=next(t for t in S if t not in K and t not in T)
            test([s,t],[R/2,R/2])
        elif h==3 and p<=2:
            test(diam[0],[R/2,R/2])
        elif h>=4 and any(max(k[a],k[b])<=h-2 for a,b in diam):
            a,b=next((a,b) for a,b in diam if max(k[a],k[b])<=h-2)
            test([a,b],[F(1,2),F(1,2)])
        else:
            assert p>=h-1
            s=next(u for u in S if k[u]==p)
            if p==h-1:
                a,b=diam[0]
                s,b=(a,b) if k[a]>=k[b] else (b,a)
                assert k[s]==p
            H=next(set(K) for K in nx.connected_components(g.subgraph([u for u in g if k[u]>=2])) if s in K)
            B={u for v in H for u in g[v] if u not in H}
            t=next(u for u in S if u not in H)
            m=q**p
            if p==h:
                if k[t]>=3:test([s,t],[F(1,2),F(1,2)])
                else:
                    alpha=(q*q-1)*m/((m-1)*(m+q*q));c=(m+1)/(m+q*q)
                    test([s,t],[alpha/c,(1-alpha)/c])
            else:
                far=[u for u in S if u not in H and k[u]>=3]
                if far:test([s,far[0]],[F(1,2),F(1,2)])
                else:
                    t=b if b not in H else t
                    if min(d[t][v] for v in B)>=2:test([s,t],[F(1,2),F(1,2)])
                    elif k[t]==1:
                        alpha=(q-1)*m/((m-1)*(m+q));c=(m+1)/(m+q)
                        test([s,t],[alpha/c,(1-alpha)/c])
                    elif b not in H:
                        alpha=q*(q-1)*m/((m-q)*(m+q*q));c=(m+q)/(m+q*q)
                        test([s,b],[alpha/c,(1-alpha)/c])
                    else:
                        n=q**k[b]
                        test([s,t,b],qcoeff(m,n,q))
        cases+=1
    return cases
qvals=[F(2),F(201,100),F(5,2),F(3),F(7),F(101)]
cases=0
for q in qvals:
    for p in range(3,30):
        for r in range(2,p+1):
            m,n=q**p,q**r
            c=qcoeff(m,n,q)
            assert min(c)>=0 and sum(c)==(m+q*q)/(m+q)
            for row in [(1/m,1,1),(m/n,1,1/n),(m/(q*q),1/(q*q),n/(q*q)),(m/(q*n),1,1/q)]:
                assert sum(v*w for v,w in zip(c,row))>=1
            cases+=1
assert cases==2430
gs=[g for g in nx.graph_atlas_g() if len(g) and nx.is_connected(g) and nx.is_chordal(g)]
for q in [F(2),F(201,100),F(3),F(7)]:
    c=sum(qdiag(g,q) for g in gs)
    assert c==1098
    print(q,c)
ints={0:(0,1),2:(6,11),5:(3,5),6:(1,3),8:(5,6),11:(8,11),12:(1,7),13:(7,11),14:(3,9)}
g=nx.Graph();g.add_nodes_from(ints)
g.add_edges_from((i,j) for i,j in combinations(ints,2) if max(ints[i][0],ints[j][0])<=min(ints[i][1],ints[j][1]))
s,t,x,a,b=0,11,8,6,13
for h in range(3,31):
    assert nx.is_chordal(g) and nx.diameter(g)==h
    assert [u for u in g if all(g.has_edge(v,w) for v,w in combinations(g[u],2))]==[s,t]
    assert [nx.shortest_path_length(g,u,v) for u,v in [(s,t),(s,a),(t,b),(s,b),(t,a),(x,b),(x,t),(x,a)]]==[h,1,1,h-1,h-1,h-1,h-1,2]
    B=max(g)+1;T=B+1
    g.add_edges_from([(b,B),(t,B),(t,T),(B,T)])
    b,t=B,T
print("2430 coefficient checks; h=3..30 lower family PASS")
