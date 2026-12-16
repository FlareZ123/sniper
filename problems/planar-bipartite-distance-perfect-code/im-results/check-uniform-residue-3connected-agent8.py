"""Reproduce the 3-connected lower-half annular construction.
Python 3.10+ and NetworkX. See uniform-residue-planarity-agent8.md section 5.
"""
import networkx as nx
from fractions import Fraction
from math import gcd,lcm

def data(d,c):
    g=gcd(2*d+1,c);M=(2*d+1)//g;h=(M-1)//2;t=c//g
    p=[0]+[1 if (j*t)%M<=h else 2 for j in range(1,h+1)]
    f=[3]+[3-p[j] for j in range(1,h+1)]+[p[j] for j in range(h,0,-1)]+[0]
    q=[Fraction(1)]
    for i in range(len(f)-1):q.append(q[-1]*f[i]/(3-f[i+1]))
    m=lcm(*(x.denominator for x in q));n=[int(x*m) for x in q]
    k=max((max((3-f[i+1]+n[i]-1)//n[i],(f[i]+n[i+1]-1)//n[i+1]) for i in range(len(f)-1)))
    return g,M,h,t,p,f,[k*x for x in n]

def make(d,c,scale=1):
    g,M,h,t,p,f,n=data(d,c);n=[x*scale for x in n]
    G=nx.Graph();G.add_nodes_from((i,j) for i,a in enumerate(n) for j in range(a))
    for i in range(len(f)-1):
        a,b=n[i:i+2];r,s=f[i],3-f[i+1]
        if r==s:
            assert r in (1,2) and a==b
            G.add_edges_from(((i,j),(i+1,(j+k)%b)) for j in range(a) for k in range(r))
        elif s==1:
            assert b==r*a
            G.add_edges_from(((i,j),(i+1,r*j+k)) for j in range(a) for k in range(r))
        elif r==1:
            assert a==s*b
            offset=2 if t==1 and i==h+1 else 0
            G.add_edges_from(((i,(s*j+k+offset)%a),(i+1,j)) for j in range(b) for k in range(s))
        else:raise AssertionError((r,s))
    assert nx.is_connected(G) and set(dict(G.degree()).values())=={3}
    lev={v:min(v[0],2*h+1-v[0]) for v in G};S={}
    for v,j in lev.items():
        z=(j*t+h)%M-h;r=abs(z)*g
        if j==0:S[v]=(0,None);continue
        choices=[u for u in G[v] if ((lev[u]==j-1)==(z>0))]
        assert len(choices)==1
        S[v]=(r,choices[0])
    for u,v in G.edges:
        a=S[u][0] if S[u][1]==v else -S[u][0]
        b=S[v][0] if S[v][1]==u else -S[v][0]
        assert (a+b-c)%(2*d+1)==0
    return G,n

if __name__=="__main__":
    count=0;skips=0;maxn=0
    for d in range(1,21):
        for c in range(1,d+1):
            for scale in [1,2,3]:
                if sum(data(d,c)[-1])*scale>500:skips+=1;continue
                G,n=make(d,c,scale)
                assert nx.check_planarity(G)[0] and nx.is_bipartite(G)
                assert nx.edge_connectivity(G)==3
                count+=1;maxn=max(maxn,len(G))
    print("PASS",count,"skips",skips,"maxorder",maxn)
