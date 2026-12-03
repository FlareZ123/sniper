"""Exact arithmetic and graph-atlas diagnostics for WOWII 384b."""
from fractions import Fraction as Q
from math import comb
import json

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def mindeg(t,base=1):
    d=base
    while d*(d-1)//2<t:d+=1
    return d

def independent(d,p=Q(3,8)):
    a=1-p
    return a*(1-a**d-d*p*a**(d-1))

def fixed(h,m,d):
    d=min(d,h-1)
    return Q(h-m,h)*(1-Q(C(h-1-d,m)+d*C(h-1-d,m-1),C(h-1,m)))

def arithmetic():
    starts=[sum(independent(mindeg(t)) for t in range(r)) for r in (55,56)]
    assert all(v>(r-1)//2 for r,v in zip((55,56),starts))
    assert independent(mindeg(55))>Q(1,2)
    records=[]
    for h in range(44,53):
        ds=[mindeg(i+h%2,3) for i in range(1,h+1)]
        val,m=max((sum(fixed(h,m,d) for d in ds),m) for m in range(1,h))
        assert val>(h+1)//2
        records.append([h,m,str(val),float(val-(h+1)//2)])
    return {'bernoulli':[str(x) for x in starts],'fixed_size':records}

def atlas():
    import networkx as nx
    checked=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<3 or not nx.is_connected(G):continue
        vs=list(G)
        deg=dict(G.degree())
        masks=[sum(1<<j for j,w in enumerate(vs) if w in G[v]) for v in vs]
        k=max(S.bit_count() for S in range(1<<n) if all((masks[i]&~S).bit_count()>=2 for i in range(n) if S>>i&1))
        h=sum(d>=3 for d in deg.values())
        low=G.subgraph(v for v in vs if deg[v]<=2)
        assert k>=(h+1)//2
        if h:assert 2*k>=h+sum(len(c)-1 for c in nx.connected_components(low))
        r=len(set(nx.triangles(G).values()))
        assert r<=2*k
        if h and h in (2*k,2*k-1):
            hs=[v for v in vs if deg[v]>=3]
            H=G.subgraph(hs)
            cuts=[];best=-1
            for a in range(1<<h):
                A={v for j,v in enumerate(hs) if a>>j&1}
                B=set(hs)-A
                val=sum((v in A)!=(w in A) for v,w in H.edges())
                if val>best:best=val;cuts=[]
                if val==best:cuts.append((A,B))
            for A,B in cuts:
                if len(A)<len(B):A,B=B,A
                assert len(A)==k and len(B)==h-k
                iso2=[v for v in low if low.degree(v)==0 and deg[v]==2]
                cross=[v for v in iso2 if len(set(G[v])&A)==1]
                assert all(sum(x in G[v] for v in cross)<=1 for x in A)
                assert len(iso2)<=k+h%2
        checked+=1
    return checked

if __name__=='__main__':
    result=arithmetic()
    result['atlas']=atlas()
    print(json.dumps(result,indent=2))
