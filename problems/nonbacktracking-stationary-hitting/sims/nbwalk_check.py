"""Exact rational check of stationary target-set hitting times.
Requires NetworkX graph atlas (all unlabeled graphs up to 7 vertices).
Default tests every connected graph with 2..6 vertices, including leaves
(using forced return at leaves). No floating-point arithmetic.
"""
from fractions import Fraction as F
import itertools
import sys
import networkx as nx

def solve(a):
    n=len(a)
    for i in range(n):
        p=next(j for j in range(i,n) if a[j][i])
        a[i],a[p]=a[p],a[i]
        v=a[i][i]
        a[i]=[x/v for x in a[i]]
        for j in range(i+1,n):
            v=a[j][i]
            if v:
                for k in range(i,n+1):
                    a[j][k]-=v*a[i][k]
    h=[F(0)]*n
    for i in range(n-1,-1,-1):
        h[i]=a[i][-1]-sum(a[i][j]*h[j] for j in range(i+1,n))
    return h

def hit(g,S,t):
    arcs=[(x,y) for x in S for y in g[x] if y in S]
    ids={e:i for i,e in enumerate(arcs)}
    n=len(arcs)
    a=[[F(i==j) for j in range(n)]+[F(1)] for i in range(n)]
    for i,(u,v) in enumerate(arcs):
        d=g.degree(v)
        for w in g[v]:
            if w not in S: continue
            q0=F(1,d)
            q1=F(w!=u,d-1) if d>1 else F(1)
            a[i][ids[(v,w)]]-=(1-t)*q0+t*q1
    h=solve(a)
    return F(sum(g.degree(x) for x in S)+sum(h),2*g.number_of_edges())

def check(g,S):
    r={x:sum(y in S for y in g[x]) for x in S}
    bound=sum(F(r[x]*(g.degree(x)-r[x]),g.degree(x)*(g.degree(x)-1)) for x in S if g.degree(x)>1)/(2*g.number_of_edges())
    h0,h1=hit(g,S,F(0)),hit(g,S,F(1))
    assert h0-h1>=bound,(g.edges,S,h0,h1,bound)
    assert (h0>h1)==any(r.values()),(g.edges,S,h0,h1)
    if len(g)<=5:
        hhalf=hit(g,S,F(1,2))
        assert h0-hhalf>=bound/2 and hhalf-h1>=bound/2
    return h0-h1

def main():
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 6
    graphs=sets=positive=0
    for g in nx.graph_atlas_g():
        if not 2<=len(g)<=lim or not nx.is_connected(g): continue
        graphs+=1
        for k in range(1,len(g)):
            for S in itertools.combinations(g,k):
                gap=check(g,set(S))
                sets+=1;positive+=gap>0
    print(f'PASS graphs={graphs} proper_nonempty_target_sets={sets} strict={positive} equality={sets-positive} max_n={lim}; rational arithmetic')
if __name__=='__main__':main()
