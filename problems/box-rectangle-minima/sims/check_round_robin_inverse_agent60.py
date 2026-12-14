"""Finite diagnostics for the round-robin pair-trade inverse, Agent60."""
from fractions import Fraction as F
from itertools import combinations
from random import Random

def data(n):
    m=n-1; E=list(combinations(range(n),2)); ix={e:i for i,e in enumerate(E)}
    def edge(a,b): return ix[tuple(sorted((a,b)))]
    sig=[]; trades=[]
    for s in range(m):
        p=[m if x==s else s if x==m else (2*s-x)%m for x in range(n)]
        sig.append(p)
        pairs=[(x,p[x]) for x in range(n) if x<p[x]]
        for (a,b),(c,d) in combinations(pairs,2):
            trades.append(((edge(a,c),1),(edge(b,d),1),(edge(a,d),-1),(edge(b,c),-1)))
    A=[[0]*len(E) for _ in E]
    for i,(u,v) in enumerate(E):
        for p in sig:
            if p[u]!=v:A[i][edge(p[u],p[v])]+=1
    assert all(sum(row)==n-2 for row in A)
    assert all(A[i][j]==A[j][i] for i in range(len(E)) for j in range(len(E)))
    for i,(u,v) in enumerate(E):
        if v==m:continue
        d=(v-u)%m
        expected=[0]*len(E)
        for x in range(m):expected[edge(x,(x+d)%m)]+=1
        for x in (u,(u-d)%m,(u+d)%m):expected[edge(x,(x+d)%m)]-=1
        expected[edge(m,(u-d)%m)]+=1
        expected[edge(m,(u+2*d)%m)]+=1
        assert A[i]==expected,(n,u,v)
    return E,A,trades

def solve(A,b):
    m=len(A); a=[[F(x) for x in row]+[F(y)] for row,y in zip(A,b)]
    for j in range(m):
        assert a[j][j]
        v=a[j][j];a[j]=[x/v for x in a[j]]
        for i in range(j+1,m):
            if a[i][j]:
                v=a[i][j];a[i]=[x-v*y for x,y in zip(a[i],a[j])]
    z=[F(0)]*m
    for i in reversed(range(m)):z[i]=a[i][-1]-sum(a[i][j]*z[j] for j in range(i+1,m))
    return z

def check(n,exact=True):
    E,A,T=data(n);m=len(E);rng=Random(n)
    for t in range(8 if exact else 2):
        X=[0]*m
        for trade in T:
            c=rng.randrange(-7,8)
            for i,s in trade:X[i]+=s*c
        assert all(sum(X[i] for i,e in enumerate(E) if u in e)==0 for u in range(n))
        K=[0]*m
        for trade in T:
            d=sum(X[i]*s for i,s in trade)
            for i,s in trade:K[i]+=s*d
        assert K==[n*X[i]+sum(a*x for a,x in zip(A[i],X)) for i in range(m)]
        if not exact:continue
        L=[[a+(n if i==j else 0) for j,a in enumerate(row)] for i,row in enumerate(A)]
        z=solve(L,X)
        assert all(sum(z[i] for i,e in enumerate(E) if u in e)==0 for u in range(n))
        assert n*max(map(abs,z))<=10*max(map(abs,X))
        Y=[F(0)]*m
        for trade in T:
            c=sum(z[i]*s for i,s in trade)
            for i,s in trade:Y[i]+=s*c
        assert Y==X
    print(n,len(E),len(T),'PASS')

if __name__=='__main__':
    for n in range(8,15,2):check(n,True)
    for n in (16,18,20,30,40):check(n,False)
