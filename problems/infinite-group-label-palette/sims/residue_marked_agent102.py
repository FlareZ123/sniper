"""Finite affine profile closure for one freely specified cycle mark.
Profile representation generalizes A19/A5/A67, using mixed two- and three-coordinate
bulk directions. Every adjacency accepted here is robust for all lifts.
"""
from collections import defaultdict,deque,Counter
from itertools import product
from functools import cache
from math import gcd
import os,sys
K=int(os.getenv('MARKER','2'));DIFF=int(os.getenv('DIFF','4'));PD=int(os.getenv('PARTDIFF',str(DIFF)));BAL=int(os.getenv('BAL','-1'));PB=int(os.getenv('PARTBAL','4'));EX=int(os.getenv('EXACT','4'))
M=int(os.getenv("RESIDUE","6"))
MOD=2*M if BAL<0 else 6*M
HBASE=((EX+MOD-1)//MOD)*MOD;HS=tuple(range(EX))+tuple(range(HBASE,HBASE+MOD))
def adddeg(h,k):return h+k if h<EX and k<EX and h+k<EX else HBASE+(h+k)%MOD
def plus(v,w):return tuple(a+b for a,b in zip(v,w))
def minus(v,w):return tuple(a-b for a,b in zip(v,w))
E=[(1,0,0),(0,1,0),(0,0,1)]
def bvals(D):return [(a,b,z) for a,b,z in product(range(-D,D+1),range(-D,D+1),range(M)) if max(a,b,0)-min(a,b,0)<=D]
def exact():return [(a,b,c) for a in range(EX) for b in range(EX-a) for c in range(EX-a-b)]
TGT=[(sum(v),-1,v,v) for v in exact()]
for i in range(3):
    j,k=[x for x in range(3) if x!=i]
    for a,z,b in product(range(K+1),range(-DIFF,DIFF+1),range(M)):
        p=[0]*3;p[i]=a;p[j]=b;p[k]=b-z
        TGT.append((100+sum(p)%(2*M),i,(a,z,b),tuple(p)))
if BAL>=0:
    for a,b,z in bvals(BAL):
        p=(a+z,b+z,z);TGT.append((200+sum(p)%(3*M),3,(a,b,z),p))
N=len(TGT);FULL=(1<<N)-1
V={-1:exact(),**{i:list(product(range(K+1),range(-PD,PD+1),range(M))) for i in range(3)},3:bvals(PB)}
I={i:{v:j for j,v in enumerate(vs)} for i,vs in V.items()}
def project(i,p):
    if i==-1:return p
    if i==3:return p[0]-p[2],p[1]-p[2],p[2]%M
    j,k=[x for x in range(3) if x!=i];return p[i],p[j]-p[k],p[j]%M
def padd(i,v,w):
    x=plus(v,w);return x if i==-1 else (*x[:2],x[2]%M)
def psub(i,v,w):
    x=minus(v,w);return x if i==-1 else (*x[:2],x[2]%M)
def bit(i,v):return (1<<I[i][v]) if v in I[i] else 0
def bits(a):
    while a:
        l=a&-a;a-=l;yield l.bit_length()-1
DIR={-1:(0,0,0),0:(0,1,1),1:(1,0,1),2:(1,1,0),3:(1,1,1)}
def cross(a,b):return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
def good(A,B):
    _,i,_,p=A;_,j,_,q=B;v=minus(p,q)
    if i==j==-1:return gcd(*v)==1
    if i==-1:i=j
    if j==-1:j=i
    a,b=DIR[i],DIR[j]
    if i==j:z=gcd(*cross(a,v))
    else:z=abs(sum(x*y for x,y in zip(cross(a,b),v)))
    if z==0:return False
    for p0 in (2,3,5,7):
        if M%p0==0 and any(x%p0 for x in v):
            while z%p0==0:z//=p0
    return z==1
CAP=tuple(sum(1<<j for j,w in enumerate(V[i]) if (all(a<=b for a,b in zip(w,v)) if i==-1 else True if i==3 else w[0]<=v[0])) for _,i,v,_ in TGT)
ADJ=tuple(sum(1<<j for j,B in enumerate(TGT) if good(A,B)) for A in TGT)
LEAF=tuple(bit(i,(0,0,0)) for _,i,v,_ in TGT)
def matches(h,t):return h==t if t<100 else h>=HBASE and (h%(2*M)==t-100 if t<200 else h%(3*M)==t-200)
PRE={};PORT={}
for k in range(3):
    for p in product(range(3),repeat=k):
        c=tuple(p.count(j) for j in range(3));PORT[p]=tuple(bit(i,project(i,c)) for _,i,_,_ in TGT)
        for h in HS:
            PRE[h,p]=tuple(bit(i,psub(i,v,project(i,c))) if matches(adddeg(h,k),t) else 0 for t,i,v,_ in TGT)
@cache
def paddmask(i,a,b):
    out=0
    for u,v in product(bits(a),bits(b)):out|=bit(i,padd(i,V[i][u],V[i][v]))
    return out
@cache
def merge(F,G):return tuple(paddmask(i,a,b)&c for (_,i,_,_),a,b,c in zip(TGT,F,G,CAP))
@cache
def feasible(h,F,p):return sum(1<<j for j,(a,b) in enumerate(zip(F,PRE[h,p])) if a&b)
@cache
def bridge(h,F):
    L=[feasible(h,F,(c,)) for c in range(3)]
    return tuple(((PORT[(0,)][j] if a&L[0] else 0)|(PORT[(1,)][j] if a&L[1] else 0)|(PORT[(2,)][j] if a&L[2] else 0))&CAP[j] for j,a in enumerate(ADJ))
@cache
def trans(h,F,m):
    L={(x,y):feasible(h,F,(x,y)) for x,y in product(range(3),repeat=2)}
    return tuple(sum((a&L[x,y])<<(y*N) for y in range(3) if not m or x!=y) for x in range(3) for a in ADJ)
@cache
def close(A,m):
    out=[]
    for i,a in enumerate(ADJ):
        z=0
        for x,y in product(range(3),repeat=2):
            if (not m or x!=y) and A[x*N+i]&(a<<(y*N)):z|=PORT[x,y][i]
        out.append(z&CAP[i])
    return tuple(out)
# Every right operand of composition is a one-vertex transition, i.e.
# ADJ[t] intersected with a port-dependent destination mask. Factor it once.
from functools import lru_cache
@lru_cache(maxsize=200000)
def adj_union(m):
    z=0
    for j in bits(m):z|=ADJ[j]
    return z
@lru_cache(maxsize=200000)
def urow(r):return tuple(adj_union((r>>(x*N))&FULL) for x in range(3))
@cache
def factor(B):
    return tuple(tuple(__import__('functools').reduce(int.__or__,((B[x*N+i]>>(y*N))&FULL for i in range(N)),0) for y in range(3)) for x in range(3))
def comp(A,B):
    f=factor(B);a,b,c=f
    out=[]
    for r in A:
        x,y,z=urow(r)
        out.append(((x&a[0])|(y&b[0])|(z&c[0]))|(((x&a[1])|(y&b[1])|(z&c[1]))<<N)|(((x&a[2])|(y&b[2])|(z&c[2]))<<(2*N)))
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
            hp=adddeg(h,e);sp=min(2,s+t)
            for G in gs:
                H=merge(F,G);w=orig[h,s,F]+(originB[e,t,G],)
                if sp==2 and not feasible(hp,H,()):return None,w
                if insert(R[hp,sp],H):orig[hp,sp,H]=w;q.append((hp,sp,H))
    return R,orig

def endpoint(A):
    for r in A:
        if r:return TGT[next(bits(r))%N][0]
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
                if True:
                    G=bridge(h,F);t=min(2,s+1)
                    if insert(B2[1,t],G):oB2[1,t,G]=('b',oR[h,s,F])
                if True:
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
        adj_union.cache_clear();urow.cache_clear();factor.cache_clear()
    raise RuntimeError('no closure')

def verify(R,B,T,M,W):
    for A in T+M:
        f=factor(A)
        for x in range(3):
            for i,a in enumerate(ADJ):
                assert A[x*N+i]==sum((a&f[x][y])<<(y*N) for y in range(3))
    c=Counter();assert any(sub(G,LEAF) for G in R[0,0]);c['leaf']+=1
    for (h,s),fs in R.items():
        for F in fs:
            if s==2:assert feasible(h,F,());c['accept']+=1
            if True:assert any(sub(G,bridge(h,F)) for G in B[1,min(2,s+1)]);c['bridge']+=1
            if True:
                assert any(sub(A,trans(h,F,False)) for A in T);c['ordinary']+=1
                assert any(sub(A,trans(h,F,True)) for A in M);c['marked']+=1
            for (e,t),gs in B.items():
                
                for G in gs:assert any(sub(H,merge(F,G)) for H in R[adddeg(h,e),min(2,s+t)]);c['merge']+=1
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
    print('params',K,DIFF,PD,BAL,PB,EX,'targets',N,flush=True)
    ok,w=discover()
    if ok:verify(*w)
    else:print(graph(w),flush=True)
