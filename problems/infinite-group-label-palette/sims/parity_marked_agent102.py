"""Exact (not affine lower-bound) parity table of cactus decorations.
Each table bit records the attainable root partial XOR for fixed final root XOR.
"""
from collections import defaultdict,deque,Counter
from itertools import product
from functools import cache
from dataclasses import dataclass
N=8;C=3;FULL=(1<<N)-1;E=(1,2,4)

def bits(a):
    while a:
        b=a&-a;a-=b;yield b.bit_length()-1

def sub(A,B):return all(a&b==a for a,b in zip(A,B))

def insert(L,F):
    if any(sub(G,F) for G in L):return False
    L[:]=[G for G in L if not sub(F,G)];L.append(F);return True

LEAF=(1,)*N
@cache
def xor_sum(a,b):return sum(1<<v for v in set(u^w for u in bits(a) for w in bits(b)))
@cache
def merge(A,B):return tuple(xor_sum(a,b) for a,b in zip(A,B))
@cache
def feasible(F,p):
    return sum(1<<v for v in range(N) if F[v]>>(v^p)&1)
@cache
def bridge(F):
    ok=[feasible(F,e) for e in E]
    return tuple(sum(1<<e for e,a in zip(E,ok) if a&~(1<<v)) for v in range(N))
@cache
def trans(F,marked=False):
    ok={(x,y):feasible(F,E[x]^E[y]) for x,y in product(range(C),repeat=2)}
    return tuple(sum((ok[x,y]&~(1<<p))<<(y*N) for y in range(C) if not marked or x!=y) for x in range(C) for p in range(N))
@cache
def close(A,marked=False):
    out=[]
    for p in range(N):
        vals={E[x]^E[y] for x,y in product(range(C),repeat=2) if (not marked or x!=y) and A[x*N+p]&((FULL^(1<<p))<<(y*N))}
        out.append(sum(1<<v for v in vals))
    return tuple(out)
@cache
def comp(A,B):
    out=[]
    for a in A:
        m=0
        for j in bits(a):m|=B[j]
        out.append(m)
    return tuple(out)

def accept(F):return bool(feasible(F,0))

def roots(B,originB):
    R={0:[LEAF],1:[],2:[]};orig={(0,LEAF):()};q=deque([(0,LEAF)])
    while q:
        s,F=q.popleft()
        if F not in R[s]:continue
        for t,gs in B.items():
            for G in gs:
                H=merge(F,G);sp=min(2,s+t)
                w=orig[s,F]+(originB[t,G],)
                if sp==2 and not accept(H):return None,w
                if insert(R[sp],H):orig[sp,H]=w;q.append((sp,H))
    return R,orig

def walks(T,M,ot,om,maxmarks):
    # W[j] = at least two interior vertices and exactly j marked vertices.
    # Marks are independent choices on the cycle. None signifies arbitrary number.
    n=maxmarks
    L=[[] for _ in range(n+1)];origin={};q=deque()
    def put(j,A,w):
        if insert(L[j],A):origin[j,A]=w;q.append((j,A))
    for a,As,oa in ((0,T,ot),(1,M,om)):
        for b,Bs,ob in ((0,T,ot),(1,M,om)):
            if a+b>n:continue
            for A,B in product(As,Bs):put(a+b,comp(A,B),(oa[A],ob[B]))
    while q:
        j,A=q.popleft()
        if A not in L[j]:continue
        for b,Bs,ob in ((0,T,ot),(1,M,om)):
            if j+b>n:continue
            for B in Bs:put(j+b,comp(A,B),origin[j,A]+(ob[B],))
    return L,origin

def discover(maxmarks=1,rootmark=True,extra_rootmark=False):
    B={1:[bridge(LEAF)],2:[]};oB={(1,B[1][0]):('b',())}
    for rnd in range(50):
        R,oR=roots(B,oB)
        if R is None:
            print('FAIL',rnd,'root witness',oR,flush=True);return False,oR
        T=[];M=[];ot={};om={};B2={1:[],2:[]};oB2={}
        for s,fs in R.items():
            for F in fs:
                G=bridge(F);t=min(2,s+1)
                if insert(B2[t],G):oB2[t,G]=('b',oR[s,F])
                A=trans(F)
                if insert(T,A):ot[A]=(False,oR[s,F])
                A=trans(F,True)
                if insert(M,A):om[A]=(True,oR[s,F])
        W,oW=walks(T,M,ot,om,maxmarks)
        for j,ws in enumerate(W):
            # either fixed root mark in every cycle, or root mark only when no interior mark.
            rmark=rootmark or (extra_rootmark and j==0)
            for A in ws:
                G=close(A,rmark)
                if insert(B2[2],G):oB2[2,G]=('c',rmark,oW[j,A])
        for t,gs in B.items():
            for G in gs:
                if insert(B2[t],G):oB2[t,G]=oB[t,G]
        print(rnd,'R',list(map(len,R.values())),'B',list(map(len,B2.values())),'T/M',len(T),len(M),'W',list(map(len,W)),flush=True)
        if all(set(B[k])==set(B2[k]) for k in B):
            # independent exhaustive coverage verification
            count=Counter()
            assert any(sub(G,LEAF) for G in R[0]);count['leaf']+=1
            for s,fs in R.items():
                for F in fs:
                    if s==2:assert accept(F);count['accept']+=1
                    assert any(sub(G,bridge(F)) for G in B[min(2,s+1)]);count['bridge']+=1
                    assert any(sub(A,trans(F)) for A in T);count['ordinary']+=1
                    assert any(sub(A,trans(F,True)) for A in M);count['marked']+=1
                    for t,gs in B.items():
                        for G in gs:assert any(sub(H,merge(F,G)) for H in R[min(2,s+t)]);count['merge']+=1
            for a,As in ((0,T),(1,M)):
                for b,Bs in ((0,T),(1,M)):
                    if a+b<=maxmarks:
                        for A,D in product(As,Bs):assert any(sub(H,comp(A,D)) for H in W[a+b]);count['pair']+=1
            for j,ws in enumerate(W):
                for A in ws:
                    rmark=rootmark or (extra_rootmark and j==0)
                    assert any(sub(G,close(A,rmark)) for G in B[2]);count['close']+=1
                    for b,Bs in ((0,T),(1,M)):
                        if j+b<=maxmarks:
                            for D in Bs:assert any(sub(H,comp(A,D)) for H in W[j+b]);count['extend']+=1
            print('PASS',dict(count),sum(count.values()),flush=True);return True,(R,B,T,M,W)
        B,oB=B2,oB2
    raise RuntimeError('no closure')

def graph(w):
    edges=[];marks=[];n=1
    def add(r,w):
        nonlocal n
        for b in w:
            if b[0]=='b':
                v=n;n+=1;edges.append((r,v));add(v,b[1])
            else:
                _,rmark,inter=b;vs=[r]
                for m,d in inter:
                    v=n;n+=1;vs.append(v);add(v,d)
                es=[len(edges)+i for i in range(len(vs))]
                edges.extend(zip(vs,vs[1:]+vs[:1]))
                for j,m in enumerate([rmark]+[m for m,d in inter]):
                    if m:marks.append((es[j-1],es[j]))
    add(0,w);return n,edges,marks

if __name__=='__main__':
    import sys
    k=int(sys.argv[1]) if len(sys.argv)>1 else 1
    root=bool(int(sys.argv[2])) if len(sys.argv)>2 else True
    ok,w=discover(k,root,not root)
    if not ok:print(graph(w))
