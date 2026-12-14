#!/usr/bin/env python3
"""Exact quotient/degree checks for the sharp three-tight-set family."""
from itertools import combinations
from fractions import Fraction

def graph(q):
    assert q>=9 and q%2==1
    p=4*q+2; P={i:list(range(1+i*p,1+(i+1)*p)) for i in range(3)}
    Q={ij:list(range(1+3*p+j*q,1+3*p+(j+1)*q)) for j,ij in enumerate(combinations(range(3),2))}
    E=set(); ext=set(); a=(q+1)//2
    for i in P:E.update(combinations(P[i],2))
    for ij in Q:E.update(combinations(Q[ij],2))
    blocks={}
    for i in P:
        start=0
        for j in range(3):
            if i==j:continue
            blocks[i,'P',j]=P[i][start:start+a];start+=a
        for j in range(3):
            if i==j:continue
            blocks[i,'Q',j]=P[i][start:start+q];start+=q
        hub=P[i][start:start+q+1];start+=q+1
        assert start==p
        ext.update((0,v) for v in hub)
    for i,j in combinations(range(3),2):
        ext.update(tuple(sorted(e)) for e in zip(blocks[i,'P',j],blocks[j,'P',i]))
        ext.update(tuple(sorted(e)) for e in zip(blocks[i,'Q',j],Q[i,j]))
        ext.update(tuple(sorted(e)) for e in zip(blocks[j,'Q',i],Q[i,j]))
    for vertices in Q.values():ext.update((0,v) for v in vertices)
    E|=ext
    return P,Q,E,ext

def verify(q):
    P,Q,E,ext=graph(q);p=4*q+2;n=15*q+7;k=n//2;M=6*q+3
    D=[0]*n
    for u,v in ext:D[u]+=1;D[v]+=1
    assert D[0]==M and all(D[u]==1 for T in P.values() for u in T) and all(D[u]==3 for T in Q.values() for u in T)
    classes=[set(P[i]) for i in range(3)]+[set(Q[ij]) for ij in sorted(Q)]+[{0}]
    h=Fraction(1000)
    for mask in range(1,128):
        T=set().union(*(classes[i] for i in range(7) if mask>>i&1));z=(mask>>6)&1;a=sum((mask>>i)&1 for i in range(3));b=sum((mask>>i)&1 for i in range(3,6));e=sum(bool(mask>>i&1) and bool(mask>>(3+j)&1) for j,ij in enumerate(sorted(Q)) for i in ij)
        size=a*p+b*q+z;assert len(T)==size
        cut=sum((u in T)!=(v in T) for u,v in ext)
        calc=((q+1)//2)*a*(3-a)+q*(2*a+2*b-2*e)+(q+1)*(a if not z else 3-a)+q*(b if not z else 3-b)
        assert cut==calc
        assert (size<=k)==(a<=1)
        if size<=k:
            h=min(h,Fraction(cut,size));assert cut>=size and cut>=M*z
    assert h==1
    for i in range(3):
        S={0}|set(P[i])|set().union(*(set(Q[ij]) for ij in Q if i in ij));assert len(S)==M<=k
        assert sum((u in S)!=(v in S) for u,v in E)==M
    assert Fraction(q,2)-3>=1 and q*(q+3)>=M
    print('q',q,'n',n,'edges',len(E),'h',h,'M',M,'ratio',Fraction(M,k))
if __name__=='__main__':
    for q in [9,11,15,29,101]:verify(q)
