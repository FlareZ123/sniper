"""Independent A102 checker for A5's mixed-root theorem.
Literal B2/I masks from the reviewed certificate, independently implemented
projection, arithmetic, root/transition closure, and per-entry universal
word automata (no reliance on the author's walk relation discovery).
"""
from collections import defaultdict,deque,Counter
from itertools import product
from functools import cache
from math import gcd
import os,sys
K=2;DIFF=4;PD=4;BAL=-1;PB=4;EX=4
MOD=4;HBASE=4;HS=tuple(range(8))
def adddeg(h,k):return h+k if h<EX and k<EX and h+k<EX else HBASE+(h+k)%MOD
def plus(v,w):return tuple(a+b for a,b in zip(v,w))
def minus(v,w):return tuple(a-b for a,b in zip(v,w))
E=[(1,0,0),(0,1,0),(0,0,1)]
def bvals(D):return [(a,b,z) for a,b,z in product(range(-D,D+1),range(-D,D+1),range(2)) if max(a,b,0)-min(a,b,0)<=D]
def exact():return [(a,b,c) for a in range(EX) for b in range(EX-a) for c in range(EX-a-b)]
TGT=[(sum(v),-1,v,v) for v in exact()]
for i in range(3):
    j,k=[x for x in range(3) if x!=i]
    for a,z,b in product(range(K+1),range(-DIFF,DIFF+1),range(2)):
        p=[0]*3;p[i]=a;p[j]=b;p[k]=b-z
        TGT.append((100+sum(p)%4,i,(a,z,b),tuple(p)))
if BAL>=0:
    for a,b,z in bvals(BAL):
        p=(a+z,b+z,z);TGT.append((200+sum(p)%6,3,(a,b,z),p))
N=len(TGT);FULL=(1<<N)-1
V={-1:exact(),**{i:list(product(range(K+1),range(-PD,PD+1),range(2))) for i in range(3)},3:bvals(PB)}
I={i:{v:j for j,v in enumerate(vs)} for i,vs in V.items()}
def project(i,p):
    if i==-1:return p
    if i==3:return p[0]-p[2],p[1]-p[2],p[2]%2
    j,k=[x for x in range(3) if x!=i];return p[i],p[j]-p[k],p[j]%2
def padd(i,v,w):
    x=plus(v,w);return x if i==-1 else (*x[:2],x[2]%2)
def psub(i,v,w):
    x=minus(v,w);return x if i==-1 else (*x[:2],x[2]%2)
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
    return z==1 or (z in (2,4,8) and any(x%2 for x in v))
CAP=tuple(sum(1<<j for j,w in enumerate(V[i]) if (all(a<=b for a,b in zip(w,v)) if i==-1 else True if i==3 else w[0]<=v[0])) for _,i,v,_ in TGT)
ADJ=tuple(sum(1<<j for j,B in enumerate(TGT) if good(A,B)) for A in TGT)
LEAF=tuple(bit(i,(0,0,0)) for _,i,v,_ in TGT)
def matches(h,t):return h==t if t<100 else h>=HBASE and (h%4==t-100 if t<200 else h%6==t-200)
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

B2=(0, 2, 2, 2, 16, 18, 18, 16, 18, 16, 1024, 1026, 1026, 1040, 1042, 1040, 1024, 1026, 1040, 1024)+(2112, 2112, 2112, 2112, 2112, 2112, 2112, 2112, 2112, 2112, 2112, 2112, 2112, 2112, 2112, 2112, 2112, 2112, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 2112, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976, 67110976)*3
CYCLE=(0, 0, 0, 0, 0, 32, 32, 0, 32, 0, 0, 2048, 2048, 8192, 10272, 8192, 0, 2048, 8192, 0)+(512, 512, 512, 512, 512, 512, 512, 512, 0, 512, 512, 512, 512, 512, 512, 512, 512, 512, 512, 512, 553648640, 553648640, 553648640, 553648640, 553648640, 512, 553648640, 553648640, 512, 553648640, 553648640, 553648640, 553648640, 553648640, 512, 512, 553648640, 553648640, 553648640, 553648640, 553648640, 553648640, 553648640, 553648640, 553648640, 553648640, 553648640, 553648640, 553648640, 553648640, 553648640, 553648640, 553648640, 553648640)*3
B={(1,1):[bridge(0,LEAF)],(1,2):[B2],(2,2):[CYCLE]}

def sub(A,B):return all(a&b==a for a,b in zip(A,B))
def insert(L,F):
    if any(sub(G,F) for G in L):return False
    L[:]=[G for G in L if not sub(F,G)];L.append(F);return True

def roots():
    R=defaultdict(list);R[0,0]=[LEAF];queue=deque([(0,0,LEAF)])
    while queue:
        h,s,F=queue.popleft()
        if F not in R[h,s]:continue
        for (e,t),gs in B.items():
            hp,sp=adddeg(h,e),min(2,s+t)
            for G in gs:
                H=merge(F,G)
                if sp==2:assert feasible(hp,H,())
                if insert(R[hp,sp],H):queue.append((hp,sp,H))
    return R
R=roots();T=[]
for (h,s),fs in R.items():
    for F in fs:insert(T,trans(h,F,False))
assert N==182 and len(B2)==len(CYCLE)==N and sum(x.bit_count() for x in CYCLE)==351
@cache
def image(a,j):
    m=0
    for k in bits(a):m|=T[j][k]
    return m

def insert(L,S):
    if any(all(a&b==a for a,b in zip(U,S)) for U in L):return False
    L[:]=[U for U in L if not all(a&b==a for a,b in zip(S,U))]
    L.append(S);return True

def check_entry(p,v):
    # Each orientation x->y contributes its own reachable set; keep them
    # separate so an incoming color cannot be matched with a wrong exit.
    ports=[(x,y) for x,y in product(range(3),repeat=2) if PORT[x,y][p]>>v&1]
    assert ports and all(x!=y for x,y in ports)
    S=tuple(1<<(x*N+p) for x,y in ports)
    Z=tuple(ADJ[p]<<(y*N) for x,y in ports)
    def move(S,j):return tuple(image(a,j) for a in S)
    def accept(S):return any(a&b for a,b in zip(S,Z))
    L=[];Q=deque();steps=0
    for j,k in product(range(len(T)),repeat=2):
        U=move(move(S,j),k);assert accept(U);steps+=1
        if insert(L,U):Q.append(U)
    seen=set()
    while Q:
        U=Q.popleft()
        if U in seen:continue
        seen.add(U)
        if U not in L:continue
        for j in range(len(T)):
            V=move(U,j);assert accept(V);steps+=1
            if insert(L,V):Q.append(V)
    # Separate full Cartesian verification of the final lower representatives.
    assert all(accept(U) for U in L)
    def covered(S):return any(all(a&b==a for a,b in zip(U,S)) for U in L)
    for j,k in product(range(len(T)),repeat=2):assert covered(move(move(S,j),k))
    for U,j in product(L,range(len(T))):assert covered(move(U,j))
    return len(L),len(seen),steps,len(T)**2+len(L)*len(T)+len(L)

def check_root():
    c=Counter();assert any(sub(F,LEAF) for F in R[0,0]);c['leaf']+=1
    for (h,s),fs in R.items():
        for F in fs:
            if s==2:assert feasible(h,F,());c['accept']+=1
            assert any(sub(G,bridge(h,F)) for G in B[1,min(2,s+1)]);c['bridge']+=1
            assert any(sub(A,trans(h,F,False)) for A in T);c['transition']+=1
            for (e,t),gs in B.items():
                for G in gs:assert any(sub(H,merge(F,G)) for H in R[adddeg(h,e),min(2,s+t)]);c['sum']+=1
    print('ROOT PASS',dict(c),sum(c.values()),flush=True)

if __name__=='__main__':
    check_root();entries=[(p,v) for p,row in enumerate(CYCLE) for v in bits(row)]
    print('R',sum(map(len,R.values())),'T',len(T),'I entries',len(entries),flush=True)
    total=[0]*4
    for j,(p,v) in enumerate(entries):
        counts=check_entry(p,v)
        total=[a+b for a,b in zip(total,counts)]
        if (j+1)%25==0:print('checked',j+1,total,flush=True)
    print('UNIVERSAL PASS',len(entries),total,flush=True)
