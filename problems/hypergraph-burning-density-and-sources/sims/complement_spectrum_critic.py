from itertools import combinations
from functools import lru_cache
import random

def edges(n,r):
    return [sum(1<<v for v in S) for S in combinations(range(n),r)]

def props(E,B):
    P=0
    for e in E:
        d=e&~B
        if d and d&(d-1)==0:P|=d
    return P

def bits(B):
    while B:
        a=B&-B;yield a;B-=a

def connected(n,E):
    B=1
    while True:
        C=B
        for e in E:
            if e&B:C|=e
        if C==B:return B==(1<<n)-1
        B=C

def exact(n,E):
    V=(1<<n)-1
    @lru_cache(None)
    def p(B):return props(E,B)
    @lru_cache(None)
    def b(B):
        if B==V:return 0
        U=B|p(B)
        if U==V:return 1
        return 1+min(b(U|a) for a in bits(V^U))
    def closure(B):
        while p(B):B|=p(B)
        return B
    k=min(B.bit_count() for B in range(1,V+1) if closure(B)==V)
    return k,b(0)

def greedy(n,E,r):
    V=(1<<n)-1;B=0;t=0;events=[]
    while B!=V:
        P=props(E,B);U=B|P
        if P:events.append(t+1)
        if U==V:a=(V^B)&-(V^B)
        elif U==0:a=1
        else:
            Q=props(E,U)
            if Q:
                R=V^ (U|Q)
                if not R:R=Q
                a=R&-R
            else:
                e=min((e for e in E if e&U and e&~U),key=lambda e:(e&~U).bit_count())
                R=e&~U;a=R&-R
        assert a and not a&B
        B=U|a;t+=1
    assert t<=r or (events and events[0]<=r)
    for i,x in enumerate(events):
        if x+r-2<t:assert i+1<len(events) and events[i+1]<=x+r-2
    assert t<=n-((n-1+r-2)//(r-1))+1,(n,r,E,t,events)
    return t

def nested(n,k,b):
    m=2*b-k-1
    assert k+1<=m<=n
    return [(1<<i)-1 for i in range(k+1,m+1)]+[1|(1<<i) for i in range(m,n)]

def flower(n,r):
    E=[];used=1
    while used<n:
        j=min(n-used,r-1)
        E.append(((1<<j)-1)<<used | ((1<<(r-j))-1))
        used+=j
    assert len(E)==(n-1+r-2)//(r-1) and len(set(E))==len(E)
    return E

rng=random.Random(20261205)
count=comp=conn=lip=0
for n in range(2,7):
    for r in range(2,n+1):
        E=edges(n,r);N=len(E)
        masks=range(1<<N) if N<=10 else [rng.randrange(1<<N) for _ in range(500)]
        for mask in masks:
            H=[e for i,e in enumerate(E) if mask>>i&1]
            G=[e for i,e in enumerate(E) if not(mask>>i&1)]
            k,b=exact(n,H);kk,bb=exact(n,G);count+=1
            assert min(k,kk)==r-1 and min(b,bb)<=r+1
            for A in edges(n,r-1):
                R=A|props(H,A);S=A|props(G,A)
                assert R|props(H,R)==(1<<n)-1 or S|props(G,S)==(1<<n)-1
                comp+=1
            if r>=3 and connected(n,H):
                assert r<=b<=greedy(n,H,r);conn+=1
            if H:
                j=rng.randrange(len(H));k2,b2=exact(n,H[:j]+H[j+1:]);assert 0<=b2-b<=1 and 0<=k2-k<=1;lip+=1
allrank=0
for n in range(2,5):
    E=[e for r in range(2,n+1) for e in edges(n,r)]
    for mask in range(1<<len(E)):
        H=[e for i,e in enumerate(E) if mask>>i&1];k,b=exact(n,H)
        assert k<=b<=(n+k+1)//2
        if connected(n,H):assert k<b
        allrank+=1
nest=flowers=parity=0
for n in range(2,11):
    for k in range(1,n):
        for b in range(k+1,(n+k+1)//2+1):
            assert exact(n,nested(n,k,b))==(k,b);nest+=1
    for r in range(3,n+1):
        H=flower(n,r);M=n-(n-1+r-2)//(r-1)+1
        assert exact(n,H)==(M-1,M);assert greedy(n,H,r)==M;flowers+=1
for r in range(2,5):
    n=2*(r+1);A=(1<<(r+1))-1;E=edges(n,r)
    H=[e for e in E if (e&A).bit_count()%2==0];G=[e for e in E if (e&A).bit_count()%2==1]
    assert min(exact(n,H)[1],exact(n,G)[1])==r+1;parity+=1
# Original six-vertex witness: independently check the whole source set.
H=[sum(1<<v for v in e) for e in [(0,1,4),(0,2,3),(0,1,5),(2,4,5)]]
assert exact(6,H)==(2,4)
B=0
for x in [3,2,5,4]:
    assert not(B>>x&1);B|=props(H,B)|(1<<x)
assert B==63
for S in combinations([2,3,4,5],2):
    B=sum(1<<v for v in S)
    while props(H,B):B|=props(H,B)
    assert B!=63
print(f'PASS {count} uniform hypergraphs; {comp} two-step prefix checks; {conn} connected greedy runs; {lip} edge deletion checks; {allrank} mixed-rank hypergraphs; {nest} joint constructions; {flowers} extremal flowers; {parity} sharp parity complements; A29 six-vertex witness')
