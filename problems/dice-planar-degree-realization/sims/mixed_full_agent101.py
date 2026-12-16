"""Finite diagnostics of the interior E/C/F junction.
The manuscript proves arbitrary size and degrees; these are cross-checks.
"""
from mixed35_agent101 import Cylinder

def interior(d,source,m=8,n=6):
    g=Cylinder(m,n)
    t=d-20
    assert t>=0
    for i in range(m-1):
        for j in range(n):
            for a in range(2):g.fill(i,j,a,2)
    ecount=0
    if source==1:
        for u in range(g.h):
            for _ in range(t):g.new((u,));ecount+=1
    else:
        for i in range(0,m,2):
            for j in range(n):
                u=i*n+j;v=(i+1)*n+j
                if source==2:
                    for _ in range(t):g.new((u,v));ecount+=1
                else:
                    assert source==4
                    x,y=g.eligible[frozenset((u,v))]
                    for _ in range(t):
                        g.g.remove_edge(x,y);p=g.new((x,y,u,v));y=p;ecount+=1
    assert ecount*(1 if source==1 else 2)==t*g.h
    # The repair helper is for only cubic/quintic lows; perform the same
    # boundary wedges here and inspect all allowed low types.
    for u in range(g.h):
        need=d-g.g.degree(u);assert need>=0
        for _ in range(need):
            v=[g.new() for _ in range(5)]
            g.g.add_edges_from((v[i],v[j]) for i in range(4) for j in range(i+1,4) if (i,j)!=(0,1))
            g.g.add_edges_from(((v[0],v[4]),(v[1],v[4]),(u,v[4])))
    from collections import Counter
    import networkx as nx
    low=Counter(g.g.degree(u) for u in g.g if u>=g.h)
    assert all(g.g.degree(u)==d for u in range(g.h))
    assert set(low)<={3,5,source}
    assert low[source]==ecount
    assert low[3]<=4*g.h+10*n*d and low[5]<=2*g.h
    assert nx.is_connected(g.g) and nx.check_planarity(g.g)[0]

if __name__=='__main__':
    for d in range(20,51):
        for source in (1,2,4):interior(d,source)
    print('PASS: 93 interior mixed-resource junction graphs, exact degrees, weighted resources, and planarity.')
