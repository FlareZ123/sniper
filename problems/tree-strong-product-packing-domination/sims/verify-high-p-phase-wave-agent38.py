#!/usr/bin/env python3
"""Explicit phase-wave construction for zero ratio at high packing radius."""
from collections import deque


def prefix(b,d,p):
    Q,L=p+1,2*d+1
    delta=L-Q
    g, rem=divmod(b,Q)
    x=min(d,rem)
    rem-=x
    out=[x]
    for i in range(g):
        add=min(delta,rem)
        rem-=add
        x+=Q+add
        out.append(x)
    assert rem==0 and out[-1]==b
    return out


def tail(a,n,d,p):
    return [n-1-x for x in reversed(prefix(n-1-a,d,p))]


def schedules(d,p,k,s):
    Q,L=p+1,2*d+1
    delta=L-Q
    assert d>=2*delta>=2 and s>=2 and k>=0
    c=(d+delta-1)//delta
    C=(c-1)*Q
    n=2*C+Q+k*delta+1
    hubs=[]
    tips=[]
    armcounts=[s]+[2]*(2*k)+[s]
    for j in range(k+1):
        a=C+Q+j*delta
        b=C+j*delta
        hubs.extend([tail(a,n,d,p),prefix(b,d,p)])
        tips.extend([prefix(a,d,p)[:-1],tail(b,n,d,p)[1:]])
    def valid(xs):
        xs=sorted(xs)
        return xs and 0<=xs[0]<=d and n-1-d<=xs[-1]<n and all(Q<=y-x<=L for x,y in zip(xs,xs[1:]))
    for i,h in enumerate(hubs):
        assert valid(h+tips[i])
        if i:
            assert valid(h+hubs[i-1])
    assert len(tips[0])==len(tips[-1])==c
    cost=sum(len(h)+a*len(t) for h,t,a in zip(hubs,tips,armcounts))
    H=(n-1)//Q+1
    assert cost<=2*c*s+(6*k+2)*H
    return n,hubs,tips,armcounts,cost


def make_tree(d,arms):
    G=[[] for _ in arms]
    def new():
        G.append([])
        return len(G)-1
    def edge(u,v):
        G[u].append(v)
        G[v].append(u)
    for i in range(len(arms)-1):
        u=i
        for _ in range(d-1):
            v=new(); edge(u,v); u=v
        edge(u,i+1)
    tips=[]
    for i,a in enumerate(arms):
        group=[]
        for _ in range(a):
            u=i
            for _ in range(d):
                v=new(); edge(u,v); u=v
            group.append(u)
        tips.append(group)
    return G,tips


def bfs(G,y):
    D=[-1]*len(G); D[y]=0
    q=deque([y])
    while q:
        u=q.popleft()
        for v in G[u]:
            if D[v]<0:
                D[v]=D[u]+1; q.append(v)
    return D


def direct(d,p,k,s):
    n,hubs,ts,arms,cost=schedules(d,p,k,s)
    G,tips=make_tree(d,arms)
    centers=[]
    for i,h in enumerate(hubs):
        centers.extend((x,i) for x in h)
        centers.extend((x,y) for y in tips[i] for x in ts[i])
    assert len(centers)==cost==len(set(centers))
    D=[bfs(G,y) for y in range(len(G))]
    centers.sort()
    for i,(x,y) in enumerate(centers):
        for X,Y in centers[i+1:]:
            if X-x>p: break
            assert D[y][Y]>p,(d,p,k,s,(x,y),(X,Y))
    for y in range(len(G)):
        covered=0
        for x,z in centers:
            if D[y][z]<=d:
                lo,hi=max(0,x-d),min(n-1,x+d)
                covered|=((1<<(hi-lo+1))-1)<<lo
        assert covered==(1<<n)-1,(d,p,k,s,y)
    return n*len(G),cost


def main():
    checks=vertices=centers=0
    for d in range(2,8):
        for p in range((3*d-1)//2+1,2*d):
            for k in range(4):
                for s in (2,3,5):
                    v,c=direct(d,p,k,s)
                    checks+=1; vertices+=v; centers+=c
    print(checks,'direct BFS product checks;',vertices,'product vertices;',centers,'selected centers',flush=True)
    count=0
    for d in range(2,21):
        for p in range((3*d-1)//2+1,2*d):
            for k in (1,5,20,100):
                n,h,t,a,c=schedules(d,p,k,max(2,k*k))
                count+=1
    print(count,'larger schedule checks passed',flush=True)
    for d,p in ((2,3),(4,6),(4,7),(8,12),(8,15)):
        for k in (10,100,1000):
            s=k*k
            n,h,t,a,c=schedules(d,p,k,s)
            m=(n+2*d)//(2*d+1)
            print('d,p,k,n,s,upper_ratio=',d,p,k,n,s,c/(m*(s+3*k+1)))


if __name__=='__main__':
    main()
