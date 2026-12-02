#!/usr/bin/env python3
"""Independent exact diagnostics for prescribed de Bruijn Hamilton-prefix counts."""
import collections


def det(a):
    a=[row[:] for row in a]; n=len(a); d=1; sign=1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k];sign=-sign
        p=a[k][k]
        for i in range(k+1,n):
            v=a[i][k]
            for j in range(k+1,n):
                x=p*a[i][j]-v*a[k][j]
                assert x%d==0
                a[i][j]=x//d
            a[i][k]=0
        d=p
    return sign*a[-1][-1] if n else 1


def hamilton_cycles(n):
    m=1<<n;mask=m-1
    def dfs(path,seen):
        if len(path)==m:
            if ((path[-1]<<1)&mask)==0:yield tuple(path)
            return
        for b in (0,1):
            y=((path[-1]<<1)&mask)|b
            if not ((seen>>y)&1):
                path.append(y);yield from dfs(path,seen|(1<<y));path.pop()
    yield from dfs([0],1)


def perms(cycle):
    H=[0]*len(cycle)
    for x,y in zip(cycle,cycle[1:]+cycle[:1]):H[x]=y
    G=[x^1 for x in H]
    Gi=[0]*len(G)
    for x,y in enumerate(G):Gi[y]=x
    return H,G,Gi


def direct_count(H,G,cycle,a,p):
    m=len(H); root=a; removed=set(cycle[:p]); edges=[]
    for x in range(m):
        if x not in removed:edges.append((x,H[x]))
        edges.append((x,m+H[x]))
        edges.extend(((m+x,G[x]),(m+x,m+G[x])))
    A=[[0]*(2*m-1) for _ in range(2*m-1)]
    for x,y in edges:
        if x==root or x==y:continue
        i=x-(x>root); A[i][i]+=1
        if y!=root:A[i][y-(y>root)]-=1
    return det(A)*(2 if p==0 else 1)


def reduced_count(H,G,Gi,cycle,a,p):
    m=len(H); T=set(cycle[p:]); B=[]
    for i in range(m):
        row=[0]*m
        if i==a:
            row[Gi[i]]+=2;row[i]-=1
        elif i in T:
            row[Gi[i]]+=2;row[i]-=1;row[Gi[H[i]]]-=1
        else:
            row[Gi[i]]+=2;row[i]-=1;row[H[i]]-=1
        B.append(row)
    k=len(T-{a}); d=abs(det(B))
    return d*(1<<k)*(2 if p==0 else 1),d


def valuation(x):
    assert x>0
    return (x&-x).bit_length()-1


def cycles_of_f(H,T,a):
    m=len(H);done={a};c=0
    for i in range(m):
        seen=set();x=i
        while x not in done and x not in seen:
            seen.add(x);x=(x^(m>>1)) if x in T else H[x]
        c+=x in seen;done.update(seen)
    return c


def brute_euler(H,G,cycle,a,p):
    m=len(H); T=set(cycle[p:]); edges=[]
    for x in range(m):
        if x in T:edges.append((x,H[x]))
        edges.append((x,m+H[x]))
        edges.extend(((m+x,G[x]),(m+x,m+G[x])))
    adj=[[] for _ in range(2*m)]
    for i,(x,y) in enumerate(edges):adj[x].append((i,y))
    start=H[cycle[p-1]] if p else a
    def dfs(x,mask):
        if mask==(1<<len(edges))-1:return int(x==a)
        return sum(dfs(y,mask|(1<<i)) for i,y in adj[x] if not ((mask>>i)&1))
    return dfs(start,0)


def main():
    checks=brute=0
    for n in range(1,5):
        m=1<<n; hist=collections.Counter(); par=collections.Counter(); count=0
        for cyc in hamilton_cycles(n):
            H,G,Gi=perms(cyc)
            assert all(Gi[H[i]]==i^(m>>1) for i in range(m))
            for rot in range(m):
                cycle=cyc[rot:]+cyc[:rot];a=cycle[0]
                for p in range(m+1):
                    T=set(cycle[p:]); c=cycles_of_f(H,T,a)
                    x=direct_count(H,G,cycle,a,p)
                    y,d=reduced_count(H,G,Gi,cycle,a,p)
                    assert x==y and x>0, (n,cycle,p,x,y)
                    assert valuation(d)>=c and (d%2==1)==(c==0)
                    if p>0 and T:
                        t0=cycle[p];lead=m>>1
                        formula=sum((i^lead) in T for i in T)//2+int((t0^lead) not in T|{a})
                        assert c==formula
                    if n<=2:
                        assert brute_euler(H,G,cycle,a,p)==x
                        brute+=1
                    if p==m-(n+1):
                        hist[x]+=1;par[(len(T-{a}),c,valuation(x))]+=1
                    checks+=1;count+=1
        print('n',n,'cases',count,'literal-count histogram',dict(sorted(hist.items())),'(k,c,v2) histogram',dict(sorted(par.items())))
    print('PASS direct/reduced',checks,'independent brute Euler trails',brute)

if __name__=='__main__':main()
