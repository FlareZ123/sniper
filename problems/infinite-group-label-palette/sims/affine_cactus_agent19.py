"""Finite affine profile certificate for simultaneous three-palette cacti.
Derived from Agent1's lower-table framework; no bound on cycles at a vertex.
Run Python 3, assertions enabled. Each verification is a finite universal
closure implication, not a graph-size census.
"""
from collections import defaultdict, deque, Counter
from itertools import product, combinations_with_replacement
from math import gcd
from functools import lru_cache


def bits(n):
    while n:
        l = n & -n
        yield l.bit_length()-1
        n -= l

def sub(F,G): return all(not (f & ~g) for f,g in zip(F,G))
def contains(L,F): return any(sub(G,F) for G in L)
def addmin(L,F):
    if contains(L,F): return False
    L[:] = [G for G in L if not sub(F,G)]
    L.append(F)
    return True

def adddeg(h,k):
    return h+k if h<4 and h+k<4 else 4+((h+k)%4)

def plus(v,w): return tuple(x+y for x,y in zip(v,w))
def minus(v,w): return tuple(x-y for x,y in zip(v,w))

E = [(1,0,0),(0,1,0),(0,0,1)]
# Target: degree class h; marker index i (-1 exact); projection q; representative p.
TGT=[]
for d in range(4):
    for a in range(d+1):
        for b in range(d-a+1):
            p=(a,b,d-a-b)
            TGT.append((d,-1,p,p))
for i in range(3):
    j,k=[x for x in range(3) if x!=i]
    for a,z,b in product(range(3),range(-4,5),range(2)):
        p=[0]*3; p[i]=a; p[j]=b; p[k]=b-z
        TGT.append((4+sum(p)%4,i,(a,z,b),tuple(p)))
N=len(TGT)
assert N==182
V={-1:[(a,b,c) for a in range(4) for b in range(4-a) for c in range(4-a-b)]}
for i in range(3): V[i]=list(product(range(3),range(-4,5),range(2)))
VI={i:{q:k for k,q in enumerate(v)} for i,v in V.items()}
def proj(i,p):
    if i==-1: return p
    j,k=[x for x in range(3) if x!=i]
    return (p[i],p[j]-p[k],p[j]%2)
def valadd(i,v,w):
    x=plus(v,w)
    return x if i==-1 else (*x[:2],x[2]%2)
def valsub(i,v,w):
    x=minus(v,w)
    return x if i==-1 else (*x[:2],x[2]%2)
def bit(i,q): return 1<<VI[i][q] if q in VI[i] else 0
MASK=tuple(sum(1<<l for l,u in enumerate(V[i]) if (all(x<=y for x,y in zip(u,q)) if i==-1 else u[0]<=q[0])) for h,i,q,p in TGT)
R0=tuple(bit(i,(0,0,0)) for h,i,q,p in TGT)

def good(P,Q):
    _,i,_,p=P; _,j,_,q=Q; v=minus(p,q)
    if i==j==-1: return gcd(*v)==1
    if i==-1: i=j
    if j==-1: j=i
    if i==j:
        s,t=[x for x in range(3) if x!=i]
        z=gcd(v[i],v[s]-v[t])
    else:
        k=3-i-j
        z=abs(v[i]+v[j]-v[k])
    return z==1 or (z in (2,4,8) and any(x%2 for x in v))
ADJ=tuple(sum(1<<j for j,Q in enumerate(TGT) if good(P,Q)) for P in TGT)
# Completion using arbitrary finite port counts, as long as degree type is tracked.
PRE={}
for h in range(8):
    for n in range(3):
        for ports in combinations_with_replacement(range(3),n):
            v=tuple(ports.count(i) for i in range(3))
            PRE[h,ports]=tuple(bit(i,valsub(i,q,proj(i,v))) if d==adddeg(h,n) else 0 for d,i,q,p in TGT)
PORT={p:tuple(bit(i,proj(i,tuple(p.count(j) for j in range(3)))) for d,i,q,r in TGT) for n in (1,2) for p in product(range(3),repeat=n)}

@lru_cache(None)
def addmask(i,m,n):
    out=0
    for a in bits(m):
        for b in bits(n): out |= bit(i,valadd(i,V[i][a],V[i][b]))
    return out
@lru_cache(None)
def combine(F,G): return tuple(addmask(i,m,n)&z for (_,i,_,_),m,n,z in zip(TGT,F,G,MASK))
@lru_cache(None)
def feasible(h,F,ports): return sum(1<<i for i,(m,n) in enumerate(zip(F,PRE[h,tuple(sorted(ports))])) if m&n)
def accept(h,F): return bool(feasible(h,F,()))
@lru_cache(None)
def bridge(h,F):
    L=[feasible(h,F,(x,)) for x in range(3)]
    return tuple((sum(0 for _ in ()) | (PORT[(0,)][i] if a&L[0] else 0) | (PORT[(1,)][i] if a&L[1] else 0) | (PORT[(2,)][i] if a&L[2] else 0))&MASK[i] for i,a in enumerate(ADJ))
@lru_cache(None)
def trans(h,F):
    L={(x,y):feasible(h,F,(x,y)) for x,y in product(range(3),repeat=2)}
    return tuple(sum((a&L[x,y])<<(y*N) for y in range(3)) for x in range(3) for a in ADJ)
IMAGE={}
def comp(A,B):
    cache=IMAGE.setdefault(B,{0:0}); out=[]
    for row in A:
        val=cache.get(row)
        if val is None:
            val=0
            for i in bits(row): val |= B[i]
            cache[row]=val
        out.append(val)
    return tuple(out)
@lru_cache(None)
def close(A):
    out=[]
    for i,a in enumerate(ADJ):
        m=0
        for x,y in product(range(3),repeat=2):
            if A[x*N+i] & (a<<(y*N)): m |= PORT[x,y][i]
        out.append(m&MASK[i])
    return tuple(out)

def roots(B):
    R=defaultdict(list); R[0,0]=[R0]; Q=deque([(0,0,R0)])
    while Q:
        h,s,F=Q.popleft()
        if F not in R[h,s]:continue
        for (e,t),Gs in B.items():
            hp,sp=adddeg(h,e),min(2,s+t)
            for G in Gs:
                H=combine(F,G)
                if sp==2 and not accept(hp,H): raise AssertionError(('unaccepted root',hp,sp))
                if addmin(R[hp,sp],H): Q.append((hp,sp,H))
    return R

def walk_end(A):
    for row in A:
        if row: return TGT[((row&-row).bit_length()-1)%N][0]
    return -1

def walks(T,old):
    groups=defaultdict(list)
    for A in old: addmin(groups[walk_end(A)],A)
    for A,B in product(T,repeat=2):
        C=comp(A,B); addmin(groups[walk_end(C)],C)
    Q=deque((d,A) for d,L in groups.items() for A in L)
    seen=set()
    while Q:
        d,A=Q.popleft()
        if A in seen:continue
        seen.add(A)
        if A not in groups[d]:continue
        for B in T:
            C=comp(A,B); e=walk_end(C)
            if addmin(groups[e],C):Q.append((e,C))
    return [A for L in groups.values() for A in L]

def discover():
    B={(1,1):[bridge(0,R0)]}; W=[]
    for rnd in range(30):
        R=roots(B); Bnew=defaultdict(list); T=[]
        for (h,s),Fs in R.items():
            for F in Fs:
                addmin(Bnew[1,min(2,s+1)],bridge(h,F))
                addmin(T,trans(h,F))
        W=walks(T,W)
        for A in W: addmin(Bnew[2,2],close(A))
        for k,Fs in B.items():
            for F in Fs: addmin(Bnew[k],F)
        print(rnd,'R',sum(map(len,R.values())),'B',[(k,len(v)) for k,v in Bnew.items()],'T',len(T),'W',len(W),flush=True)
        if all(set(Bnew.get(k,[]))==set(B.get(k,[])) for k in set(B)|set(Bnew)):
            return R,Bnew,T,W
        B=Bnew
    raise AssertionError('not closed')

def verify(R,B,T,W):
    # Full Cartesian products. No reliance on antichain discovery completeness.
    c=Counter(); assert contains(R[0,0],R0)
    for (h,s),Fs in R.items():
        for F in Fs:
            if s==2: assert accept(h,F); c['accept']+=1
            assert contains(B[1,min(2,s+1)],bridge(h,F)); c['bridge']+=1
            assert contains(T,trans(h,F)); c['transition']+=1
            for (e,t),Gs in B.items():
                for G in Gs:
                    assert contains(R[adddeg(h,e),min(2,s+t)],combine(F,G)); c['sum']+=1
    groups=defaultdict(list)
    for A in W: groups[walk_end(A)].append(A)
    def covered(A):return contains(groups[walk_end(A)],A) or contains(groups[-1],A)
    for A,D in product(T,repeat=2): assert covered(comp(A,D)); c['two-step']+=1
    for A in W:
        assert contains(B[2,2],close(A)); c['close']+=1
        for D in T: assert covered(comp(A,D)); c['extend']+=1
    print('PASS',dict(c),'targets',N, 'R',sum(map(len,R.values())),'B',sum(map(len,B.values())),'T',len(T),'W',len(W),flush=True)

if __name__=='__main__':
    verify(*discover())
