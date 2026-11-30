#!/usr/bin/env python3
"""Exact polynomial replay for explicit chromatic-root constructions; no dependencies."""
from itertools import combinations

def trim(p):
    p=list(p)
    while len(p)>1 and not p[-1]: p.pop()
    return p

def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i]+=x
    for i,x in enumerate(b): c[i]+=x
    return trim(c)

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return trim(c)

def power(a,n):
    b=[1]
    for _ in range(n): b=mul(b,a)
    return b

def scale(a,c): return trim([c*x for x in a])

def quotient(a,b):
    assert b[-1]==1 and len(a)>=len(b)
    a=trim(a); c=[0]*(len(a)-len(b)+1)
    for k in range(len(c)-1,-1,-1):
        c[k]=a[k+len(b)-1]
        for j,x in enumerate(b): a[k+j]-=c[k]*x
    assert not any(a),a
    return trim(c)

def witness(nodes,sizes,D,classes,factor,expected):
    L=sum(sizes); pos=[0]*len(sizes); miss=[0]*L
    off=[sum(sizes[:j]) for j in range(len(sizes))]
    allowed=[]; c0=sum(c for s,c in classes); T=c0+D
    for s,c in classes:
        assert c>=0 and all(0<=a<=b for a,b in zip(s,sizes))
        for _ in range(c):
            forbidden=set()
            for j,n in enumerate(s):
                for a in range(n):
                    idx=off[j]+(pos[j]+a)%sizes[j]
                    forbidden.add(idx); miss[idx]+=1
                pos[j]=(pos[j]+n)%sizes[j]
            allowed.append(forbidden)
    leaf_nodes=[r for r,l in zip(nodes,sizes) for _ in range(l)]
    private=[D+1-r+m for r,m in zip(leaf_nodes,miss)]
    assert min(private)>=0
    N=c0+sum(private); shift=N-T
    assert shift>0
    Q=[1]
    for r,l in zip(nodes,sizes): Q=mul(Q,power([-r,1],l))
    F=mul([-T,1],Q)
    for s,c in classes:
        P=[1]
        for r,l,a in zip(nodes,sizes,s):
            P=mul(P,mul(power([1-r,1],a),power([-r,1],l-a)))
        F=add(F,scale(P,c))
    assert (N,L+1,shift,private,quotient(F,factor))==expected
    edges={tuple(sorted(e)) for e in combinations(range(L+1,L+1+N),2)}
    edges.update((0,i+1) for i in range(L))
    for i,forbidden in enumerate(allowed):
        u=L+1+i
        edges.update((v+1,u) for v in forbidden)
    u=L+1+c0
    for i,count in enumerate(private):
        for _ in range(count):
            edges.add((0,u))
            edges.update((v+1,u) for v in range(L) if v!=i)
            u+=1
    assert u==N+L+1
    for i,r in enumerate(leaf_nodes):
        assert N-sum((i+1,u) in edges for u in range(L+1,L+1+N))==T+1-r
    assert sum((0,u) in edges for u in range(L+1,L+1+N))==N-c0
    assert N>0 and any(v<=L<u for v,u in edges)
    print(f"factor={factor} clique={N} vertices={N+L+1} edges={len(edges)} shift={shift} quotient={quotient(F,factor)}")
    return edges

if __name__=='__main__':
    witness([-1,1],[6,5],-5,[((0,1),2),((0,5),2),((1,0),5),((1,1),1),((1,4),1),((2,0),2),((2,2),1),((3,5),1),((6,2),1)], [1,0,0,0,1], (21,12,10,[1,1,1,1,0,0,1,0,0,0,0],[-7,9,-29,-44,71,117,48,6,1]))
    witness([-1,0,2],[1,6,1],-4,[((0,1,0),1),((0,1,1),2),((0,2,1),1),((0,5,0),1),((0,6,1),2),((1,0,0),2),((1,1,0),1)], [-1,-1,0,0,1], (16,9,10,[1,1,1,1,1,1,0,0],[2,12,27,25,3,1]))
    for N,l,p,expected in [(5,4,[1,0,1],[5,-4,1]),(9,3,[3,0,1],[-3,1])]:
        F=add(power([-1,1],l),[(N-1)*(-1)**l])
        assert quotient(F,p)==expected
        B=quotient(add(power([-1,1],l),[-(-1)**l]),[0,1])
        print(f"unshifted factor={p} vertices={1+N*l} edges={N*(N-1)//2+N*l} B={B} quotient={expected}")
