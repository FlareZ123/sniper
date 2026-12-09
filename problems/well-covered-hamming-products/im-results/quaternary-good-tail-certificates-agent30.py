"""Exhaustive residual-prefix classifier and exact constructive certificates for A=4.
Python standard library only. Proof of the sufficient criteria is in the manuscript.
Every finite residual prefix has a full-size distance code for all good tails.
"""
from itertools import product
from math import isqrt

def power_ge(q,n):
    z=q
    while z<n:z*=q
    return z

def is_prime(n):return n>=2 and all(n%d for d in range(2,isqrt(n)+1))

def sufficient(a):
    m=len(a); A=a[-1]; D=sum(v-1 for v in a); Q=D+1; k=m-1
    assert A==4 and m>=5
    if len(set(a))==1:return True
    if any(is_prime(p) for p in range(max(A,m+5),D//2+1)):return True
    for q in (2,3,4):
        if not a[-2]<=q<=A:continue
        B=power_ge(q,k)
        if B==k:
            if Q>=B*a[0]:return True
            B*=q
        if Q>=B:return True
    P=4
    for p in (2,3):
        M=power_ge(p,max(A,2*P))
        while M<=2*D:
            E=power_ge(p,max(m,M)); L=(M-1)//(p-1)
            if sum(v%p==0 for v in a)>=L and E<=2*D:
                if E<=Q or sum(v>M//p for v in a)<=E//M:return True
            M*=p
    return False

def dsatur(adj):
    n=len(adj); colors=[-1]*n; used=[set() for _ in range(n)]
    for _ in range(n):
        v=max((i for i in range(n) if colors[i]<0),key=lambda i:(len(used[i]),len(adj[i]),-i))
        c=0
        while c in used[v]:c+=1
        colors[v]=c
        for w in adj[v]:used[w].add(c)
    assert all(colors[i]!=colors[j] for i in range(n) for j in adj[i])
    return colors

def certificate(a):
    D=sum(v-1 for v in a)
    code=[(*x,(-sum(x))%a[-1]) for x in product(*(range(v) for v in a[:-1]))]
    n=len(code)
    dist=[[sum(u!=v for u,v in zip(x,y)) for y in code[:i]] for i,x in enumerate(code)]
    assert min(min(row) for row in dist[1:])>=2
    l=1; log=[]
    while 1+2**(l-1)*D<n:
        adj=[[] for _ in range(n)]
        for i,row in enumerate(dist):
            for j,d in enumerate(row):
                if d==l+1:adj[i].append(j);adj[j].append(i)
        color=dsatur(adj); q=max(color)+1; Q=1+2**(l-1)*D
        assert q<=Q,(a,l,q,Q)
        for i,row in enumerate(dist):
            for j in range(i):row[j]+=color[i]!=color[j]
        assert min(min(row) for row in dist[1:])>=l+2
        log.append((q,Q));l+=1
    assert 1+2**(l-1)*D>=n
    return n,log

if __name__=='__main__':
    residual=[]
    for b in range(7):
        for d in range(1,7-b):
            for c in range(120-b-d):
                a=[2]*b+[3]*c+[4]*d
                if len(a)>=5 and not sufficient(a):residual.append((b,c,d))
    expected=[(1,3,2),(1,2,3),(2,2,2),(2,3,2),(2,1,3),(2,0,4),(3,1,2),(3,2,2),(3,0,3),(3,1,3),(4,0,2),(4,1,2),(4,2,2)]
    assert set(residual)==set(expected),(residual,expected)
    for b,c,d in residual:
        n,log=certificate([2]*b+[3]*c+[4]*d)
        print((b,c,d), 'size',n, 'used/available',log,flush=True)
    print('All',len(residual),'residual prefixes passed.')
