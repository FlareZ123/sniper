#!/usr/bin/env python3
"""Independent endpoint-coloring rational jet replay of extremal isomorphism types."""
from collections import Counter, defaultdict
from fractions import Fraction as F
import sys
import networkx as nx
from catalog import load

def mul(a,b):
    return (a[0]*b[0],a[0]*b[1]+a[1]*b[0],a[0]*b[2]+2*a[1]*b[1]+a[2]*b[0])

def powers(a,k):
    out=[(F(1),F(0),F(0))]
    for _ in range(k):out.append(mul(out[-1],a))
    return out

def cycle_ranks(G,E):
    n=len(G);r=[]
    for mask in range(1<<len(E)):
        H=nx.Graph();H.add_nodes_from(G)
        H.add_edges_from(e for i,e in enumerate(E) if mask>>i&1)
        r.append(mask.bit_count()-n+nx.number_connected_components(H))
    return r

def replay(E,mask,p,ranks):
    Q=65536;y=F(Q-p,p);A=1+y;s=15-mask.bit_count();l=mask.bit_count()
    count=Counter((r,(u&~mask).bit_count(),(u&mask).bit_count()) for u,r in enumerate(ranks))
    S=powers((A**3-1,3*A**2,6*A),s)
    L=powers((A**4-1,4*A**3,12*A**2),l)
    Y=powers((-y,F(-1),F(0)),6)
    H=[F(0)]*3
    for (r,i,j),c in count.items():
        x=mul(mul(S[s-i],L[l-j]),Y[r])
        for k in range(3):H[k]+=c*x[k]
    assert H[0]!=0
    v=H[2]/H[0]-(H[1]/H[0])**2+5/y**2
    assert v>0
    return v

def main():
    graphs=load(sys.argv[1]);w=defaultdict(dict)
    for path in sys.argv[2:]:
        for line in open(path):
            if line.startswith('WITNESS '):
                _,i,n,s,m,p=line.split();assert int(n)==51 and int(s)==3
                w[int(i)][int(m)]=int(p)
    total=0;totalb=0
    for i,mp in sorted(w.items()):
        E=graphs[i];G=nx.Graph(E);assert len(E)==G.number_of_edges()
        index={e:j for j,e in enumerate(E)}
        perms=[[index[tuple(sorted((g[u],g[v])))] for u,v in E] for g in nx.algorithms.isomorphism.GraphMatcher(G,G).isomorphisms_iter()]
        unseen=set(mp);ranks=cycle_ranks(G,E);count=0;bip=0;minimum=None
        while unseen:
            m=min(unseen);orb={sum(1<<p[j] for j in range(len(E)) if m>>j&1) for p in perms}
            assert orb<=mp.keys();unseen-=orb
            v=replay(E,m,mp[m],ranks);minimum=v if minimum is None else min(minimum,v)
            count+=1
            H=nx.Graph();H.add_nodes_from(G);new=len(G)
            for j,(u,vv) in enumerate(E):
                for _ in range(2+(m>>j&1)):
                    H.add_edge(u,new);u=new;new+=1
                H.add_edge(u,vv)
            assert len(H)==51
            bip+=nx.is_bipartite(H)
        print('CORE',i,'labelled',len(mp),'automorphisms',len(perms),'types',count,'bipartite',bip,'minimum_replayed_curvature',float(minimum),flush=True)
        total+=count;totalb+=bip
    print('TOTAL',total,'bipartite',totalb)
if __name__=='__main__':main()
