"""Finite diagnostic of closed labelled-minimizer counts via unlabelled trees.
The formula is proved in the accompanying note; this is not an all-order proof.
Requires networkx. Python integers and Fractions only.
"""
from math import factorial, comb
from fractions import Fraction
from itertools import combinations
import networkx as nx

def params(k, x):
    s = k - 1 - x
    t = max(0, min(x-2, s-x+1)) if x >= 2 else 0
    u = max(0, x-s-1+t) if x >= 2 else 0
    return s,t,u

def closed(k,x):
    n=3*k-x
    s,t,u=params(k,x)
    if k==2: return 15
    if t==0:
        r=min(x,s+1)
        w=2 if x==1 else (1 if r==1 else comb(x-1,r-1)*comb(s-1,r-2))
        return factorial(n)*w//8
    return (factorial(n)*factorial(2*t)*comb(s-1,2*t)*comb(s-2*t-1,x-t-2)//(factorial(t)*factorial(t+2)*2**(2*t+2)))

def brute(k):
    # Each unlabelled tree yields k!/Aut(T) labelled trees; enumerating
    # all subsets of its edges counts all colourings of each labelled tree.
    acc=[Fraction(0) for _ in range(k)]
    for T in nx.nonisomorphic_trees(k):
        deg=dict(T.degree())
        if max(deg.values())>3: continue
        t=sum(d==3 for d in deg.values())
        aut=sum(1 for _ in nx.algorithms.isomorphism.GraphMatcher(T,T).isomorphisms_iter())
        E=list(T.edges())
        for x in range(1,k):
            s,tt,u=params(k,x)
            if t!=tt: continue
            for J in combinations(E,x):
                c={v:0 for v in T}
                for a,b in J: c[a]+=1;c[b]+=1
                if any(c[v] for v in T if deg[v]==3): continue
                if k>=3 and sum(c[v] for v in T if deg[v]==1)!=min(t+2,x): continue
                if sum(c[v]==2 for v in T if deg[v]==2)!=u: continue
                acc[x]+=Fraction(factorial(3*k-x),aut*2**(t+2))
    for x in range(1,k):
        assert acc[x]==closed(k,x),(k,x,acc[x],closed(k,x))
    return k-1

if __name__=='__main__':
    total=0
    for k in range(2,13):
        total+=brute(k)
        print('k =',k,':',k-1,'parameter pairs agree')
    print(total,'parameter pairs agree exactly')
