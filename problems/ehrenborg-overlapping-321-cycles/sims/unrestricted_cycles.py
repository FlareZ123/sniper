"""Exact chamber formula for closed walks in the full overlap digraph."""
from itertools import permutations, combinations
from functools import lru_cache
from math import comb
from collections import Counter, defaultdict

def bch(n,d,B):
    s=len(B)
    if s==1:return 1
    a=B[0];total=0
    for w in permutations(B[1:]):
        p=(a,)+w
        C=sum(1+(n+y-x)//d for x,y in zip(p,p[1:]+p[:1]))
        total+=comb(C-2,s-1)
    return total

def formula(n,d):
    assert n>=d>=1
    @lru_cache(None)
    def f(B):
        if not B:return 1
        ans=0
        for k in range(1,len(B)+1):
            for T in combinations(B,k):
                R=tuple(x for x in B if x not in T)
                ans+=2*bch(n,d,T)*f(R)
        return ans
    return f(tuple(range(d)))

def shi(q,d):
    F=[1]+[0]*d
    for s in range(1,d+1):
        F[s]=sum(2*comb(s,k)*(q*k-1)**(k-1)*F[s-k] for k in range(1,s+1))
    return F[d]

def std(x):
    p=[0]*len(x)
    for i,j in enumerate(sorted(range(len(x)),key=x.__getitem__)):p[j]=i
    return tuple(p)

@lru_cache(None)
def adj(n):
    P=list(permutations(range(n)));ix={p:i for i,p in enumerate(P)}
    A=[Counter() for p in P]
    for p in permutations(range(n+1)):
        A[ix[std(p[:-1])]][ix[std(p[1:])]]+=1
    return A

def trace(n,d):
    A=adj(n);total=0
    for i in range(len(A)):
        v={i:1}
        for _ in range(d):
            w=defaultdict(int)
            for j,c in v.items():
                for k,a in A[j].items():w[k]+=c*a
            v=w
        total+=v.get(i,0)
    return total

def planes(n,d,B):
    return tuple((i,j,h) for i,a in enumerate(B) for j,b in enumerate(B) if i<j
                 for h in range(-n//d-2,n//d+3) if abs(b-a+h*d)<=n)

def signed_bounded(n,d,B):
    s=len(B)
    if s==1:return 1
    P=planes(n,d,B)
    reach={0}
    while True:
        nxt=reach|{i for i,j,h in P if j in reach}|{j for i,j,h in P if i in reach}
        if nxt==reach:break
        reach=nxt
    if len(reach)<s:return 0
    @lru_cache(None)
    def dfs(k,roots,offs):
        if k==len(P):return 1
        i,j,h=P[k];ri,rj=roots[i],roots[j]
        if ri==rj:
            if offs[i]-offs[j]==h:return 0
            return dfs(k+1,roots,offs)
        z=offs[i]-offs[j]-h
        if ri>rj:
            ri,rj=rj,ri;z=-z
        nr=tuple(ri if r==rj else r for r in roots)
        no=tuple(t+z if r==rj else t for r,t in zip(roots,offs))
        return dfs(k+1,roots,offs)-dfs(k+1,nr,no)
    return (-1)**(s-1)*dfs(0,tuple(range(s)),(0,)*s)

def partitions(B):
    if not B:yield ();return
    a=B[0]
    for k in range(len(B)):
        for T in combinations(B[1:],k):
            R=tuple(x for x in B[1:] if x not in T)
            for P in partitions(R):yield ((a,)+T,)+P

def ao(G):
    @lru_cache(None)
    def f(S):
        if not S:return 1
        ans=0;T=S
        while T:
            if all(not (G[i]&T) for i in range(len(G)) if (T>>i)&1):
                ans+=(-1)**(T.bit_count()+1)*f(S^T)
            T=(T-1)&S
        return ans
    return f((1<<len(G))-1)

def general(n,d):
    @lru_cache(None)
    def bw(B):
        b=bch(n,d,B) if n>=d else signed_bounded(n,d,B)
        return b*(2 if len(B)>1 or n>=d else 1)
    total=0
    for P in partitions(tuple(range(d))):
        z=1
        for B in P:z*=bw(B)
        if not z:continue
        G=[0]*len(P)
        for i,j in combinations(range(len(P)),2):
            if any(min(abs(a-b),d-abs(a-b))<=n for a in P[i] for b in P[j]):
                G[i]|=1<<j;G[j]|=1<<i
        total+=z*ao(tuple(G))
    return total

if __name__=='__main__':
    for n in range(1,7):
        for d in range(1,n+1):
            a=formula(n,d);b=trace(n,d)
            assert a==b,(n,d,a,b)
            if n%d==0:assert a==shi(n//d,d)
            print('n,d',n,d,'closed walks',a,flush=True)
    for d in range(1,10):
        for q in (1,2,4):assert formula(q*d,d)==shi(q,d)
    print('extended Shi specialization d<=9, q=1,2,4 PASS',flush=True)
    for n in range(1,5):
        for d in range(1,7):
            if n==4 and d==6:continue
            a=general(n,d);b=trace(n,d)
            assert a==b,(n,d,a,b)
            print('general n,d',n,d,'closed walks',a,flush=True)
