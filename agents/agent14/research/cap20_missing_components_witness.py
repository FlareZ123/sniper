#!/usr/bin/env python3
"""Exact Kirchhoff witness for a disconnected root-free 11-shore missing graph."""
from fractions import Fraction as F

def solve(A, b):
    n=len(b)
    M=[list(map(F,row))+[F(x)] for row,x in zip(A,b)]
    for c in range(n):
        p=next(r for r in range(c,n) if M[r][c])
        M[c],M[p]=M[p],M[c]
        q=M[c][c]
        M[c]=[x/q for x in M[c]]
        for r in range(n):
            if r==c: continue
            q=M[r][c]
            if q: M[r]=[x-q*y for x,y in zip(M[r],M[c])]
    return [row[-1] for row in M]

def build_graph():
    edges=[]
    missing9={(0,1),(0,2),(0,3),(0,4)}
    for u in range(9):
        for v in range(u+1,9):
            if (u,v) not in missing9: edges.append((u,v))
    missing11=set()
    for a in (9,13):
        missing11.update({(a,a+1),(a,a+2),(a,a+3),(a+1,a+2),(a+1,a+3)})
    missing11.update({(17,18),(17,19),(18,19)})
    for u in range(9,20):
        for v in range(u+1,20):
            if (u,v) not in missing11: edges.append((u,v))
    edges.extend([(1,9),(2,10),(3,13),(4,14)])
    return edges, missing9, missing11

def build_graph6():
    edges=[]
    missing9={(0,1),(0,2),(3,4),(5,6)}
    for u in range(9):
        for v in range(u+1,9):
            if (u,v) not in missing9: edges.append((u,v))
    missing11=set()
    for u in range(9,13):
        for v in range(u+1,13):
            missing11.add((u,v))
    missing11.update({(13,14),(13,15),(13,16),(14,15),(14,16),
                      (17,18),(17,19),(18,19)})
    for u in range(9,20):
        for v in range(u+1,20):
            if (u,v) not in missing11: edges.append((u,v))
    edges.extend([(1,9),(2,10),(3,11),(4,12),(5,13),(6,14)])
    return edges, missing9, missing11

def potentials(edges,target,modified):
    vertices=list(range(1,20))
    ix={v:i for i,v in enumerate(vertices)}
    L=[[F(0) for _ in vertices] for _ in vertices]
    for u,v in edges:
        c=F(6,7) if modified and target in (u,v) else F(1)
        if u: L[ix[u]][ix[u]]+=c
        if v: L[ix[v]][ix[v]]+=c
        if u and v:
            L[ix[u]][ix[v]]-=c
            L[ix[v]][ix[u]]-=c
    rhs=[F(int(v==target)) for v in vertices]
    x=solve(L,rhs)
    return {0:F(0),**dict(zip(vertices,x))}

def analyze(label,edges,root_degree,cut_size):
    deg=[0]*20
    adj=[set() for _ in range(20)]
    for u,v in edges:
        deg[u]+=1;deg[v]+=1
        adj[u].add(v);adj[v].add(u)
    assert deg==[root_degree]+[8]*19
    assert len(edges)==(root_degree+19*8)//2
    seen={0}; stack=[0]
    while stack:
        u=stack.pop()
        for v in adj[u]:
            if v not in seen: seen.add(v);stack.append(v)
    assert len(seen)==20
    assert sum(1 for u,v in edges if u<9<=v)==cut_size
    J0=F(0); Jcross=F(0)
    for target in range(1,20):
        old=potentials(edges,target,False)
        new=potentials(edges,target,True)
        for u,v in edges:
            if target not in (u,v): continue
            other=v if u==target else u
            io=old[target]-old[other]
            inn=F(6,7)*(new[target]-new[other])
            J0+=io*io
            Jcross+=io*inn
    print(label,": vertices=20 edges=",len(edges),"root_degree=",root_degree,"cut=",cut_size)
    print("  J0 =",J0)
    print("  Jcross =",Jcross)
    return J0,Jcross

def main():
    edges4,missing9_4,missing11_4=build_graph()
    edges6,missing9_6,missing11_6=build_graph6()
    assert len(missing9_4)==4 and len(missing11_4)==13
    assert len(missing9_6)==4 and len(missing11_6)==14
    J0_4,Jcross_4=analyze("K=4 two-theta + triangle",edges4,4,4)
    J0_6,Jcross_6=analyze("K=6 K4 + theta + triangle",edges6,6,6)
    A=F(1674427,8769900)
    M=-F(4172173,26309700)
    print("T(20,4) =",19*A+2*M,"margin =",19*A+2*M-Jcross_4)
    print("T(20,6) under linear k/2 slope pattern =",19*A+3*M,
          "margin =",19*A+3*M-Jcross_6)


