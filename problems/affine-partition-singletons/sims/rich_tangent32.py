#!/usr/bin/env python3
"""Exact finite checks for the PG(2,17) rich-plane tangent identities.
No dependencies, random search, or floating point arithmetic.
"""
from collections import Counter
from itertools import combinations
from math import prod
p = 17
B = [(1,5,6),(0,1,6),(0,1,11),(1,12,2),(1,9,7),(1,16,0),
     (1,5,5),(1,10,11),(1,2,12),(1,14,2),(1,13,10),(0,1,9),
     (1,4,13),(1,3,10),(1,15,11),(1,8,0),(1,8,16),(1,1,10),
     (1,5,1),(1,11,15),(1,5,7),(1,0,3),(1,6,4),(1,16,14),
     (1,0,1),(1,0,6),(1,7,8),(1,10,9),(0,1,4),(1,8,2),(1,5,0)]
PG = [(1,a,b) for a in range(p) for b in range(p)] + [(0,1,a) for a in range(p)] + [(0,0,1)]
E = [(a,b,3-a-b) for a in range(4) for b in range(4-a)]
def dot(x,y): return sum(a*b for a,b in zip(x,y))%p
def cross(x,y): return tuple((x[(i+1)%3]*y[(i+2)%3]-x[(i+2)%3]*y[(i+1)%3])%p for i in range(3))
def scale(x,s): return tuple(a*s%p for a in x)
def norm(x): return scale(x,pow(next(a for a in x if a),-1,p))
def mon(x,e): return prod(a**b for a,b in zip(x,e))%p
def rank(M):
    M = [[a%p for a in row] for row in M]; r=0
    for j in range(len(M[0])):
        k=next((k for k in range(r,len(M)) if M[k][j]),None)
        if k is None: continue
        M[r],M[k]=M[k],M[r]; M[r]=[a*pow(M[r][j],-1,p)%p for a in M[r]]
        for k in range(r+1,len(M)):
            if M[k][j]: M[k]=[(a-M[k][j]*b)%p for a,b in zip(M[k],M[r])]
        r+=1
        if r==len(M): break
    return r
def tangent_rank(B,Q):
    k=next(i for i in range(3) if Q[i]); others=[i for i in range(3) if i!=k]; T={}
    for P in B:
        if P==Q: continue
        t=P[k]*pow(Q[k],-1,p)%p
        uv=[(P[i]-t*Q[i])%p for i in others]
        l=next(a for a in uv if a); a,b=scale(uv,pow(l,-1,p)); t=t*pow(l,-1,p)%p
        T.setdefault((a,b),[]).append(t)
    M=[[sum(t**j for t in s)*a**e*b**(4-j-e)%p for (a,b),s in T.items()]
       for j in range(4) for e in range(5-j)]
    return 18-len(T),rank(M),len(T)
def tangent_weights(B,X):
    return [prod(dot(R,cross(P,X)) for R in B if R!=P)%p for P in B]
def cubic_sums(B,X):
    w=tangent_weights(B,X)
    return [sum(c*mon(P,e) for P,c in zip(B,w))%p for e in E]
def edge_matrix(B):
    """Columns for unordered ordinary secants; expected kernel vector is product weight."""
    cols=[]; weights=[]; edges=[]
    for P,Q in combinations(B,2):
        Y=cross(Q,P); w=prod(dot(S,Y) for S in B if S!=P and S!=Q)%p
        if not w: continue
        U=[mon(P,e) for e in E]; V=[mon(Q,e) for e in E]
        cols.append([Y[k]*(U[i]*V[j]+U[j]*V[i])%p for k in range(3) for i in range(10) for j in range(i,10)])
        weights.append(w);edges.append((P,Q))
    return list(map(list,zip(*cols))),weights,edges
if __name__=='__main__':
    assert len(set(B))==31 and all(P in PG for P in B)
    h=Counter(sum(dot(P,L)==0 for P in B) for L in PG)
    assert h=={1:180,2:63,3:30,4:12,5:18,6:4}; print('line histogram',sorted(h.items()))
    ranks=Counter(tangent_rank(B,Q) for Q in B)
    assert sum(n for (_,r,d),n in ranks.items() if r==d)==27;print('center ranks',sorted(ranks.items()))
    count=sum(any(cubic_sums(B,X)) for X in PG)
    assert count==270;print('cubic identity failures',count,'/ 307')
    assert cubic_sums(B,(1,0,0))[E.index((3,0,0))]==16
    M,w,edges=edge_matrix(B); r=rank(M); vals=[sum(a*b for a,b in zip(row,w))%p for row in M]
    print('ordinary edge rank',r,'/',len(edges),'nonzero weighted coordinates',sum(bool(a) for a in vals))
    assert any(vals)
    assert 251*251>92*679 and 251*251<=93*679
