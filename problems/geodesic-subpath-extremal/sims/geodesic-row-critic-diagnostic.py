#!/usr/bin/env python3
"""Independent exact-integer diagnostic of the row-conditioned local relaxation."""
from itertools import combinations_with_replacement
from math import comb


def tables(n):
    F = [[0]*(n+1) for _ in range(n+1)]
    G = [[1]*(n+1) for _ in range(n+1)]
    F[0][0] = 1
    for s in range(1,n+1):
        for x in range(s+1):
            y=s-x
            F[x][y] = max((1+a*F[y][x-a] for a in range(1,x+1) if F[y][x-a]), default=0)
            G[x][y] = max(1,F[x][y],G[x-1][y] if x else 1,G[x][y-1] if y else 1)
    P = [[0]*(n+1) for _ in range(n+1)]
    for x in range(n+1):
        for y in range(n+1-x):
            P[x][y] = max(G[i][j]*G[x-i][y-j] for i in range(x+1) for j in range(y+1))
    return G,P


def convolution(vals,k):
    v=[0]
    for _ in range(k):
        w=[-1]*(len(v)+len(vals)-1)
        for i,x in enumerate(v):
            for j,y in enumerate(vals):w[i+j]=max(w[i+j],x+y)
        v=w
    return v


def moments(a,b,S):
    k,r=divmod(S,b)
    C=b*comb(k,2)+r*k
    return C,(a-1)*S-2*C


def row_caps(G,P,p,q,a,b):
    X,Y=q-a,p-1-b
    V=[[0]*(b+1) for _ in range(b+1)]
    for u in range(b+1):
        for w in range(u,b+1):
            v=max((1+u*G[i][j])*(1+w*G[X-i][Y-j]) for i in range(X+1) for j in range(Y+1))
            V[u][w]=V[w][u]=v
    C=[P[p-1-c][q-a] for c in range(b+1)]
    H=[max(V[u][e-u] for u in range(e+1)) for e in range(b+1)]
    pair={}
    for d in range(b+1):
        for f in range(d,b+1):
            lo=max(0,d+f-b)
            vals=[min(C[c],V[d-c][f-c]) for c in range(lo,d+1)]
            assert all(x>=y for x,y in zip(vals,vals[1:]))
            pair[d,f]=(lo,vals)
    k=comb(a,2)
    best=[-1]*(a*b+1)
    for ds in combinations_with_replacement(range(b+1),a):
        S=sum(ds)
        if S<b:continue
        cmin,_=moments(a,b,S)
        qs=[pair[ds[i],ds[j]] for i in range(a) for j in range(i+1,a)]
        lower=sum(lo for lo,vs in qs); upper=lower+sum(len(vs)-1 for lo,vs in qs)
        if upper<cmin:continue
        cap=sum(vs[0] for lo,vs in qs)
        if cap<=best[S]:continue
        extra=max(0,cmin-lower)
        if not extra:
            best[S]=max(best[S],cap);continue
        dp=[0]+[-1]*extra
        for lo,vs in qs:
            nd=[-1]*(extra+1)
            for i,z in enumerate(dp):
                if z<0:continue
                for j,v in enumerate(vs[:extra-i+1]):
                    nd[i+j]=max(nd[i+j],z+v)
            dp=nd
        assert dp[extra]>=0
        best[S]=max(best[S],dp[extra])
    oc=convolution(C,k);oe=convolution(H,k)
    for S in range(b,a*b+1):
        c,e=moments(a,b,S)
        old=min(oc[c],max(oe[:e+1]))
        assert best[S]>=0
        yield S,old,min(old,best[S]),1+a+S*G[q-a][p-1-b]


if __name__=='__main__':
    G,P=tables(39)
    K=5358876
    cases=[(18,21,3748128,161),(21,18,3910173,157),(19,20,3910173,139),(20,19,3963966,136)]
    for p,q,M,expected in cases:
        gap=K-M; excluded=[]; mx=(0,)
        for a in range(5,9):
            for b in range(2,9):
                if (a==5 and b<=4) or (a==6 and b<=3): continue
                for S,old,new,R in row_caps(G,P,p,q,a,b):
                    if old-new>mx[0]:mx=(old-new,a,b,S,old,new,R)
                    if R+new<gap<=R+old:excluded.append((a,b,S,old,new,R))
        assert len(excluded)==expected
        print(p,q,gap,len(excluded),mx)
    print('PASS: 593 additional coarse local exclusions; not a global order certificate.')
