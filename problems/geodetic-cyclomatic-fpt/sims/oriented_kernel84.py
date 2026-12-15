"""Exact directed geodetic regression for constant-size thread summaries."""
from itertools import combinations, product
from collections import Counter
from math import inf
from random import Random
from geodetic_core84 import core, threads, distances


def directed(n,E):
    D=[[inf]*n for _ in range(n)]
    for i in range(n):D[i][i]=0
    for u,v,w in E:D[u][v]=min(D[u][v],w)
    for k in range(n):
        for i in range(n):
            for j in range(n):D[i][j]=min(D[i][j],D[i][k]+D[k][j])
    return D


def covers(D,A,B):
    n=len(D);V=set()
    for a in A:
        for b in B:
            if D[a][b]<inf:
                V.update(v for v in range(n) if D[a][v]+D[v][b]==D[a][b])
    return V


def subsets(S):
    S=list(S)
    for k in range(len(S)+1):
        for X in combinations(S,k):yield set(X)


def flags(A,B):return bool(A),bool(B),bool(A and B and max(A)>min(B))


def local(L,A,B,p,s,f,wrap):
    if f:return True
    V=set()
    if A and B and min(A)<=max(B):V.update(range(min(A),max(B)+1))
    if p and B:V.update(range(1,max(B)+1))
    if s and A:V.update(range(min(A),L))
    if wrap and A and B and max(A)>min(B):
        V.update(range(1,max(b for b in B if b<max(A))+1))
        V.update(range(min(a for a in A if a>min(B)),L))
    return len(V)==L-1


def compress_optional(A0,B0,X):
    A=A0|X;B=B0|X;R=set()
    for Z in (A,B):
        if Z:R.update((min(Z),max(Z)))
    if A and B and max(A)>min(B):
        R.add(min(a for a in A if a>min(B)))
        R.add(max(b for b in B if b<max(A)))
    return R&X


def reduced(n,E):
    Z=core(n,E)
    if Z is None:return None
    V,H,root,_=Z;m=len(V);B,T,_=threads(m,H);pre=set();runs=[];dropped=set()
    for p,ids,xs in T:
        sign=[H[e][0]==p[i] for i,e in enumerate(ids)]
        turns=[i for i in range(1,len(sign)) if sign[i]!=sign[i-1]]
        if len(turns)>=3:
            a,b=turns[0],turns[-1];pre.update((p[a],p[b]));dropped.update(p[a+1:b]);cuts=[(0,a),(b,len(ids))];B.update((p[a],p[b]))
        else:
            C=[0]+turns+[len(ids)];cuts=list(zip(C,C[1:]));B.update(p[i] for i in turns)
        for a,b in cuts:
            q=p[a:b+1]
            runs.append((q if sign[a] else q[::-1],xs[b]-xs[a]))
    return V,H,root,B,pre,runs,dropped


def build_global(B,runs):
    sites=sorted(B);idx={v:i for i,v in enumerate(sites)};K=[(idx[p[0]],idx[p[-1]],w) for p,w in runs];D=directed(len(B),K)
    masks={}
    for a in range(len(B)):
        for b in range(len(B)):
            if D[a][b]<inf:
                mask={i for i,(u,v,w) in enumerate(K) if D[a][u]+w+D[v][b]==D[a][b]}
                siteset={sites[i] for i in range(len(B)) if D[a][i]+D[i][b]==D[a][b]}
                masks[a,b]=siteset,mask
    return idx,K,D,masks


def global_flags(B,runs,G,A,Bs,F):
    idx,K,D,M=G;S=[(-1,idx[v]) for v in A&B];T=[(-1,idx[v]) for v in Bs&B]
    for i,(a,b,_) in enumerate(K):
        if F[i][0]:S.append((i,b))
        if F[i][1]:T.append((i,a))
    V=set();full=set();P=set();Q=set()
    for i,a in S:
        for j,b in T:
            if i>=0 and i==j and not F[i][2]:continue
            if (a,b) not in M:continue
            v,e=M[a,b];V|=v;full|=e
            if j>=0 and i!=j:P.add(j)
            if i>=0 and i!=j:Q.add(i)
    return V,full,P,Q


def solve(n,E,C):
    D=directed(n,E);source={v for v in range(n) if not any(b==v for a,b,w in E)};sink={v for v in range(n) if not any(a==v for a,b,w in E)};forced=source|sink
    literal=next(len(forced|X) for X in subsets(set(range(n))-forced) if len(covers(D,forced|X,forced|X))==n)
    red=reduced(n,E)
    if red is None:
        assert literal==len(forced);C['trees']+=1;return
    V,H,root,B,pre,runs,dropped=red;m=len(V);A0={root[v] for v in forced if D[v][V[root[v]]]<inf};B0={root[v] for v in forced if D[V[root[v]]][v]<inf};DC=directed(m,H)
    forbidden={i for i,v in enumerate(V) if v in forced};optional=set(range(m))-forbidden
    projected=min(len(forced)+len(X) for X in subsets(optional) if len(covers(DC,A0|X,B0|X))==m)
    assert projected==literal,(n,E,projected,literal,A0,B0)
    G=build_global(B,runs);tables=[];choices=[]
    for i,(p,w) in enumerate(runs):
        L=len(p)-1;A={j for j in range(1,L) if p[j] in A0};Z={j for j in range(1,L) if p[j] in B0};O={j for j in range(1,L) if p[j] in optional};tab={};FS=set();a,b,_=G[1][i];wrap=G[2][b][a]<inf
        for X in subsets(O):
            R=compress_optional(A,Z,X);f=flags(A|X,Z|X);assert len(R)<=6 and flags(A|R,Z|R)==f
            for ex in product((False,True),repeat=3):
                yes=local(L,A|X,Z|X,*ex,wrap)
                assert yes==local(L,A|R,Z|R,*ex,wrap)
                if yes and len(X)<=6:
                    tab[f,ex]=min(tab.get((f,ex),inf),len(X));FS.add(f)
                C['table_checks']+=1
        tables.append(tab);choices.append(sorted(FS))
    best=inf
    for X in subsets(B&optional):
        for F in product(*choices):
            W,full,P,Q=global_flags(B,runs,G,A0|X,B0|X,F)
            if not B<=W|pre:continue
            cost=len(X)+sum(tab.get((f,(i in P,i in Q,i in full)),inf) for i,(tab,f) in enumerate(zip(tables,F)))
            best=min(best,cost)
    assert len(forced)+best==literal,(n,E,forced,A0,B0,runs,pre,best,literal)
    C['cyclic']+=1;C['removed_vertices']+=len(dropped)


if __name__=='__main__':
    C=Counter();rng=Random(841215)
    for n in range(1,5):
        pairs=list(combinations(range(n),2))
        for a in product(range(3),repeat=len(pairs)):
            E=[(u,v,1) if z==1 else (v,u,1) for (u,v),z in zip(pairs,a) if z]
            if inf not in distances(n,E)[0]:solve(n,E,C)
    for _ in range(400):
        n=rng.randrange(3,10);pairs=list(combinations(range(n),2));rng.shuffle(pairs);E=[(u,v,rng.randrange(1,8)) if rng.randrange(2) else (v,u,rng.randrange(1,8)) for u,v in pairs[:rng.randrange(n-1,min(len(pairs),n+4)+1)]]
        if inf not in distances(n,E)[0]:solve(n,E,C)
    for n in range(5,11):
        for _ in range(20):
            E=[(i,(i+1)%n,1) if rng.randrange(2) else ((i+1)%n,i,1) for i in range(n)];solve(n,E,C)
    print(dict(C));print('PASS: oriented geodetic local-table optimizer versus exhaustive original subsets')
