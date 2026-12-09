"""Exact diagnostic for the diameter/nonleaf total domination inequalities.
Requires networkx. Run: python sharp_center_agent5.py [max_order=17].
"""
import sys
import networkx as nx
from fractions import Fraction

def gamma(G):
    n=len(G)
    def dfs(v,p):
        cs=[dfs(u,v) for u in G[v] if u!=p]
        dp={}
        for a in range(2):
            for b in range(2):
                base=b+sum(min(c[b,0],c[b,1]) for c in cs)
                if a or any(c[b,1]<=c[b,0] for c in cs):
                    dp[a,b]=base
                elif cs:
                    dp[a,b]=base+min(c[b,1]-c[b,0] for c in cs)
                else:
                    dp[a,b]=n+1
        return dp
    r=dfs(0,None)
    return min(r[0,0],r[0,1])

def check(G):
    d=nx.diameter(G)
    g=gamma(G)
    I=sum(deg>1 for _,deg in G.degree())
    E=sum(deg%2==0 for _,deg in G.degree())
    assert E<=I<=2*g-2
    if d==2: assert 2*I<=g
    elif d<=5: assert I<=g
    elif d==6: assert 4*I<=5*g
    elif d<=9: assert 2*I<=3*g
    if d in (4,5): assert I==g
    if d in (6,7): assert I<=g+2-(d%2==0)
    if d>=4: assert E<=(d//2-1)*g
    return d,Fraction(E,g)

best={}
N=0
for n in range(3,int(sys.argv[1] if len(sys.argv)>1 else 17)+1):
    for G in nx.nonisomorphic_trees(n):
        d,r=check(G)
        if n<=8:
            # independent literal subset enumeration
            from itertools import combinations
            literal=next(k for k in range(2,n+1)
              if any(all(any(u in S for u in G[v]) for v in G)
                for S in combinations(G,k)))
            assert literal==gamma(G)
        best[d]=max(r,best.get(d,Fraction(0)))
        N+=1
print("PASS",N,"trees; maximum observed by diameter",best)
