#!/usr/bin/env python3
"""Exact Gaussian-integer boundary tests. Requires networkx graph atlas."""
from fractions import Fraction as Q
from itertools import combinations
from math import lcm
from functools import lru_cache
import networkx as nx

def mul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def scale(a,s):return (a[0]*s,a[1]*s)

def submasks(M):
    I=M
    while True:
        yield I
        if not I:return
        I=(I-1)&M

def bits(M):
    while M:
        b=M&-M;yield b.bit_length()-1;M-=b

def isclawfree(G):
    return not any(not any(G.has_edge(a,b) for a,b in combinations(t,2)) for v in G for t in combinations(G[v],3))

def check_graph(G):
    n=len(G); allmask=(1<<n)-1
    nb=[sum(1<<j for j in G[i]) for i in range(n)]
    independent=[I for I in range(1<<n) if all(not(nb[i]&I) for i in bits(I))]
    N={I:sum(1<<v for v in range(n) if nb[v]&I) for I in independent}
    count=zero=0
    for S in range(1,1<<n):
        if n==7 and S not in N:continue
        components=[sorted(C) for C in nx.connected_components(G.subgraph(list(bits(S))))]
        y=[Q(0)]*n; Cmask=[]; valid=True
        for C in components:
            k=len(C); Cmask.append(sum(1<<j for j in C))
            if k==1:y[C[0]]=Q(1)
            elif G.subgraph(C).number_of_edges()==k*(k-1)//2:
                q=Q(k-1,k*k)
                y[C[0]]=(1-q)/(1+q)
                for j in C[1:]:y[j]=Q(2,k)/(1+q)
                assert sum(y[j]**2 for j in C)==1
            elif k==3:
                for j in C:y[j]=Q(3,4) if (nb[j]&Cmask[-1]).bit_count()==2 else Q(1,2)
            else:valid=False;break
        if not valid:continue
        den=lcm(*(q.denominator for q in y));Y=[int(q*den) for q in y];d=den*den
        powers=[d**k for k in range(n+1)]
        for R in range(1<<n):
            X=[den if R>>j&1 else 0 for j in range(n)]
            lam=[(X[j]**2-Y[j]**2,2*X[j]*Y[j]) for j in range(n)]
            @lru_cache(None)
            def Z(M):
                if M==0:return (1,0)
                i=(M&-M).bit_length()-1; rem=M^(1<<i);rest=rem&~nb[i]
                return add(scale(Z(rem),d),scale(mul(lam[i],Z(rest)),powers[(rem^rest).bit_count()]))
            actual=Z(allmask)==(0,0)
            todo=[C for C in Cmask if not (C&R)]
            expected=not any(all(N[I]&C for C in todo) for I in submasks(R) if I in N)
            assert actual==expected,(G.edges,S,R,y,actual,expected)
            count+=1;zero+=actual
    return count,zero

def main():
    totals=[0,0]; graphs=0
    for G in nx.graph_atlas_g():
        if not G or not isclawfree(G):continue
        a,b=check_graph(G);totals[0]+=a;totals[1]+=b;graphs+=1
    print(f'{graphs} claw-free atlas graphs; {totals[0]} exact boundary tests; {totals[1]} zeros; all passed')
if __name__=='__main__':main()
