"""Exact rational verification of the excursion formula and local linear bound.
Every connected simple graph of min degree >=2, noncycle in graph atlas.
"""
from fractions import Fraction as F
import sys
import networkx as nx
from nbwalk_check import hit

def solve(A,B):
    n=len(A); k=len(B[0]); a=[list(r)+list(s) for r,s in zip(A,B)]
    for i in range(n):
        p=next(j for j in range(i,n) if a[j][i]);a[i],a[p]=a[p],a[i]
        v=a[i][i];a[i]=[x/v for x in a[i]]
        for j in range(i+1,n):
            v=a[j][i]
            if v:
                for z in range(i,n+k): a[j][z]-=v*a[i][z]
    h=[[F(0)]*k for _ in range(n)]
    for i in range(n-1,-1,-1):
        for l in range(k):h[i][l]=a[i][n+l]-sum(a[i][j]*h[j][l] for j in range(i+1,n))
    return h

def chain(g):
    arcs=[(x,y) for x in g for y in g[x]]; ids={e:i for i,e in enumerate(arcs)}; N=len(arcs)
    Q=[[F(0)]*N for _ in arcs]
    for i,(u,v) in enumerate(arcs):
        for w in g[v]:
            if w!=u:Q[i][ids[(v,w)]]=F(1,g.degree(v)-1)
    return arcs,ids,Q

def check(g):
    arcs,ids,Q=chain(g); N=len(arcs)
    I=[[F(i==j) for j in range(N)] for i in range(N)]
    Z=solve([[I[i][j]-Q[i][j]+F(1,N) for j in range(N)] for i in range(N)],I)
    total=0;minp=F(1); uniform=0
    for v in g:
        adj=list(g[v]); d=len(adj); c=F(1,d-1); mu=F(N,d); pi=1/mu
        C=[i for i,(x,y) in enumerate(arcs) if y!=v];
        S=[[I[i][j]-Q[i][j] for j in C] for i in C]
        exits=[ids[(u,v)] for u in adj]; starts=[C.index(ids[(v,u)]) for u in adj]
        B=[[Q[i][j] for j in exits] for i in C]
        X=solve(S,B); XX=solve(S,X)
        E=[X[i] for i in starts]; Ep=[[X[i][j]+XX[i][j] for j in range(d)] for i in starts]
        assert all(E[i][j]==E[j][i] and Ep[i][j]==Ep[j][i] for i in range(d) for j in range(d))
        assert all(sum(row)==1 for row in E)
        r=[sum(row) for row in Ep]; assert sum(r)==d*mu
        b=[a-mu for a in r]
        y=solve([[F(i==j)+c*E[i][j] for j in range(d)] for i in range(d)],[[x] for x in b])
        delta=c*sum(x*z[0] for x,z in zip(b,y))/(d*mu**2)
        H=hit(g,set(g)-{v},F(1))
        ports=[ids[(v,u)] for u in adj]
        Zvv=sum(Z[i][j] for i in ports for j in ports)/d
        assert delta==pi*H-(Zvv-pi),(g.edges,v,delta,pi*H-(Zvv-pi))
        assert 0<=delta<=2 and (delta==0)==all(x==0 for x in b)
        if d==2:
            assert E[0][0]>=F(1,4)
            minp=min(minp,E[0][0])
        else: assert delta<=F(d-1,d-2)
        total+=delta; uniform+=all(x==0 for x in b)
    assert total<=2*len(g)
    return total,minp,uniform

def main():
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 6; ngraphs=nvertices=nzero=0;maxdelta=F(0);minp=F(1)
    for g in nx.graph_atlas_g():
        if not 3<=len(g)<=lim or not nx.is_connected(g) or min(dict(g.degree()).values())<2 or max(dict(g.degree()).values())<=2:continue
        delta,p,u=check(g); ngraphs+=1;nvertices+=len(g);nzero+=u;maxdelta=max(maxdelta,delta);minp=min(minp,p)
    print(f'PASS graphs={ngraphs} vertices={nvertices} zero_local_gap={nzero} max_global_gap={maxdelta} min_degree2_return_same_port={minp} max_n={lim}; rational arithmetic')
if __name__=='__main__':main()
