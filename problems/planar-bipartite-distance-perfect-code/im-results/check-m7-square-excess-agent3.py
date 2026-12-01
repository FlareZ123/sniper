#!/usr/bin/env python3
"""M=7,t=2 square-excess decoder and sharp equality constructions.

Requires networkx (tested 3.6.1). All discrete assertions exact.
"""
from collections import Counter, deque
from itertools import combinations
import networkx as nx


def plane_faces(G):
    planar, embedding=nx.check_planarity(G)
    assert planar
    seen=set(); faces=[]; edge_faces={}
    for u,v in embedding.edges():
        if (u,v) in seen: continue
        f=embedding.traverse_face(u,v,seen)
        idx=len(faces); faces.append(f)
        for a,b in zip(f,f[1:]+f[:1]):
            edge_faces.setdefault(tuple(sorted((a,b))),[]).append(idx)
    assert all(len(x)==2 for x in edge_faces.values())
    return faces,edge_faces


def candidate(G):
    faces,ef=plane_faces(G)
    C={e for e,(i,j) in ef.items() if len(faces[i])>=10 and len(faces[j])>=10}
    return C,Counter(map(len,faces))


def distances(G,T):
    d={v:4 for v in G}; q=deque()
    for e in T:
        for v in e:
            if d[v]!=0:d[v]=0;q.append(v)
    while q:
        u=q.popleft()
        if d[u]>=3:continue
        for v in G[u]:
            if d[v]>d[u]+1:d[v]=d[u]+1;q.append(v)
    return d


def violation(G,T):
    d=distances(G,T)
    if 4 in d.values():return False  # Deletion cannot improve coverage.
    demands={0:Counter({0:1,1:2}),1:Counter({0:1,2:2}),2:Counter({1:2,3:1}),3:Counter({2:3})}
    td=Counter(v for e in T for v in e)
    for v in G:
        if (d[v]==0 and td[v]!=1) or Counter(d[w] for w in G[v])!=demands[d[v]]:
            return v
    return None


def solve(G,C=None,return_nodes=False):
    n=len(G)
    if n%34:return (0,0) if return_nodes else 0
    target=3*n//34
    if C is None:
        C,F=candidate(G)
        excess=F[4]-6-6*(n//34)
        if excess<0 or len(C)-target>10*excess:return (0,0) if return_nodes else 0
    C=frozenset(C)
    near={v:set(nx.single_source_shortest_path_length(G,v,cutoff=4)) for v in G}
    nodes=0
    def rec(T,locked):
        nonlocal nodes
        nodes+=1
        if len(T)<target:return 0
        bad=violation(G,T)
        if bad is False:return 0
        if bad is None:
            assert len(T)==target
            return 1
        if len(T)==target:return 0
        options=sorted(e for e in T-locked if set(e)&near[bad])
        total=0; fixed=set(locked)
        for e in options:
            total+=rec(T-{e},frozenset(fixed))
            fixed.add(e)
        return total
    ans=rec(C,frozenset())
    return (ans,nodes) if return_nodes else ans


class Cap:
    def __init__(self,expansions):
        self.G=nx.Graph();self.word=[];self.expansions=expansions
    def vertex(self,t):
        v=len(self.G);self.G.add_node(v,t=t);return v
    def terminal(self,s):
        v=self.vertex(1 if s=='X' else 2);self.word.append((s,v));return v
    def root(self,children):
        u=self.vertex(0);self.G.add_edges_from((u,v) for v in children)
    def fork(self,a,b):
        f=self.vertex(1);self.G.add_edges_from([(f,a),(f,b)]);return f
    def source(self):
        if self.expansions:
            self.expansions-=1
            x=self.terminal('X');self.sink();y=self.terminal('X');self.sink();z=self.terminal('X')
            self.root([x,y,z])
        else:
            x=self.terminal('X');a=self.terminal('Y');b=self.terminal('Y');y=self.terminal('X')
            self.root([x,y,self.fork(a,b)])
    def sink(self):
        a=self.terminal('Y');b=self.terminal('Y');self.source();c=self.terminal('Y')
        d=self.terminal('Y');self.source();e=self.terminal('Y');f=self.terminal('Y')
        self.root([self.fork(a,f),self.fork(b,c),self.fork(d,e)])
    def top(self):
        forks=[]
        for _ in range(3):
            a=self.terminal('Y');self.source();b=self.terminal('Y');forks.append(self.fork(a,b))
        self.root(forks)
        assert self.expansions==0
        n=len(self.word); boundary=[]; P=[]
        for i,(s,v) in enumerate(self.word):
            boundary.append(v)
            if s==self.word[(i+1)%n][0]=='Y':
                p=self.vertex(3);P.append(p);boundary.append(p)
        assert len(P)*3==n
        self.G.add_edges_from(zip(boundary,boundary[1:]+boundary[:1]))
        return self.G,P


def consecutive_cap(a):
    """All parent pairs and root triples consecutive on a single ring."""
    G=nx.Graph();m=6*a
    X=list(range(m));Y=list(range(m,2*m));P=list(range(2*m,2*m+3*a));R=list(range(2*m+3*a,2*m+5*a))
    for t,vs in enumerate([R,X,Y,P]):G.add_nodes_from((v,{'t':t}) for v in vs)
    for i in range(m):G.add_edges_from([(X[i],Y[i]),(Y[i],X[(i+1)%m])])
    for i,p in enumerate(P):G.add_edges_from([(p,Y[2*i]),(p,Y[2*i+1])])
    for i,r in enumerate(R):G.add_edges_from((r,X[3*i+j]) for j in range(3))
    return G,P


def double(cap,P):
    n=len(cap);right=nx.relabel_nodes(cap,{v:v+n for v in cap},copy=True)
    for v in right:right.nodes[v]['t']=7-right.nodes[v]['t']
    G=nx.compose(cap,right);M={tuple(sorted((p,p+n))) for p in P};G.add_edges_from(M)
    return G,M


def validate(G,M,a):
    assert len(G)==34*a and all(d==3 for _,d in G.degree())
    assert nx.is_bipartite(G) and nx.edge_connectivity(G)==3
    f=[3,2,1,1,2,2,1,0]
    for v in G:
        t=G.nodes[v]['t'];assert all(abs(G.nodes[w]['t']-t)==1 for w in G[v])
        assert sum(G.nodes[w]['t']==t+1 for w in G[v])==f[t]
    assert violation(G,frozenset(M)) is None
    C,F=candidate(G);excess=F[4]-6-6*a
    assert M<=C and len(C-M)<=10*excess
    return C,F,excess


def brute_candidates(G,C):
    return sum(violation(G,frozenset(T)) is None for T in combinations(C,3*len(G)//34))


def brute_roots(G):
    A=[v for v in G if G.nodes[v]['t']%2==0];n=len(G);f=[3,2,1,1,2,2,1,0];count=0
    for R in combinations(A,n//17):
        d=nx.multi_source_dijkstra_path_length(G,R)
        if any(t>7 for t in d.values()):continue
        if all(all(abs(d[w]-d[v])==1 for w in G[v]) and sum(d[w]==d[v]+1 for w in G[v])==f[d[v]] for v in G):count+=1
    return count


def main():
    for b in range(6):
        a=2+3*b;G,M=double(*Cap(b).top());C,F,excess=validate(G,M,a)
        assert excess==0 and C==M and set(F)<={4,6,10} and solve(G)==1
        print('sharp',a,len(G),dict(F),flush=True)
    for a in range(1,6):
        G,M=double(*consecutive_cap(a));C,F,excess=validate(G,M,a)
        count,nodes=solve(G,return_nodes=True)
        assert count>=1
        if a<=2:assert count==brute_candidates(G,C)
        if a==1:assert count==brute_roots(G) and F[4]==14
        print('surplus',a,len(G),dict(F),'K',len(C-M),'count',count,'nodes',nodes,flush=True)

if __name__=='__main__':main()
