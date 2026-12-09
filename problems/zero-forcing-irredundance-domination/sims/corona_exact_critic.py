"""Exact closure replay of heterogeneous pendant-corona ZIR formula."""
import networkx as nx
from itertools import product

def zir(g):
    n=len(g); masks=[sum(1<<j for j in g[i]) for i in range(n)]; allm=(1<<n)-1
    cl=[0]*(1<<n)
    for s in range(allm,-1,-1):
        q=s
        while q:
            u=q&-q;q-=u
            w=masks[u.bit_length()-1] & (allm^s)
            if w and not w&(w-1):
                cl[s]=cl[s|w];break
        else: cl[s]=s
    best=0
    for s in range(1<<n):
        if s.bit_count()<=best:continue
        q=s
        while q:
            u=q&-q;q-=u
            if cl[s^u]&u:break
        else:best=s.bit_count()
    return best

def corona(h,rs):
    g=h.copy();k=len(h)
    for i,r in enumerate(rs):
        for j in range(r):g.add_edge(i,k);k+=1
    return g

def formula(h,rs):
    n=len(h);nm=[sum(1<<j for j in h[i]) for i in range(n)]
    return sum(max(1,r-1) for r in rs)+max(sum(not (b>>i&1) and rs[i]>=2 and (b&nm[i]).bit_count()>=2 for i in range(n))-sum(max(1,rs[i]-1) for i in range(n) if b>>i&1) for b in range(1<<n))

if __name__=='__main__':
    checks=0
    for h in nx.graph_atlas_g():
        n=len(h)
        if not 1<=n<=4:continue
        for rs in product((1,2,3),repeat=n):
            g=corona(h,rs);a=zir(g);b=formula(h,rs)
            assert a==b,(list(h.edges),rs,a,b)
            checks+=1
    for h in nx.graph_atlas_g():
        if len(h)!=5:continue
        rs=(2,)*5;g=corona(h,rs);a=zir(g);b=formula(h,rs)
        assert a==b,(list(h.edges),rs,a,b)
        checks+=1
    print('PASS',checks,'atlas core / leaf multiplicity cases, total order <=16')
