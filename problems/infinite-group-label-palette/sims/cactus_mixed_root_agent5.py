"""Independent exact affine cactus finite closure; Python standard library only.
Coordinates, order and data generated literally from A19's mathematical statement.
No code imports from the author or earlier reviewers.
"""
from collections import defaultdict, deque, Counter
from functools import cache
from itertools import product
from math import gcd

EX = [(a,b,c) for a,b,c in product(range(4), repeat=3) if a+b+c<=3]
HIGH = list(product(range(3),range(-4,5),range(2)))
VEC = {-1:EX, **{i:HIGH for i in range(3)}}
IDX = {i:{v:k for k,v in enumerate(xs)} for i,xs in VEC.items()}
def others(i): return tuple(j for j in range(3) if j!=i)
def rep(i,q):
    if i<0:return q
    j,k=others(i);a,z,b=q
    p=[0]*3;p[i]=a;p[j]=b;p[k]=b-z
    return tuple(p)
def tag(d):return d if d<4 else 4+d%4
def htag(h,k):return tag(h+k)
TARGET=[]
for i in [-1,0,1,2]:
    for q in VEC[i]:
        p=rep(i,q);h=sum(p) if i<0 else 4+sum(p)%4
        TARGET.append((i,q,p,h))
N=len(TARGET);S=3*N
assert N==182

def setbits(m):
    while m:
        bit=m&-m;m-=bit
        yield bit.bit_length()-1

def bit(i,q):return 1<<IDX[i][q] if q in IDX[i] else 0
def project(i,p):
    if i<0:return p
    j,k=others(i);return p[i],p[j]-p[k],p[j]%2
def padd(i,v,w):
    a,b,c=(v[j]+w[j] for j in range(3));return a,b,c if i<0 else c%2

def pminus(i,v,w):
    a,b,c=(v[j]-w[j] for j in range(3));return a,b,c if i<0 else c%2

def good(A,B):
    i,p,pr,_=A;j,q,qr,_=B
    v=tuple(a-b for a,b in zip(pr,qr))
    if i<0 and j<0:return gcd(*v)==1
    if i<0:i=j
    if j<0:j=i
    if i==j:
        a,b=others(i);s=gcd(v[i],v[a]-v[b])
    else:
        k=3-i-j;s=abs(v[i]+v[j]-v[k])
    return s==1 or (s in (2,4,8) and any(x%2 for x in v))

ADJ=tuple(sum(1<<j for j,B in enumerate(TARGET) if good(A,B)) for A in TARGET)
assert all(bool(a>>j&1)==bool(ADJ[j]>>i&1) for i,a in enumerate(ADJ) for j in range(N))
CAP=tuple(sum(1<<j for j,v in enumerate(VEC[i]) if (all(a<=b for a,b in zip(v,q)) if i<0 else v[0]<=q[0])) for i,q,_,_ in TARGET)
LEAF=tuple(bit(i,(0,0,0)) for i,_,_,_ in TARGET)

def count(ports):return tuple(ports.count(c) for c in range(3))
ALLPORTS=[p for k in range(3) for p in product(range(3),repeat=k)]
PRE={}
PORT={}
for p in ALLPORTS:
    cnt=count(p)
    PORT[p]=tuple(bit(i,project(i,cnt)) for i,*_ in TARGET)
    for h in range(8):
        PRE[h,p]=tuple(bit(i,pminus(i,q,project(i,cnt))) if t==htag(h,len(p)) else 0 for i,q,_,t in TARGET)

@cache
def padd_mask(i,a,b):
    out=0
    for u in setbits(a):
        for v in setbits(b):out|=bit(i,padd(i,VEC[i][u],VEC[i][v]))
    return out
@cache
def merge(F,G):return tuple(padd_mask(i,a,b)&c for (i,*_),a,b,c in zip(TARGET,F,G,CAP))
@cache
def feasible(h,F,p):return sum(1<<j for j,(a,b) in enumerate(zip(F,PRE[h,p])) if a&b)
@cache
def bridge(h,F):
    ok=[feasible(h,F,(c,)) for c in range(3)]
    return tuple(CAP[j]&((PORT[(0,)][j] if a&ok[0] else 0)|(PORT[(1,)][j] if a&ok[1] else 0)|(PORT[(2,)][j] if a&ok[2] else 0)) for j,a in enumerate(ADJ))
@cache
def trans(h,F):
    ok={(x,y):feasible(h,F,(x,y)) for x,y in product(range(3),repeat=2)}
    return tuple(sum((a&ok[x,y])<<(y*N) for y in range(3)) for x in range(3) for a in ADJ)
@cache
def close(A):
    out=[]
    for j,a in enumerate(ADJ):
        m=0
        for x,y in product(range(3),repeat=2):
            if A[x*N+j]&(a<<(y*N)):m|=PORT[x,y][j]
        out.append(m&CAP[j])
    return tuple(out)

IMAGES={}
def compose(A,B):
    img=IMAGES.setdefault(B,{0:0});out=[]
    for a in A:
        if a not in img:
            r=0
            for j in setbits(a):r|=B[j]
            img[a]=r
        out.append(img[a])
    return tuple(out)

def sub(A,B):return all(a&b==a for a,b in zip(A,B))
def insert(L,F):
    if any(sub(G,F) for G in L):return False
    L[:]=[G for G in L if not sub(F,G)];L.append(F);return True

def root_closure(B):
    R=defaultdict(list);R[0,0].append(LEAF);queue=deque([(0,0,LEAF)])
    while queue:
        h,s,F=queue.popleft()
        if F not in R[h,s]:continue
        for (e,t),gs in B.items():
            hp,sp=htag(h,e),min(2,s+t)
            for G in gs:
                H=merge(F,G)
                if sp==2:assert feasible(hp,H,())
                if insert(R[hp,sp],H):queue.append((hp,sp,H))
    return R

def endpoint(A):
    for r in A:
        if r:return TARGET[next(setbits(r))%N][3]
    return -1

def walk_closure(T,old):
    W=defaultdict(list)
    for A in old:insert(W[endpoint(A)],A)
    for A,B in product(T,repeat=2):
        H=compose(A,B);insert(W[endpoint(H)],H)
    queue=deque(A for L in W.values() for A in L)
    seen=set()
    while queue:
        A=queue.popleft()
        if A in seen:continue
        seen.add(A)
        if A not in W[endpoint(A)]:continue
        for B in T:
            H=compose(A,B)
            if insert(W[endpoint(H)],H):queue.append(H)
    return [A for L in W.values() for A in L]

def discover():
    B={(1,1):[bridge(0,LEAF)]};W=[]
    for r in range(30):
        R=root_closure(B);B2=defaultdict(list);T=[]
        for (h,s),fs in R.items():
            for F in fs:
                insert(B2[1,min(2,s+1)],bridge(h,F));insert(T,trans(h,F))
        W=walk_closure(T,W)
        for A in W:insert(B2[2,2],close(A))
        for k,gs in B.items():
            for G in gs:insert(B2[k],G)
        print(r,'R',sum(map(len,R.values())),'B',[(k,len(v)) for k,v in B2.items()],'T',len(T),'W',len(W),flush=True)
        if {k:set(v) for k,v in B.items()}=={k:set(v) for k,v in B2.items()}:return R,B2,T,W
        B=B2
    raise RuntimeError('no closure')

def verify(R,B,T,W):
    def contains(L,F):return any(sub(G,F) for G in L)
    C=Counter();assert contains(R[0,0],LEAF);C['leaf']+=1
    for (h,s),fs in R.items():
        for F in fs:
            if s==2:assert feasible(h,F,());C['accept']+=1
            assert contains(B[1,min(2,s+1)],bridge(h,F));C['bridge']+=1
            assert contains(T,trans(h,F));C['transition']+=1
            for (e,t),gs in B.items():
                for G in gs:
                    assert contains(R[htag(h,e),min(2,s+t)],merge(F,G));C['sum']+=1
    for A,B1 in product(T,repeat=2):assert contains(W,compose(A,B1));C['pair']+=1
    for A in W:
        assert contains(B[2,2],close(A));C['close']+=1
        for B1 in T:assert contains(W,compose(A,B1));C['extend']+=1
    print('PASS',dict(C),'total',sum(C.values()),flush=True)
    return C

def mixed_cycle_certificate(R,B,T,W):
    from functools import reduce
    I=tuple(reduce(int.__and__, rows) for rows in zip(*B[2,2]))
    assert sum(m.bit_count() for m in I)==351
    for j,m in enumerate(I):
        mixed=0; equal=0
        for x,y in product(range(3),repeat=2):
            if x!=y:mixed|=PORT[x,y][j]
            else:equal|=PORT[x,y][j]
        assert m&~mixed==0 and m&equal==0
    B2={(1,1):B[1,1],(1,2):B[1,2],(2,2):[I]}
    R2=root_closure(B2);T2=[]
    for (h,s),fs in R2.items():
        for F in fs:insert(T2,trans(h,F))
    W2=walk_closure(T2,[])
    assert (sum(map(len,R2.values())),sum(map(len,B2.values())),len(T2),len(W2))==(24,3,17,198)
    verify(R2,B2,T2,W2)
    return R2,B2,T2,W2

if __name__=='__main__':
    R,B,T,W=discover()
    assert (sum(map(len,R.values())),sum(map(len,B.values())),len(T),len(W))==(31,4,17,221)
    verify(R,B,T,W)
    mixed_cycle_certificate(R,B,T,W)
