#!/usr/bin/env python3
"""Exact finite certificates for the finite-group k=4 theorem.
Uses the adjacent k=3 certificate and only the Python standard library.
The proof of completeness is in four-stable-agent35.md.
"""
import importlib.util
from pathlib import Path
from itertools import combinations
spec=importlib.util.spec_from_file_location(
    "three",Path(__file__).with_name("nonabelian-three-stable-certificate-agent35.py"))
m=importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)

def abelian(d):
    G=m.cyc(1)
    for x in d:
        G=m.direct(G,m.cyc(x))
    return G

def graph(T,A):
    i=m.inv(T)
    D=frozenset(T[i[x]][y] for x in A for y in A)
    return tuple(sum(1<<T[d][v] for d in D) for v in range(len(T)))

def witness(T,A,B,C):
    assert len(set(A))==4 and len(B)!=len(C)
    N=graph(T,A)
    for S in (B,C):
        assert len(set(S))==len(S)
        mask=sum(1<<v for v in S)
        dom=0
        for v in S:
            assert (N[v]&mask).bit_count()==1
            dom|=N[v]
        assert dom==(1<<len(T))-1

def stable(T,full=False):
    if len(T)<12 and not full:
        return True
    i=m.inv(T)
    cache={}
    def sizes(A):
        D=frozenset(T[i[x]][y] for x in A for y in A)
        if D not in cache:
            N=tuple(sum(1<<T[d][v] for d in D) for v in range(len(T)))
            cache[D]=m.spectra(N)
        return cache[D]
    for X in combinations(range(1,len(T)),3):
        A=(0,)+X
        S=sizes(A)
        if len(S)!=1 or (full and sizes(tuple(i[x] for x in A))!=S):
            return False
    return True

def check_abelian():
    # Coordinates in lexicographic order, identity label 0.
    W=[
        ((2,6),(0,1,6,7),[0,2,10],[0,3]),
        ((15,),(0,1,2,4),[0,5,10],[0,6]),
        ((2,2,4),(0,1,4,8),[0,2,13,15],[0,6]),
        ((2,8),(0,1,2,9),[0,3,14],[0,4,10,14]),
        ((4,4),(0,1,2,4),[0,5,10,15],[0,8]),
        ((3,6),(0,1,2,6),[0,3],[0,7,15]),
        ((2,10),(0,1,2,10),[0,4,17],[0,5]),
        ((5,5),(0,1,2,5),[0,6,12,18,24],[0,6,12,19]),
        ((3,3,3),(0,1,3,9),[0,4,8],[0,4,14,24]),
        ((3,9),(0,1,2,9),[0,3,6],[0,3,13,24]),
        ((7,7),(0,1,2,7),[0,3,11,19,21,31,35,39],[0,3,11,19,21,32,35]),
        ((11,11),(0,1,2,11),
         [0,3,6,18,24,30,36,42,44,48,56,60,63,68,75,80,83,87,95,99,102,107],
         [0,3,6,18,24,30,36,42,44,48,56,60,63,68,75,80,83,87,99,102,105])
    ]
    for d,A,B,C in W:
        witness(abelian(d),A,B,C)
        print("abelian obstruction",d,len(B),len(C))

def check_order16():
    parents=[m.cyc(8),abelian((4,2)),abelian((2,2,2)),
             m.semidirect(4,2,3),m.quaternion(2)]
    expect=[(1,0),(3,0),(6,1),(3,0),(2,0)]
    for T,(dim,count) in zip(parents,expect):
        H,dims=m.cocycle_representatives(T)
        assert len(H)==dim
        stable_count=0
        for mask in range(1<<dim):
            z=0
            for i,h in enumerate(H):
                if mask>>i&1:
                    z^=h
            E=m.extension(T,z)
            ok=stable(E)
            elem=all(E[x][x]==0 for x in range(len(E)))
            assert ok==elem
            stable_count+=int(ok)
        assert stable_count==count
        print("order 16 extensions",dims,len(H),stable_count,flush=True)

def check_small():
    S3=m.semidirect(3,2,2)
    D10=m.semidirect(5,2,4)
    A4=m.elementary_action(2,2,3,lambda v:(v[1],v[0]^v[1]))
    W=[
        (m.heisenberg(3),(0,1,3,9),[6,24,13,19],[20,6,12]),
        (m.semidirect(9,3,4),(0,1,2,3),[0,4,5,6,20],[6,18,24,26]),
        (m.semidirect(9,2,8),(0,1,2,3),[3,17,9,13],[2,5,8]),
        (m.direct(S3,m.cyc(3)),(0,1,3,7),[16,3,12],[1,10]),
        (m.elementary_action(3,2,2,lambda v:tuple(-x%3 for x in v)),
         (0,1,2,7),[0,3,13,14],[16,2,6]),
        (m.direct(S3,m.cyc(2)),(0,1,2,7),[10,6,2],[8,2]),
        (m.semidirect(3,4,2),(0,1,2,7),[0,8,4],[10,3]),
        (m.direct(D10,m.cyc(2)),(0,1,2,6),[15,3,6,18],[0,19,10]),
        (m.semidirect(5,4,4),(0,1,2,4),[13,3,14],[10,1]),
        (m.semidirect(5,4,2),(0,1,2,4),[0,5,7],[0,6,14,19]),
        (m.semidirect(7,2,6),(0,1,2,4),[1,8,9],[6,1]),
        (m.semidirect(7,3,2),(0,1,2,3),[18,4,10,19],[1,6,11]),
        (m.semidirect(11,2,10),(0,1,2,3),[0,14,6,18,10],[1,6,7,12]),
        (m.semidirect(11,5,3),(0,1,2,5),[30,54,7,5,51,19,17,23,33],
         [0,6,34,8,23,36,7,37])
    ]
    assert not stable(A4)
    for T,A,B,C in W:
        witness(T,A,B,C)
        print("nonabelian obstruction",len(T),A,len(B),len(C))
    for T in (m.semidirect(4,2,3),m.quaternion(2),D10):
        assert stable(T,full=True)
    print("D8, Q8, D10: all four indices equal for every quadruple")

def module_graph(r,c):
    d=len(c)
    n=2**d
    tail=sum(x<<i for i,x in enumerate(c))
    M=[((x<<1)&(n-1))^(tail if x>>(d-1) else 0) for x in range(n)]
    assert len(set(M))==n and M[1]!=1
    assert d==next(k for k in range(1,r) if pow(2,k,r)==1)
    P=[list(range(n))]
    for _ in range(1,r):
        P.append([M[x] for x in P[-1]])
    assert all(M[x]==i for i,x in enumerate(P[-1]))
    def mul(a,b):
        x,i=divmod(a,r)
        y,j=divmod(b,r)
        return (x^P[i][y])*r+(i+j)%r
    def inv(a):
        x,i=divmod(a,r)
        return P[-i%r][x]*r+(-i)%r
    A=(0,1,r,r+1)
    D={mul(inv(a),b) for a in A for b in A}
    Q=[{mul(d,v) for d in D} for v in range(n*r)]
    assert all(v in Q[w] for v,nb in enumerate(Q) for w in nb)
    return Q

def check_modules():
    for r,c,s1,k1,s2,k2 in (
        (5,[1]*4,None,19,0,18),
        (7,[1,1,0],None,13,0,12),
        (11,[1]*10,0,2518,1,2533)
    ):
        Q=module_graph(r,c)
        got=(m.greedy(Q,s1),m.greedy(Q,s2))
        assert got==(k1,k2) and k1!=k2
        print("F2 module obstruction",r,len(Q),got)

if __name__=="__main__":
    check_abelian()
    check_order16()
    check_small()
    check_modules()
    print("All finite k=4 certificates passed.")
