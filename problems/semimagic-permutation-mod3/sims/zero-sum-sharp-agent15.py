#!/usr/bin/env python3
"""Exact restricted-flow test and min-cut certificates, Python 3 + NetworkX."""
from random import Random
import networkx as nx
from itertools import product

def transpose(A): return [list(x) for x in zip(*A)]
def neg(A): return [[-x for x in row] for row in A]
def counts(A): return [(row.count(1),row.count(-1),row.count(0)) for row in A]

def check(A, exceptional=None, negative=False):
    n=len(A); assert n%3==2 and n>=8
    cc=counts(A)+counts(transpose(A)); assert all((p-q)%3==0 for p,q,z in cc)
    G=nx.DiGraph(); s,t=6*n,6*n+1; G.add_nodes_from(range(t+1)); T=0
    def add(x,y,c):
        if c>0: G.add_edge(x,y,capacity=c)
    caps=[]; zedges=set()
    for i,(p,q,z) in enumerate(cc):
        supply=(p-q-3)//3*(1 if i<n else -1)
        if supply>0: add(s,i,supply);T+=supply
        else: add(i,t,-supply)
        a=p//3 if z==0 or (exceptional is not None and i==n+exceptional) else (p+2)//3
        caps.append(a); v=i%n
        if i<n:
            add(i,2*n+v,a)
            if negative: add(2*n+v,4*n+v,int(z>=2))
            else: add(4*n+v,i,int(z>=2 or (exceptional is not None and i==0)))
        else:
            add(3*n+v,i,a)
            if negative: add(5*n+v,3*n+v,int(z>=2))
            else: add(i,5*n+v,int(z>=2 or (exceptional is not None and v==exceptional)))
    for i,j in product(range(n),repeat=2):
        if A[i][j]==1: add(2*n+i,3*n+j,1)
        elif A[i][j]==-1: add(n+j,i,1)
        elif (exceptional is None and cc[i][2]>=2 and cc[n+j][2]>=2) or (exceptional is not None and (i,j)==(0,exceptional)):
            zedges.add((i,j))
            if negative: add(4*n+i,5*n+j,1)
            else: add(5*n+j,4*n+i,1)
    val,fl=nx.maximum_flow(G,s,t)
    if val==T:
        B=[row[:] for row in A]
        for i,j in product(range(n),repeat=2):
            if fl[2*n+i].get(3*n+j): B[i][j]-=3
            if fl[n+j].get(i): B[i][j]+=3
            if negative and fl[4*n+i].get(5*n+j): B[i][j]-=3
            if not negative and fl[5*n+j].get(4*n+i): B[i][j]+=3
        assert all(sum(x)==3 and sum(-min(0,v) for v in x)<=2*(n//3) for x in B+transpose(B))
        assert all((B[i][j]-A[i][j])%3==0 for i,j in product(range(n),repeat=2))
        return True,B
    if negative: return False,None
    val,(L,H)=nx.minimum_cut(G,s,t); assert val<T
    I={i for i in range(n) if i in L}; J={j for j in range(n) if n+j in H}; R=set(range(n))-I; C=set(range(n))-J
    U={i for i in I if 2*n+i in H}; V={j for j in J if 3*n+j in L}; X=I-U;Y=J-V
    Z=nx.Graph(); Z.add_nodes_from(R,bipartite=0); Z.add_nodes_from([n+j for j in C],bipartite=1); Z.add_edges_from((i,n+j) for i,j in zedges if i in R and j in C)
    mm=nx.algorithms.bipartite.maximum_matching(Z,top_nodes=R); m=len(mm)//2
    cover=nx.algorithms.bipartite.to_vertex_cover(Z,mm,top_nodes=R);assert len(cover)==m
    x=len(R&cover);y=len({n+j for j in C}&cover)
    rr=len(R)-x;dd=len(C)-y
    def e(v,F,K):return sum(A[i][j]==v for i in F for j in K)
    W=e(1,U,C)+e(1,R,V)+e(1,U,V)+2*e(1,X,Y)+e(-1,I,J)+e(1,R,C)+2*e(-1,R,C)
    D=sum(cc[i][0]-3*caps[i] for i in U)+sum(cc[n+j][0]-3*caps[n+j] for j in V)-W-3*(len(I)+len(J)-n+m)
    assert D==3*(T-val),(D,T-val)
    assert D>=3
    assert not (U and V)
    assert U or V
    if V:
        assert exceptional is None
        A=transpose(A); I,J,U,V,R,C,X,Y=J,I,V,U,C,R,Y,X
        rr,dd=dd,rr
        cc=counts(A)+counts(transpose(A))
    assert U and not V
    full=[i for i in range(n) if cc[i][2]==0]
    g=sum(set(j for j in range(n) if A[i][j]==1)==J for i in full); F=len(full); b=len(J)
    assert b%3==1 and 2*g-F>=3*b,(n,g,F,b,rr,dd)
    if exceptional is None:
        assert rr<=1 and dd>=2
        assert 2*g-F>=3*(n-dd+1-rr)
    return False,(g,F,b,rr,dd)

def matrix(n,rng,g):
    p=rng.randrange(1,n,3); temp=[1]*p+[-1]*(n-p); rng.shuffle(temp)
    A=[temp[:] for _ in range(g)]
    density=rng.uniform(.25,1)
    for i in range(g,n-1):
        row=[rng.choice([-1,1]) if rng.random()<density else 0 for _ in range(n-1)]
        row.append((-sum(row)+1)%3-1);A.append(row)
    A.append([(-sum(row[j] for row in A)+1)%3-1 for j in range(n)])
    return A

def exceptional_matrix(n,rng):
    k=n//3; loads=[0]*(n-1); A=[[0]*n]+[[-1]*n for _ in range(n-1)]
    ds=[5]*(2*k)+[2]*(n-2*k);rng.shuffle(ds)
    for j,d in enumerate(ds):
        inds=list(range(n-1));rng.shuffle(inds);inds.sort(key=lambda i:loads[i])
        for i in inds[:d]: A[i+1][j]=1;loads[i]+=1
    assert set(loads)=={4};return A

def obstruction(n):
    assert n>=26 and n%3==2
    return [[1,-1]+[-1]*(n-2) if i<6 else [0,0]+([-1] if i==6 else [1])*(n-2) for i in range(n)]

if __name__=='__main__':
    rng=Random(20261201);tested=failed=exceptional_count=0
    for n in range(8,24,3):
        for _ in range(300):
            A=matrix(n,rng,rng.randrange(n)); rows=counts(A);cols=counts(transpose(A))
            if any(z==n for p,q,z in rows+cols) and (all(z==1 for p,q,z in rows) or all(z==1 for p,q,z in cols)):
                continue
            f,_=check(A);h,_=check(neg(A));assert f or h
            failed+=not f or not h;tested+=1
        for _ in range(15):
            A=exceptional_matrix(n,rng)
            for j in (0,n-1):
                f,_=check(A,j);h,_=check(neg(A),j);assert f or h
                failed+=not f or not h;exceptional_count+=1
        print(n,'checked',tested,'exceptional',exceptional_count,'one sign failed',failed,flush=True)
    for n in range(26,42,3):
        A=obstruction(n)
        f,c=check(A);h,d=check(neg(A));assert not f and not h
        u,_=check(A,negative=True);v,_=check(neg(A),negative=True)
        print(n,'both fail',c,d,'negative correction feasibility',u,v,flush=True)
