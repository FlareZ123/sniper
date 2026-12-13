from fractions import Fraction
from math import isqrt, log
from itertools import product
import networkx as nx

def score(G, a):
    p = lambda d: Fraction(d)**a if isinstance(a,int) else d**a
    return sum(abs(p(G.degree[u])-p(G.degree[v])) for u,v in G.edges())

def split(n,k):
    return nx.complete_graph(k) if k==n else nx.Graph(list(nx.complete_graph(k).edges())+[(i,j) for i in range(k) for j in range(k,n)])

def split_value(n,k,a):
    p = lambda d: Fraction(d)**a if isinstance(a,int) else d**a
    return k*(n-k)*abs(p(n-1)-p(k))

def same(x,y):
    return x==y if isinstance(x,(int,Fraction)) and isinstance(y,(int,Fraction)) else abs(x-y)<=1e-10*max(1,abs(x),abs(y))

def run_graphs():
    ints=[-4,-2,-1,1,2,3,4]; reals=[-1.5,-.75,-.2,.1,.5,1.3]
    graphs=[g for g in nx.graph_atlas_g() if len(g)>=2 and nx.is_connected(g)]
    exact=numerical=0
    for G in graphs:
        n=len(G); m=G.number_of_edges(); ds=sorted(dict(G.degree()).values())
        for a in ints+reals:
            y=score(G,a)
            fs=[split_value(n,k,a) for k in range(1,n)]
            ymax=max(fs); assert y<=ymax or same(y,ymax),(G.edges,a,y,ymax)
            if n>2:
                eq=any(same(fs[k-1],ymax) and nx.is_isomorphic(G,split(n,k)) for k in range(1,n))
                assert same(y,ymax)==eq,(G.edges,a,y,ymax,eq)
            if m==n-1 and n>2:
                lo=2*abs(2**a-1); hi=split_value(n,1,a)
                if isinstance(a,int):lo=2*abs(Fraction(2)**a-1)
                assert (y>=lo or same(y,lo)) and (y<=hi or same(y,hi))
                assert same(y,lo)==nx.is_isomorphic(G,nx.path_graph(n))
                assert same(y,hi)==nx.is_isomorphic(G,nx.star_graph(n-1))
            if m==n:
                h=lambda d: abs((Fraction(d)**a if isinstance(a,int) else d**a)-1)
                hi=(n-1)*h(n-1)-2*h(2)
                assert y<=hi or same(y,hi),(G.edges,a,y,hi)
                assert same(y,hi)==(max(ds)==n-1)
                assert same(y,0)==(min(ds)==max(ds)==2)
            if isinstance(a,int):exact+=1
            else:numerical+=1
    print('atlas connected graphs',len(graphs),'graph-index exact',exact,'numeric',numerical)

def square_tie(n):
    v=17*n*n-28*n+4;s=isqrt(v)
    if s*s==v and (s-n-2)%8==0:return (s-n-2)//8

def pell(B):
    out={}
    for X,s in [(20,4),(20,-4),(71,-17),(190,46)]:
        while (X+14)//17<=B:
            n=(X+14)//17
            assert X*X-17*s*s==128 and X%17==3 and (s-n-2)%8==0
            if s>0 and n>=5:out[n]=(s-n-2)//8
            X,s=2177*X+8976*s,528*X+2177*s
    return out

def run_pell():
    seeds=[]
    for X in range(1,374):
        if X%17!=3:continue
        for s in range(-90,91):
            if X*X-17*s*s==128 and (s-(X+14)//17-2)%8==0:seeds.append((X,s))
    assert seeds==[(20,-4),(20,4),(71,-17),(190,46)],seeds
    print('seeds',seeds)
    B=10**7; out=pell(B)
    actual={n:k for n in range(5,B+1) if (k:=square_tie(n)) is not None}
    assert out==actual,(out,actual)
    for n in range(3,1001):
        fs=[(k*(n-k)*((n-1)**2-k*k),k) for k in range(1,n)]
        a=max(x[0] for x in fs); ks=[k for v,k in fs if v==a]
        if n>=5:
            if n in out: assert ks==[out[n],out[n]+1]
            else: assert len(ks)==1
        else: assert ks==[1]
    print('Pell matches all n=5..',B,'; ties',sorted(out.items()))
    print('10^9:',sorted(pell(10**9).items()))

if __name__=='__main__':run_graphs();run_pell()
