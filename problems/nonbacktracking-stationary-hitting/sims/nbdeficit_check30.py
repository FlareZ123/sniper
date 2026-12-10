"""Exact checks of the strengthened global-kernel variance charges.
Run alongside nbsharp_check30.py; requires networkx. No random inference.
"""
from fractions import Fraction as F
import networkx as nx
from nbsharp_check30 import network


def kernel_paths(g):
    B={v for v in g if g.degree(v)>=3}
    seen=set(); paths=[]
    for u in B:
        for v in g[u]:
            e=frozenset((u,v))
            if e in seen: continue
            seen.add(e); path=[u,v]
            while v not in B:
                x=next(x for x in g[v] if x!=path[-2]); e=frozenset((v,x))
                assert e not in seen; seen.add(e); path.append(x); v=x
            paths.append(path)
    assert len(seen)==g.number_of_edges()
    return B,paths


def check(g):
    n=len(g); m=g.number_of_edges(); d=dict(g.degree()); rho={v:F(1,2)-F(1,k) for v,k in d.items()}
    es=list(g.edges()); _,prob=network(g,es,[rho[u]+rho[v] for u,v in es]); ps=prob()
    p={frozenset(e):a for e,a in zip(es,ps)}
    V=sum(x*(1-x) for x in ps); D=V-sum(rho.values())-F(1,3)
    B,paths=kernel_paths(g); b=len(B); s={u:F(0) for u in B}; Q=[]
    P=sum(len(path)>2 for path in paths)
    assert sum(len(path)-2 for path in paths)==n-b
    assert m==n-b+len(paths)
    for path in paths:
        q=sum(1-p[frozenset((u,v))] for u,v in zip(path,path[1:])); assert 0<=q<=1
        Q.append(q); s[path[0]]+=1-q; s[path[-1]]+=1-q
    assert sum(s.values())==2*(b-1)
    if b==1:
        assert D>=F(P,6)
    else:
        high={u for u in B if d[u]>=6}; nh={u:0 for u in high}
        for path in paths:
            u,v=path[0],path[-1]
            if u in high and v in high: nh[u]+=1; nh[v]+=1
        good={u for u in high if 2*nh[u]>=d[u]}
        w=lambda k:F(2*k-3,3*k*(k-1))
        Qs=Ql=Qg=F(0); X=V
        for path,q in zip(paths,Q):
            u,v=path[0],path[-1]; X-=(w(d[u])+w(d[v]))*q
            if len(path)>2: Qs+=q
            else:
                if u not in high or v not in high: Ql+=q
                Qg+=q*sum(F(1,d[a]-1) for a in (u,v) if a in good)
        assert X>= (Qs+Ql+Qg)/1000
        assert D==X+sum((F(1,6)-w(d[u]))*(s[u]-1) for u in B)
        assert D>=sum(s[u]-1 for u in B if d[u]>=4)/36
        assert all(s[u]>=1 for u in B)
    assert b<=7000*D and P<=8000*D
    return b,P,D


def arm_lower(n):
    h=max(k for k in range(n) if k*k<=n)
    k,r=divmod(n-1-3*h,h); ls=[k+1]*r+[k]*(h-r); m=n-1+h
    # Each internal vertex has a bridge-side edge count j+3 (j=1,...,ell).
    lower=sum(F(1,2)*(1-F(2*(j+3),m))**2 for ell in ls for j in range(1,ell+1))
    assert lower>=F(n,2)-6*h-10
    return F(n,2)-lower


def main():
    count=0; ratio=None
    for g in nx.graph_atlas_g():
        if len(g)<4 or min(dict(g.degree()).values())<2 or not nx.is_connected(g) or g.number_of_edges()==len(g): continue
        b,P,D=check(g); ratio=D/b if ratio is None else min(ratio,D/b); count+=1
    print('atlas',count,'min exact D/b',ratio)
    for n in [25,100,400,1600,6400,25600]:
        print('arm n',n,'upper deficit bound',arm_lower(n))

if __name__=='__main__': main()
