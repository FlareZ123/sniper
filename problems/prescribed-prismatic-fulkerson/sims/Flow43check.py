"""Induced odd-set orientation/flow equivalence; stdlib-only regression."""
from collections import deque
from itertools import combinations
from random import Random

def graph(w):
    n=len(w)//2
    pos=[[] for _ in range(n)]
    for i,a in enumerate(w): pos[a].append(i)
    A=[0]*n
    for a,(i,j) in enumerate(pos):
        for b,(x,y) in enumerate(pos[:a]):
            if (i<x<j)!=(i<y<j): A[a]|=1<<b; A[b]|=1<<a
    return A

def odd(A,S):
    x=0
    for i,a in enumerate(A):
        if S>>i&1: x^=a
    return x&S

def lc(w,v):
    p,q=[i for i,a in enumerate(w) if a==v]
    return w[:p+1]+w[p+1:q][::-1]+w[q:]

def flow(w,U,source):
    n=len(w)//2; ss=n; tt=n+1
    g=[[] for _ in range(n+2)]; edges=[]
    def add(a,b,c):
        if a==b:return None
        i=len(g[a]);j=len(g[b]);g[a].append([b,j,c]);g[b].append([a,i,0]);return a,i
    for i,a in enumerate(w):edges.append(add(a,w[(i+1)%len(w)],1))
    for v in U:
        if v in source:add(ss,v,2)
        else:add(v,tt,2)
    value=0
    while True:
        pre=[None]*(n+2);pre[ss]=(-1,-1);q=deque([ss])
        while q and pre[tt] is None:
            a=q.popleft()
            for i,(b,j,c) in enumerate(g[a]):
                if c and pre[b] is None:pre[b]=(a,i);q.append(b)
        if pre[tt] is None:break
        b=tt;d=2
        while b!=ss:
            a,i=pre[b];d=min(d,g[a][i][2]);b=a
        b=tt
        while b!=ss:
            a,i=pre[b];_,j,c=g[a][i];g[a][i][2]-=d;g[b][j][2]+=d;b=a
        value+=d
    if value!=len(U):return None
    z=[0 if e is None else 1-g[e[0]][e[1]][2] for e in edges]
    W=0
    for i,a in enumerate(w):
        if z[i]!=z[i-1]:W|=1<<a
    return W

def witness(w,U):
    U=[i for i in range(len(w)//2) if U>>i&1]
    if not U:return 0
    if len(U)%2:return None
    for t in combinations(U[1:],len(U)//2-1):
        W=flow(w,U,{U[0],*t})
        if W is not None:return W
    return None

def full_counts(A,T):
    n=len(A);F=(1<<n)-1;U=odd(A,F)^T
    odds=[odd(A,s) for s in range(F+1)];count=[0,0]
    for X in range(1,F+1,2):
        YZ=F^X
        if not YZ:continue
        Y=YZ
        while Y:
            Z=YZ^Y
            if Y&-YZ and odds[X]^odds[Y]^odds[Z]==U:
                count[0 if any((s&T)==T for s in (X,Y,Z)) else 1]+=1
            Y=(Y-1)&YZ
    return count

def rrbb(w,k):
    assert len(w)==4*k
    for i,a in enumerate(w):assert (a>=k)==((i%4)>=2)
    for layer in range(2):
        edges=[(w[4*i+2*layer],w[4*i+2*layer+1]) for i in range(k)]
        seen={layer*k}
        while True:
            new=seen|{b for a,b in edges if a in seen}|{a for a,b in edges if b in seen}
            if new==seen:break
            seen=new
        assert len(seen)==k

if __name__=='__main__':
    rng=Random(43);tests=0
    for n in range(1,10):
        for _ in range(100):
            w=list(range(n))*2;rng.shuffle(w);A=graph(w)
            attainable={odd(A,s) for s in range(1<<n)}
            for U in range(1<<n):
                if U.bit_count()%2:continue
                W=witness(w,U);assert (W is not None)==(U in attainable)
                if W is not None:assert odd(A,W)==U
                tests+=1
            B=graph(lc(w,rng.randrange(n)))
            assert attainable=={odd(B,s) for s in range(1<<n)}
    print('flow-vs-literal decisions:',tests)
    examples=[
        ([2,0,5,3,1,2,4,3,1,0,4,5],1,5,57,None,[1,1]),
        ([3,0,7,4,1,0,5,6,3,2,6,7,1,2,5,4],0,6,126,None,[4,4]),
        ([4,0,9,5,2,1,6,7,3,2,9,8,3,4,7,8,1,0,5,6],4,9,281,925,[8,8])]
    for w,p,q,U,W,counts in examples:
        n=len(w)//2;rrbb(w,n//2);A=graph(w);T=(1<<p)|(1<<q)
        assert odd(A,(1<<n)-1)^T==U
        assert full_counts(A,T)==counts
        got=witness(w,U)
        assert (got is None)==(W is None)
        if W is not None:assert odd(A,W)==U
    w,p,q,U,_,_=examples[1];ww=lc(w,q);A=graph(ww)
    assert odd(A,255)^((1<<p)|(1<<q))==114
    assert odd(A,119)==114 and witness(ww,114) is not None
    print('three RRBB examples PASS; marked LC strict gain PASS')
