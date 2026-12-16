"""Exact bounded-degree robust table closure with one arbitrary cycle mark."""
from collections import defaultdict,deque,Counter
from itertools import product
from functools import cache
from math import gcd
import sys
D=int(sys.argv[1]) if len(sys.argv)>1 else 4
V=[(a,b,c) for a,b,c in product(range(D+1),repeat=3) if a+b+c<=D]
N=len(V);I={v:i for i,v in enumerate(V)};DEG=list(map(sum,V));FULL=(1<<N)-1
E=[(1,0,0),(0,1,0),(0,0,1)]
def plus(v,w):return tuple(a+b for a,b in zip(v,w))
def minus(v,w):return tuple(a-b for a,b in zip(v,w))
def bit(v):return (1<<I[v]) if v in I else 0
def bits(a):
    while a:
        l=a&-a;a-=l;yield l.bit_length()-1
CAP=tuple(sum(1<<j for j,w in enumerate(V) if all(a<=b for a,b in zip(w,v))) for v in V)
ADJ=tuple(sum(1<<j for j,w in enumerate(V) if gcd(*minus(v,w))==1) for v in V)
LEAF=(1,)*N
PRE={};PORT={}
for k in range(3):
    for p in product(range(3),repeat=k):
        c=tuple(p.count(j) for j in range(3));PORT[p]=bit(c)
        for h in range(D+1):
            PRE[h,p]=tuple(bit(minus(v,c)) if h+k==sum(v) else 0 for v in V)
@cache
def padd(a,b):
    out=0
    for u,v in product(bits(a),bits(b)):out|=bit(plus(V[u],V[v]))
    return out
@cache
def merge(F,G):return tuple(padd(a,b)&c for a,b,c in zip(F,G,CAP))
@cache
def feasible(h,F,p):return sum(1<<j for j,(a,b) in enumerate(zip(F,PRE[h,p])) if a&b)
@cache
def bridge(h,F):
    L=[feasible(h,F,(c,)) for c in range(3)]
    return tuple(sum(PORT[(x,)] for x in range(3) if a&L[x])&cap for a,cap in zip(ADJ,CAP))
@cache
def trans(h,F,m):
    L={(x,y):feasible(h,F,(x,y)) for x,y in product(range(3),repeat=2)}
    return tuple(sum((a&L[x,y])<<(y*N) for y in range(3) if not m or x!=y) for x in range(3) for a in ADJ)
@cache
def close(A,m):
    return tuple(sum(1<<j for j in {I[plus(E[x],E[y])] for x,y in product(range(3),repeat=2) if (not m or x!=y) and A[x*N+i]&(a<<(y*N))})&CAP[i] for i,a in enumerate(ADJ))
IMAGE={}
def comp(A,B):
    img=IMAGE.setdefault(B,{0:0});out=[]
    for a in A:
        if a not in img:
            r=0
            for j in bits(a):r|=B[j]
            img[a]=r
        out.append(img[a])
    return tuple(out)
def sub(A,B):return all(a&b==a for a,b in zip(A,B))
def insert(L,F):
    if any(sub(G,F) for G in L):return False
    L[:]=[G for G in L if not sub(F,G)];L.append(F);return True

def roots(B,originB):
    R=defaultdict(list);R[0,0]=[LEAF];orig={(0,0,LEAF):()};q=deque([(0,0,LEAF)])
    while q:
        h,s,F=q.popleft()
        if F not in R[h,s]:continue
        for (e,t),gs in B.items():
            hp=h+e;sp=min(2,s+t)
            if hp>D:continue
            for G in gs:
                H=merge(F,G);w=orig[h,s,F]+(originB[e,t,G],)
                if sp==2 and not feasible(hp,H,()):return None,w
                if insert(R[hp,sp],H):orig[hp,sp,H]=w;q.append((hp,sp,H))
    return R,orig

def endpoint(A):
    for r in A:
        if r:return DEG[next(bits(r))%N]
    return -1

def walks(T,M,ot,om):
    L=[defaultdict(list),defaultdict(list)];origin={};q=deque()
    def put(j,A,w):
        if insert(L[j][endpoint(A)],A):origin[j,A]=w;q.append((j,A))
    for a,As,oa in ((0,T,ot),(1,M,om)):
        for b,Bs,ob in ((0,T,ot),(1,M,om)):
            if a+b>1:continue
            for A,B in product(As,Bs):put(a+b,comp(A,B),(oa[A],ob[B]))
    seen=set()
    while q:
        j,A=q.popleft()
        if (j,A) in seen:continue
        seen.add((j,A))
        if A not in L[j][endpoint(A)]:continue
        for b,Bs,ob in ((0,T,ot),(1,M,om)):
            if j+b>1:continue
            for B in Bs:put(j+b,comp(A,B),origin[j,A]+(ob[B],))
    return [[A for fs in g.values() for A in fs] for g in L],origin

def discover():
    B={(1,1):[bridge(0,LEAF)]};oB={(1,1,B[1,1][0]):('b',())}
    for r in range(40):
        R,oR=roots(B,oB)
        if R is None:
            print('FAIL',r,'witness',oR,flush=True);return False,oR
        T=[];M=[];ot={};om={};B2=defaultdict(list);oB2={}
        for (h,s),fs in R.items():
            for F in fs:
                if h+1<=D:
                    G=bridge(h,F);t=min(2,s+1)
                    if insert(B2[1,t],G):oB2[1,t,G]=('b',oR[h,s,F])
                if h+2<=D:
                    A=trans(h,F,False)
                    if insert(T,A):ot[A]=(False,oR[h,s,F])
                    A=trans(h,F,True)
                    if insert(M,A):om[A]=(True,oR[h,s,F])
        print(r,'R',sum(map(len,R.values())),'T/M',len(T),len(M),flush=True)
        W,oW=walks(T,M,ot,om)
        for j,ws in enumerate(W):
            for A in ws:
                G=close(A,j==0)
                if insert(B2[2,2],G):oB2[2,2,G]=('c',j==0,oW[j,A])
        for k,gs in B.items():
            for G in gs:
                if insert(B2[k],G):oB2[(*k,G)]=oB[(*k,G)]
        print(r,'B',[(k,len(v)) for k,v in B2.items()],'W',list(map(len,W)),flush=True)
        if all(set(B.get(k,[]))==set(B2.get(k,[])) for k in set(B)|set(B2)):
            return True,(R,B,T,M,W)
        B,oB=B2,oB2
        IMAGE.clear();comp.cache_clear() if hasattr(comp,'cache_clear') else None
    raise RuntimeError('no closure')

def verify(R,B,T,M,W):
    c=Counter();assert any(sub(G,LEAF) for G in R[0,0]);c['leaf']+=1
    for (h,s),fs in R.items():
        for F in fs:
            if s==2:assert feasible(h,F,());c['accept']+=1
            if h+1<=D:assert any(sub(G,bridge(h,F)) for G in B[1,min(2,s+1)]);c['bridge']+=1
            if h+2<=D:
                assert any(sub(A,trans(h,F,False)) for A in T);c['ordinary']+=1
                assert any(sub(A,trans(h,F,True)) for A in M);c['marked']+=1
            for (e,t),gs in B.items():
                if h+e>D:continue
                for G in gs:assert any(sub(H,merge(F,G)) for H in R[h+e,min(2,s+t)]);c['merge']+=1
    for a,As in ((0,T),(1,M)):
        for b,Bs in ((0,T),(1,M)):
            if a+b<=1:
                for A,B1 in product(As,Bs):
                    C=comp(A,B1);assert any(sub(H,C) for H in W[a+b]);c['pair']+=1
    for j,ws in enumerate(W):
        for A in ws:
            assert any(sub(G,close(A,j==0)) for G in B[2,2]);c['close']+=1
            for b,Bs in ((0,T),(1,M)):
                if j+b<=1:
                    for B1 in Bs:
                        C=comp(A,B1);assert any(sub(H,C) for H in W[j+b]);c['extend']+=1
    print('PASS',dict(c),sum(c.values()),flush=True)

if __name__=='__main__':
    from parity_marked_agent102 import graph
    print('D',D,'targets',N,flush=True)
    ok,w=discover()
    if ok:verify(*w)
    else:print(graph(w),flush=True)
