"""Exact rational check of electrical classification of locally uniform returns."""
from fractions import Fraction as F
import sys
import networkx as nx
from nbwalk_return import solve, chain

def return_uniform(g):
    arcs,ids,Q=chain(g); N=len(arcs)
    for v in g:
        C=[i for i,(x,y) in enumerate(arcs) if y!=v]
        X=solve([[F(i==j)-Q[i][j] for j in C] for i in C],[[F(1)] for i in C])
        r=[1+X[C.index(ids[(v,u)])][0] for u in g[v]]
        assert sum(r)==N
        if len(set(r))>1:return False
    return True

def electrical_uniform(g):
    d=dict(g.degree()); n=len(g); m=g.number_of_edges()
    if max(d.values())==2:return True
    if any(d[u]==d[v]==2 for u,v in g.edges()):return False
    vertices=list(g); ids={u:i for i,u in enumerate(vertices)}
    L=[[F(0)]*n for _ in vertices]
    for u,v in g.edges():
        c=1/(1-F(1,d[u])-F(1,d[v]));i,j=ids[u],ids[v]
        L[i][i]+=c;L[j][j]+=c;L[i][j]-=c;L[j][i]-=c
    B=[[F(i==j) for j in range(n-1)] for i in range(n-1)]
    Y=solve([row[:-1] for row in L[:-1]],B);Y=[row+[F(0)] for row in Y]+[[F(0)]*n]
    for u,v in g.edges():
        i,j=ids[u],ids[v];rho=1-F(1,d[u])-F(1,d[v]); re=Y[i][i]+Y[j][j]-2*Y[i][j]
        if re/rho!=F(1,d[u])+F(1,d[v])-F(1,m):return False
    return True

def main():
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 6; ngraphs=ntrue=0;true=[]
    for g in nx.graph_atlas_g():
        if not 3<=len(g)<=lim or not nx.is_connected(g) or min(dict(g.degree()).values())<2:continue
        a=return_uniform(g);b=electrical_uniform(g)
        assert a==b,(g.edges,a,b)
        ngraphs+=1;ntrue+=a
        if a:true.append((len(g),g.number_of_edges(),sorted(dict(g.degree()).values())))
    print('PASS graphs=%d uniform=%d max_n=%d exact rational'%(ngraphs,ntrue,lim));print(true)
if __name__=='__main__':main()
