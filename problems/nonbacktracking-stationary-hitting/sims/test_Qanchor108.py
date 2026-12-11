#!/usr/bin/env python3
"""Independent exact positive completions for every cut family."""
from Qanchor108 import Geometry,inv,F
import networkx as nx
import numpy as np
import random
from collections import Counter

class Rows:
    def __init__(self):self.rows=[]
    def le(self,a,b):self.rows.append((a,b))
    def check(self,x):
        for a,b in self.rows:
            assert sum(F(v)*x[i] for i,v in a)<=b,(a,b,sum(F(v)*x[i] for i,v in a))
        return len(self.rows)


def run():
    rnd=random.Random(5108);stats=Counter()
    for graph in (nx.petersen_graph(),nx.dodecahedral_graph(),nx.cubical_graph(),nx.heawood_graph(),nx.circular_ladder_graph(12)):
        for _ in range(8):
            v0=rnd.choice(list(graph));B={v0};want=rnd.randint(2,min(5,len(graph)-3))
            while len(B)<want:B.add(rnd.choice(sorted(set().union(*(set(graph[v]) for v in B))-B)))
            P=B|set().union(*(set(graph[v]) for v in B))
            if len(P)==len(graph):continue
            for _ in range(rnd.randint(0,len(graph)-len(P)-1)):
                P.add(rnd.choice(sorted(set().union(*(set(graph[v]) for v in P))-P)))
            names=[v0]+sorted(B-{v0})+sorted(P-B)+sorted(set(graph)-P);N=len(names);n=len(P);b=len(B)
            full=[{names.index(y) for y in graph[v]} for v in names];G=[{y for y in full[x] if y<n} for x in range(n)]
            m=rnd.randint(1,90);L=[[F(3*int(i==j)-int(j in full[i])) for j in range(1,N)] for i in range(1,N)]
            U=inv(L);Y=[[F(0)]*N]+[[F(0)]+[m*x for x in row] for row in U]
            Bm=[[Y[i][j] for j in range(1,b)] for i in range(1,b)]
            geo=Geometry(G,m,Bm);z=[Y[geo.front[i]][geo.front[j]] for i,j in geo.xp]
            # Affine reconstruction, all rooted entrywise lower bounds.
            for i in range(n):
                for j in range(n):
                    a,c=geo.y(i,j);assert c+sum(w*z[k] for k,w in a.items())==Y[i][j]
                    for r in range(n):
                        w=geo.Wstar;low=m*(w[i][j]-w[i][r]*w[r][j]/w[r][r]);assert Y[i][j]-Y[i][r]-Y[j][r]+Y[r][r]>=low
                        stats['rooted_exact']+=1
            lp=Rows();geo.static(lp);stats['static_rows']+=lp.check(z)
            # Force all families of cut proposals, including arbitrary
            # eigenvectors, negative candidate covariance and random planes.
            for k in range(3):
                guess=np.array([float(x)+rnd.uniform(-m,m) for x in z]);st=geo.propose(lp,guess);stats.update(st)
            for i in range(len(geo.T)):
                h=np.array([[rnd.random() for _ in range(b)] for _ in geo.T]);geo.diagcut(lp,i,h)
                for j in range(i+1,len(geo.T)):geo.anchorcut(lp,i,j,h)
            for r in range(n):
                geo.rootcut(lp,r,rnd.randrange(n),rnd.randrange(n))
            stats['all_rows']+=lp.check(z);stats['cases']+=1
    assert stats['cases']>=30 and stats['matrix'] and stats['root'] and stats['anchor'] and stats['diag']
    print('QANCHOR POSITIVE COMPLETIONS PASS',dict(stats))

if __name__=='__main__':run()
