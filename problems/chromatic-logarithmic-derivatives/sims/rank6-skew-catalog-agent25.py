#!/usr/bin/env python3
"""Complete connected cubic multigraph catalogue and independent profile counts."""
import argparse
import time
from collections import Counter

def canonical(n,E):
    A=[[0]*n for _ in range(n)]
    for u,v in E:
        A[u][v]+=1
        if u!=v:A[v][u]+=1
    def refine(P):
        while True:
            Q=[]
            for C in P:
                bins={}
                for i in C:
                    s=(A[i][i],)+tuple(tuple(sorted(A[i][j] for j in D)) for D in P)
                    bins.setdefault(s,[]).append(i)
                Q.extend(tuple(bins[k]) for k in sorted(bins))
            Q=tuple(Q)
            if len(Q)==len(P):return Q
            P=Q
    def rec(P):
        P=refine(P)
        if len(P)==n:
            order=[C[0] for C in P]
            return tuple(A[i][j] for a,i in enumerate(order) for j in order[a:])
        k=min((len(C),i) for i,C in enumerate(P) if len(C)>1)[1]
        C=P[k]
        return min(rec(P[:k]+((i,),tuple(j for j in C if j!=i))+P[k+1:]) for i in C)
    return rec((tuple(range(n)),))

def decode(n,key):
    out=[];k=0
    for i in range(n):
        for j in range(i,n):out.extend([(i,j)]*key[k]);k+=1
    return out

def expand(n,E):
    a,b=n,n+1;p=len(E)
    for i,(u,v) in enumerate(E):
        yield E[:i]+E[i+1:]+[(u,a),(v,a),(a,b),(b,b)]
        yield E[:i]+E[i+1:]+[(u,a),(a,b),(a,b),(b,v)]
        for j in range(i+1,p):
            x,y=E[j]
            yield [e for k,e in enumerate(E) if k not in (i,j)]+[(u,a),(v,a),(x,b),(y,b),(a,b)]

def simple_kernel(E):
    return len(set(E))==len(E) and all(u!=v for u,v in E)

def generate(maxn):
    G=[[(0,1)]*3,[(0,0),(0,1),(1,1)]]
    for n in range(2,maxn,2):
        t=time.monotonic();D={}
        for E in G:
            for H in expand(n,E):
                k=canonical(n+2,H)
                if k not in D:D[k]=decode(n+2,k)
        G=list(D.values())
        print('GEN',n+2,len(G),'simple',sum(map(simple_kernel,G)),'seconds',time.monotonic()-t,flush=True)
    return [E for E in G if simple_kernel(E)]+[E for E in G if not simple_kernel(E)]

def contract(E,v,u,w):
    assert u<w
    F=[];done=False
    def f(x):
        if x==w:x=u
        return x-(x>w)
    for a,b in E:
        if not done and (a,b)==(u,w):done=True;continue
        F.append(tuple(sorted((f(a),f(b)))))
    assert done
    return F

def good(E,v):
    if any(u==w for u,w in E):return False
    if any(sum(((s>>u)&1)!=((s>>w)&1) for u,w in E)<3 for s in range(1,1<<(v-1))):return False
    for x in range(v):
        seen={int(x==0)}
        while True:
            nxt=seen|{w for u,w in E if x not in (u,w) and u in seen}|{u for u,w in E if x not in (u,w) and w in seen}
            if nxt==seen:break
            seen=nxt
        if len(seen)!=v-1:return False
    return True
if __name__=='__main__':
    G=generate(10);assert len(G)==388
    for v in range(10,5,-1):
        A=[E for E in G if good(E,v)]
        print('GOOD',v,len(G),len(A),flush=True)
        with open(f'kernels-{v}.txt','w') as f:
            print(len(A),v,v+5,file=f)
            for E in A:print(' '.join(str(i) for e in E for i in e),file=f)
        if v==6:break
        D={}
        for E in G:
            for u,w in set(E):
                if u==w:continue
                F=contract(E,v,u,w);key=canonical(v-1,F)
                if key not in D:D[key]=decode(v-1,key)
        G=list(D.values())
