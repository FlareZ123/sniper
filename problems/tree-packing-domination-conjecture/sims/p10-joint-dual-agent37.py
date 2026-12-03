#!/usr/bin/env python3
"""Exact small-instance regression for the p=10 and same-parity p=11 dual census."""
from collections import deque
from fractions import Fraction as F
from random import Random


def distances(adj, x):
    ds = [-1]*len(adj); ds[x]=0; q=deque([x])
    while q:
        v=q.popleft()
        for u in adj[v]:
            if ds[u]<0:
                ds[u]=ds[v]+1; q.append(u)
    return ds


def dp_pack(adj, scores, sep):
    par=[-1]*len(adj); order=[0]
    for v in order:
        for u in adj[v]:
            if u!=par[v]:par[u]=v;order.append(u)
    dp={}
    for v in reversed(order):
        d={sep:0}
        if scores[v]>0:d[0]=scores[v]
        for u in adj[v]:
            if par[u]!=v:continue
            e={}
            for i,a in d.items():
                for j,b in dp[u].items():
                    j=min(sep,j+1)
                    if i+j>=sep:e[min(i,j)]=max(e.get(min(i,j),-1),a+b)
            d=e
        dp[v]=d
    return max(dp[0].values())


def check(par, weights, odd, rng):
    n=len(par); core=[[] for _ in par]; dep=[0]*n
    for v in range(1,n):
        u=par[v]; core[u].append(v); core[v].append(u);dep[v]=dep[u]+1
    if odd:
        parity=next(iter({dep[h]%2 for h in weights}))
        assert all(dep[h]%2==parity for h in weights)
    adj=[a[:] for a in core]; attach=list(range(n)); legs={}
    for h in weights:
        u=h; legs[h]=[]
        for _ in range(4):
            v=len(adj);adj.append([u]);adj[u].append(v);attach.append(h);legs[h].append(v);u=v
    od=[distances(adj,x) for x in range(len(adj))]
    scores=[sum(w for h,w in weights.items() if od[x][h]<=4) for x in range(len(adj))]
    W=dp_pack(adj,scores,12 if odd else 11)
    assert W>0
    # Subdivide for odd separation. New points have their original edge endpoints.
    if odd:
        full=[[] for _ in adj]; mid={}
        for u in range(len(adj)):
            for v in adj[u]:
                if u<v:
                    j=len(full);full.append([u,v]);full[u].append(j);full[v].append(j);mid[j]=(u,v)
        rad=11
    else:full=adj;mid={};rad=5
    droot=distances(full,0)
    relevant=[x for x,c in enumerate(scores) if c>0]
    balls={x:{v for v,d in enumerate(distances(full,x)) if d<=rad} for x in relevant}
    top={x:min(balls[x],key=lambda v:droot[v]) for x in relevant}
    order=sorted(relevant,key=lambda x:-droot[top[x]])
    z=[0]*len(full); inc={}
    for x in order:
        inc[x]=max(0,scores[x]-sum(z[v] for v in balls[x]));z[top[x]]+=inc[x]
    occupied=set();s=0
    for x in reversed(order):
        if inc[x] and not (balls[x]&occupied):
            s+=scores[x];occupied|=balls[x]
    assert sum(z)==s==W
    zz=[F(0)]*n
    for v,a in enumerate(z):
        if not a:continue
        if v in mid:
            x,y=mid[v]
            if x<n and y<n: target=x if dep[x]%2!=parity else y
            else:target=attach[x] if x>=n else attach[y]
        else:target=attach[v]
        zz[target]+=F(a,W)
    assert sum(zz)==1
    for x in relevant:
        if not odd or (droot[x]//2)%2==parity:
            assert F(scores[x],W)<=sum(zz[h] for h in range(n) if od[x][h]<=5)
    D=[d[:n] for d in od[:n]]
    ch=[[] for _ in par]
    for v in range(1,n):ch[par[v]].append(v)
    desc=[]
    for v in range(n):
        # rooted descendant iff root depths differ by tree distance
        desc.append({u for u in range(n) if dep[u]-dep[v]==D[v][u]})
    U=[F(0)]*n;k=[0]*n
    for h,w in weights.items():
        if h:
            v=par[h];U[v]+=min(F(w,W),zz[v]);k[v]+=1
    b=[sum(zz[u] for u in range(n) if D[g][u]<=1) for g in range(n)]
    V=[min(U[v],b[par[v]]) if dep[v]>=2 else F(0) for v in range(n)]
    # Vary rational cutoffs to exercise the exact geometric estimates
    # independently of the asymptotic choice of exponents.
    eps=F(rng.choice([1,2,4]),100);eta=F(rng.choice([4,8,15,30]),100)
    theta=F(rng.choice([8,15,30,70]),100);rho=F(rng.choice([8,15,30,70]),100)
    tau_b=F(rng.choice([10,20,50,100]),100);tau_t=F(1,5)
    P={v for v in range(n) if V[v]>=eps and zz[v]<=eta}
    M=sum((zz[v] for v in P),F(0));c=1-M
    q=[zz[v] if v not in P else F(0) for v in range(n)]
    def p_mass(S):return sum((zz[v] for v in S if v in P),F(0))
    t=[F(0)]*n
    for v in P:t[par[v]]+=V[v]
    for x in range(n):
        assert sum(t[g] for g in range(n) if D[x][g]<=2)<=1
        assert p_mass({v for v in range(n) if D[x][v]<=3})<=eta/eps
    for a in range(n):
        if p_mass({v for v in desc[a] if D[a][v]<=8})>theta:
            for g in ch[a]:t[g]=0
    e0=theta+eta/eps;e=e0+max(tau_t,c*tau_b/tau_t)
    for g in range(n):
        if b[g]>tau_b:t[g]=0
        assert t[g]<=c+e0
        assert t[g]<=sum(q[x] for x in range(n) if D[g][x]<=3)+e
    for a in range(n):
        if sum(q[x] for x in ch[a])>rho:
            for g in range(n):
                if D[a][g]<=2:t[g]=0
    for g in range(n):
        if D[0][g]<=1:t[g]=0
    L=[sum(t[g] for g in range(n) if D[x][g]<=1) for x in range(n)]
    X={x for x in range(n) if q[x]>0 and L[x]>0}
    R=sum((q[x] for x in X),F(0))
    assert all(x and sum(q[u] for u in ch[par[x]])<=rho for x in X)
    J=sum((q[x]*p_mass({v for v in range(n) if D[x][v]<=4}) for x in X),F(0))
    assert J<=5*eta/eps+6*rho
    Bq=sum(q[x]*L[x] for x in range(n));Bp=sum(zz[x]*L[x] for x in P)
    assert Bq<=c*R+J+7*rho*M+c*e0
    T=sum(t);mg=[sum((zz[v] for v in ch[g] if v in P),F(0)) for g in range(n)]
    cross=sum(mg[g]*sum(q[x] for x in X if D[x][g]<=3) for g in range(n))
    assert cross<=J
    assert Bp<=M*(c-R+e)+J+2*eta*T
    B=sum(t[g]*b[g] for g in range(n));assert B==Bq+Bp
    assert M*(M*(c-R)+c*R)<=F(4,27)
    return bool(X),bool(P),bool(T),bool(J)


def main():
    rng=Random(3710);cases=0;counts=[0]*4
    for odd in [False,True]:
        for _ in range(200):
            n=rng.randrange(12,65)
            par=[-1]+[rng.randrange(i) for i in range(1,n)]
            dep=[0]*n
            for i in range(1,n):dep[i]=dep[par[i]]+1
            parity=rng.randrange(2)
            poss=[i for i in range(n) if not odd or dep[i]%2==parity]
            hubs=rng.sample(poss,rng.randrange(1,len(poss)+1))
            w={h:rng.randrange(1,21) for h in hubs}
            res=check(par,w,odd,rng);cases+=1
            counts=[a+b for a,b in zip(counts,res)]
    print('PASS',cases,'exact primal-dual/DP and geometric census cases; nonzero X,P,T,J:',counts)

if __name__=='__main__':main()
