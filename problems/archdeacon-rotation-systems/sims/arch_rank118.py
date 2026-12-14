#!/usr/bin/env python3
"""Finite modular rank witness for the 24-neighbor nonpeelable tournament.
All entries are exact reductions of rational moments, with denominators
invertible modulo p. A rank lower bound modulo p is a rational rank lower bound.
"""
from collections import Counter
from itertools import combinations
P=1000003

def rank_mod(rows,n,p=P):
    a=[[x%p for x in row] for row in rows];rank=0
    for col in range(n):
        pivot=next((i for i in range(rank,len(a)) if a[i][col]),None)
        if pivot is None:continue
        a[rank],a[pivot]=a[pivot],a[rank]
        v=pow(a[rank][col],-1,p)
        a[rank]=[x*v%p for x in a[rank]]
        for i in range(rank+1,len(a)):
            if a[i][col]:
                k=a[i][col];a[i]=[(x-k*y)%p for x,y in zip(a[i],a[rank])]
        rank+=1
    return rank

def tournament():
    reverse={(0,7),(1,2),(2,3),(4,6)}
    def edge(i,j):
        if i==j:return 0
        if i//3==j//3:return 1 if (j-i)%3==1 else -1
        a,b=i//3,j//3
        return (1 if a<b else -1)*(-1 if tuple(sorted((a,b))) in reverse else 1)
    return [[edge(i,j) for j in range(24)] for i in range(24)]

def graph_certificate(rho,pairs):
    r=len(pairs); a,b=zip(*pairs)
    assert sorted(a+b)==list(range(2*r))
    edges=[]
    for i,j in combinations(range(r),2):
        if rho[a[i]][a[j]]-rho[a[i]][b[j]]-rho[b[i]][a[j]]+rho[b[i]][b[j]]==0:
            edges.append((i,j))
            for k,l in [(i,j),(j,i)]:
                assert rho[a[k]][b[k]]+rho[b[k]][a[l]]-rho[a[k]][a[l]]!=0
    adj=[set() for _ in range(r)]
    for i,j in edges:adj[i].add(j);adj[j].add(i)
    todo=set(range(r));c=0
    while todo:
        c+=1; q=[todo.pop()]
        while q:
            for j in adj[q.pop()]&todo:todo.remove(j);q.append(j)
    todo=set(range(r));d=0
    while todo:
        i=min(todo,key=lambda i:len(adj[i]&todo));d=max(d,len(adj[i]&todo));todo.remove(i)
    return len(edges),c,d,2*(len(edges)-r+c)

def nd_rank(rho,z,s,p=P):
    r=len(z)//2; n=2*r; k=s+r-1
    v=[]
    for a in range(n):
        x=1
        for b in range(n):
            if a!=b:x=x*(z[a]-z[b])%p
        v.append(pow(x,-1,p))
    V=[[pow(x,i,p) for x in z] for i in range(k+1)]
    A=[[rho[a][b]*v[a]*v[b]*(z[a]-z[b])%p for b in range(n)] for a in range(n)]
    T=[[sum(V[i][a]*A[a][b] for a in range(n))%p for b in range(n)] for i in range(k+1)]
    M=[[sum(T[i][b]*V[j][b] for b in range(n))%p for j in range(k+1)] for i in range(k+1)]
    rows=[[M[i+u][j+w] for i in range(s+1) for j in range(s+1)] for u in range(r) for w in range(r)]
    return rank_mod(rows,(s+1)**2,p)

def main():
    rho=tournament();n=len(rho);r=n//2
    m=min(max(Counter(rho[i][j]+rho[j][k]-rho[i][k] for k in range(n) if k not in (i,j)).values()) for i,j in combinations(range(n),2))
    assert m==14
    pairs=[(6,16),(8,15),(2,17),(9,23),(1,12),(7,21),(5,18),(3,22),(0,19),(4,20),(10,13),(11,14)]
    cert=graph_certificate(rho,pairs)
    print('Minimum pair-modal multiplicity:',m,'r:',r)
    print('Zero edges, components, degeneracy, generic nullity bound:',cert)
    assert cert==(18,1,3,14)
    result=nd_rank(rho,list(range(1,n+1)),r-2)
    print('Exact modular ND rank:',result,'/',(r-1)**2)
    assert result==(r-1)**2
if __name__=='__main__':main()
