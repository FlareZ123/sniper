#!/usr/bin/env python3
"""Exact rational regression of resistance-ranked pathification inequalities."""
from fractions import Fraction as F
from itertools import combinations, product

def resist(n, edges):
    a=[[F(0) for _ in range(2*(n-1))] for _ in range(n-1)]
    deg=[0]*n
    for u,v in edges:
        deg[u]+=1; deg[v]+=1
        if u: a[u-1][u-1]+=1
        if v: a[v-1][v-1]+=1
        if u and v: a[u-1][v-1]-=1; a[v-1][u-1]-=1
    for i in range(n-1): a[i][n-1+i]=1
    for j in range(n-1):
        p=next((i for i in range(j,n-1) if a[i][j]),None)
        if p is None: return None,deg
        a[j],a[p]=a[p],a[j]
        q=a[j][j]; a[j]=[z/q for z in a[j]]
        for i in range(n-1):
            if i==j: continue
            q=a[i][j]
            if q: a[i]=[x-q*y for x,y in zip(a[i],a[j])]
    inv=[[F(0)]*n for _ in range(n)]
    for i in range(1,n):
        for j in range(1,n): inv[i][j]=a[i-1][n-2+j]
    return [[inv[i][i]+inv[j][j]-2*inv[i][j] for j in range(n)] for i in range(n)],deg

def ht(R, mu, counts):
    m=sum(mu); t=[sum(w*x for w,x in zip(mu,row)) for row in R]
    return sum(counts[i]*counts[j]*(m*R[i][j]+abs(t[i]-t[j]))
               for i in range(len(R)) for j in range(i))

def check(b,edges,R,deg):
    order=sorted(range(b+1),key=lambda i:(R[0][i],i))
    rank={i:j for j,i in enumerate(order)}
    R=[[R[i][j] for j in order] for i in order]
    deg=[deg[i] for i in order]
    edges=[tuple(sorted((rank[i],rank[j]))) for i,j in edges]
    P=[[abs(i-j) for j in range(b+1)] for i in range(b+1)]
    delta=[i-R[0][i] for i in range(b+1)]
    g=[delta[i]-delta[i-1] for i in range(1,b+1)]
    D=sum(delta); E=len(edges); Delta=max(deg[1:]); K=b.bit_length()-1
    assert all(0<=x<=1 for x in g)
    assert D==sum((b-i)*x for i,x in enumerate(g))
    S=sum(delta[j]-delta[i] for i,j in combinations(range(1,b+1),2))
    er=sum(R[i][j]-(R[0][j]-R[0][i]) for i,j in combinations(range(1,b+1),2))
    assert 0<=er<=D+S
    seen=set(); extra=0
    for i,j in edges:
        if j==i+1 and (i,j) not in seen:
            seen.add((i,j)); continue
        extra+=(b-i+1)**2
    assert extra <= (36*K+8)*Delta*b*D
    assert D==0 if sorted(edges)==[(i,i+1) for i in range(b)] else D>=F(1,2)
    if deg[0]>=2 and b>=2:
        assert D>=min(F(b,2),b-1)
    for c in (3,7,30):
        n=c+b; M=c*(c-1)//2
        if M<max(E,b): continue
        counts=[c]+[1]*b
        eps=sum(counts[i]*counts[j]*abs(R[i][j]-P[i][j]) for i,j in combinations(range(b+1),2))
        assert eps<=2*n*D
        mu=[F(x,2) for x in deg]; mu[0]+=M
        mup=[F(1,2)]+[F(1)]*(b-1)+[F(1,2)]; mup[0]+=M
        a=ht(R,mu,counts); p=ht(P,mup,counts)
        assert a-p<=(-M*(2*c-1)+Delta*n*n*(36*K+15))*D
        if deg[0]==1:
            if M-E<=F(2*E,c) or c==30: continue
            ge=list(combinations(range(c),2))
            ge += [(0 if i==0 else c+i-1,c+j-1) for i,j in edges]
            rg,dg=resist(n,ge)
            true=ht(rg,[F(x,2) for x in dg],[1]*n)
            corr=b*(c-1)**2+(c-1)*(M+E)+F(2*E*(c-1),c)
            assert true-a==corr

if __name__=='__main__':
    count=0
    for b in range(1,5):
        opts=[range(3) if i==0 else range(2) for i,j in combinations(range(b+1),2)]
        for mult in product(*opts):
            edges=[e for e,k in zip(combinations(range(b+1),2),mult) for _ in range(k)]
            R,deg=resist(b+1,edges)
            if R is None: continue
            check(b,edges,R,deg); count+=1
    print(f'{count} exact connected rooted multigraphs passed')
