#!/usr/bin/env python3
"""Normalize signed passive multigraph to a matching and private loops; lift any assignment."""
import random


def contributions(n,P,bits):
    d=[0]*n;r=[0]*n
    for (u,v,s),x in zip(P,bits):
        d[u]+=1;d[v]+=1;r[u]+=x;r[v]+=x^s
    return d,r


def trail_reduce(n,P):
    stubs=[[] for _ in range(n)]
    vertex=[]
    for i,(u,v,s) in enumerate(P):
        vertex.extend([u,v]);stubs[u].append(2*i);stubs[v].append(2*i+1)
    pair={};ends=[]
    for S in stubs:
        if len(S)%2:ends.append(S[-1]);S=S[:-1]
        for a,b in zip(S[::2],S[1::2]):pair[a]=b;pair[b]=a
    unused=set(range(len(P)));Q=[];trails=[]
    def walk(a):
        start=a;out=[]
        while True:
            assert a//2 in unused
            unused.remove(a//2);out.append(a)
            b=a^1
            if b not in pair:return out,False
            a=pair[b]
            if a==start:return out,True
    for a in ends:
        if a//2 in unused:
            T,closed=walk(a);assert not closed;trails.append((T,closed))
    while unused:
        T,closed=walk(2*min(unused));assert closed;trails.append((T,closed))
    spec=[]
    for T,closed in trails:
        total=sum(P[a//2][2] for a in T)%2;k=len(T)
        if not closed:
            j=len(Q);Q.append((vertex[T[0]],vertex[T[-1]^1],total^((k-1)%2)))
            for a in T[1:]:Q.append((vertex[a],vertex[a],1))
            spec.append((T,closed,j,False))
        else:
            positive=(total!=k%2);j=len(Q)
            for i,a in enumerate(T):Q.append((vertex[a],vertex[a],0 if positive and i==0 else 1))
            spec.append((T,closed,j,positive))
    def lift(Y):
        X=[-1]*len(P)
        for T,closed,j,positive in spec:
            start=Y[j] if not closed or positive else 0
            b=start
            for a in T:
                s=P[a//2][2];X[a//2]=b^(s if a%2 else 0)
                b^=s
                if a!=T[-1]:b^=1
            if closed:assert b==start^(0 if positive else 1)
            else:assert b==start^Q[j][2]
        assert -1 not in X
        assert contributions(n,Q,Y)==contributions(n,P,X)
        return X
    assert sum(s for u,v,s in P)%2==sum(s for u,v,s in Q)%2
    return Q,lift


def loop_reduce(n,P):
    groups={};keep=[];fixed={};toggle=set()
    for i,(u,v,s) in enumerate(P):
        if u!=v:keep.append(i)
        else:groups.setdefault((u,s),[]).append(i)
    for (v,s),L in groups.items():
        if len(L)%2:keep.append(L[-1]);L=L[:-1]
        for a,b in zip(L[::2],L[1::2]):fixed[a]=0;fixed[b]=0 if s else 1
    by={(P[i][0],P[i][2]):i for i in keep if P[i][0]==P[i][1]}
    mixed=[v for v in range(n) if (v,0) in by and (v,1) in by]
    for v in mixed[:len(mixed)//2*2]:
        pos,neg=by[v,0],by[v,1];keep.remove(neg);fixed[neg]=0;toggle.add(pos)
    Q=[P[i] for i in keep]
    def lift(Y):
        X=[-1]*len(P)
        for i,b in zip(keep,Y):X[i]=b^(i in toggle)
        for i,b in fixed.items():X[i]=b
        assert -1 not in X
        return X
    return Q,lift


def reduce(n,P):
    A,liftA=trail_reduce(n,P);B,liftB=loop_reduce(n,A)
    M=[(u,v) for u,v,s in B if u!=v];L=[(u,s) for u,v,s in B if u==v]
    assert len({v for e in M for v in e})==2*len(M)
    assert len(set(L))==len(L) and len(L)<=n+1
    assert len(B)<=n+n//2+1
    assert sum(s for _,_,s in B)%2==sum(s for _,_,s in P)%2
    d,_=contributions(n,P,[0]*len(P));d2,_=contributions(n,B,[0]*len(B))
    assert all((a-b)%2==0 for a,b in zip(d,d2))
    assert (len(P)-len(B))%2==0
    def lift(Y):
        X=liftA(liftB(Y));D,R=contributions(n,P,X);D2,R2=contributions(n,B,Y)
        assert all((a+2*b-c-2*d)%8==0 for a,b,c,d in zip(D,R,D2,R2))
        return X
    return B,lift


def trials(N=5000,seed=1484120):
    rng=random.Random(seed);old=new=checks=0;maximum=0
    for _ in range(N):
        n=2*rng.randint(1,30);m=rng.randrange(0,8*n+1)
        P=[(rng.randrange(n),rng.randrange(n),rng.randrange(2)) for _ in range(m)]
        Q,lift=reduce(n,P);old+=len(P);new+=len(Q);maximum=max(maximum,len(Q)-n-n//2)
        for j in range(3):lift([rng.randrange(2) for _ in Q]);checks+=1
    print('signed passive models',N,'original pairs',old,'normalized pairs',new,'lift checks',checks,'max excess over 3n/2',maximum)

if __name__=='__main__':trials()
