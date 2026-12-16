import networkx as nx
from fractions import Fraction
from time import time

def mul(p,q): return (p[0]*q[0],p[0]*q[1]+p[1]*q[0])
def add(p,q): return (p[0]+q[0],p[1]+q[1])
def avm(G):
    def dp(v,p):
        ch=[dp(u,v) for u in G[v] if u!=p]
        B=C=(1,0); A=(0,0)
        for a,b,c in ch:
            ab=add(a,b); e=(c[0],c[1]+c[0])
            A=add(mul(A,ab),mul(C,e)); B=mul(B,a); C=mul(C,ab)
        return A,B,C
    a,b,c=dp(next(iter(G)),None)
    t=add(a,b); return Fraction(t[1],t[0])
def diam(G):
    v=next(iter(G)); dist=nx.single_source_shortest_path_length(G,v); u=max(dist,key=dist.get); return max(nx.single_source_shortest_path_length(G,u).values())
def star(n,d):
    G=nx.path_graph(d+1); G.add_edges_from((1,j) for j in range(d+1,n));return G

def opposite(n,d):
    G=nx.path_graph(d+1)
    for i in range((n-d-1)//2):
        u=d+1+2*i;G.add_edges_from([(2,u),(u,u+1)])
    return G

for n in range(10,20):
 st=time(); minima={d:(avm(star(n,d)),star(n,d)) for d in range(9,n)}; maxima={d:(avm(opposite(n,d)),opposite(n,d)) for d in range(7,n) if (n+d)%2}; c=0
 for G in nx.nonisomorphic_trees(n):
  d=diam(G)
  if d not in minima and d not in maxima:continue
  c+=1; a=avm(G)
  if d in minima and a<=minima[d][0] and not nx.is_isomorphic(G,minima[d][1]):
   print('MIN COUNTEREXAMPLE OR TIE',n,d,a,minima[d][0],list(G.edges()),flush=True);del minima[d]
  if d in maxima and a>=maxima[d][0] and not nx.is_isomorphic(G,maxima[d][1]):
   print('MAX COUNTEREXAMPLE OR TIE',n,d,a,maxima[d][0],list(G.edges()),flush=True);del maxima[d]
 print('done',n,c,time()-st,flush=True)
