#!/usr/bin/env python3
"""Exact primal-dual and three-budget census checks for B>=6."""
from collections import deque
from fractions import Fraction as F
from random import Random
import itertools


def distances(adj, x):
    ds=[-1]*len(adj);ds[x]=0;q=deque([x])
    while q:
        v=q.popleft()
        for u in adj[v]:
            if ds[u]<0:ds[u]=ds[v]+1;q.append(u)
    return ds


def dp_pack(adj, scores, sep):
    par=[-1]*len(adj);order=[0]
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


def core_dual(par, weights, B, odd):
    n=len(par);core=[[] for _ in par];dep=[0]*n
    for v in range(1,n):
        u=par[v];core[u].append(v);core[v].append(u);dep[v]=dep[u]+1
    if odd:
        hp=next(iter({dep[h]%2 for h in weights}))
        assert all(dep[h]%2==hp for h in weights)
        center_parity=(hp+B-1)%2
        endpoint_parity=1-hp
    adj=[a[:] for a in core];attach=list(range(n));legs={}
    for h in weights:
        u=h;legs[h]=[]
        for _ in range(B-1):
            v=len(adj);adj.append([u]);adj[u].append(v);attach.append(h);legs[h].append(v);u=v
    od=[distances(adj,x) for x in range(len(adj))]
    scores=[sum(w for h,w in weights.items() if od[x][h]<=B-1) for x in range(len(adj))]
    W=dp_pack(adj,scores,2*B+1+odd);assert W>0
    if odd:
        full=[[] for _ in adj];mid={}
        for u in range(len(adj)):
            for v in adj[u]:
                if u<v:
                    j=len(full);full.append([u,v]);full[u].append(j);full[v].append(j);mid[j]=(u,v)
        rad=2*B+1
    else:full=adj;mid={};rad=B
    dr=distances(full,0)
    rel=[x for x,c in enumerate(scores) if c>0]
    balls={x:{v for v,d in enumerate(distances(full,x)) if d<=rad} for x in rel}
    top={x:min(balls[x],key=lambda v:dr[v]) for x in rel}
    order=sorted(rel,key=lambda x:-dr[top[x]])
    z=[0]*len(full);inc={}
    for x in order:
        inc[x]=max(0,scores[x]-sum(z[v] for v in balls[x]));z[top[x]]+=inc[x]
    occ=set();s=0
    for x in reversed(order):
        if inc[x] and not (balls[x]&occ):s+=scores[x];occ|=balls[x]
    assert sum(z)==s==W
    zz=[F(0)]*n
    for v,a in enumerate(z):
        if not a:continue
        if v in mid:
            x,y=mid[v]
            if x<n and y<n:target=x if dep[x]%2==endpoint_parity else y
            else:target=attach[x] if x>=n else attach[y]
        else:target=attach[v]
        zz[target]+=F(a,W)
    assert sum(zz)==1
    for x in rel:
        if not odd or (dr[x]//2)%2==center_parity:
            assert F(scores[x],W)<=sum(zz[h] for h in range(n) if od[x][h]<=B)
    D=[d[:n] for d in od[:n]]
    return W,zz,dep,D


def check(par, weights, B, odd, rng):
    n=len(par);W,z,dep,D=core_dual(par,weights,B,odd)
    ch=[[] for _ in par]
    for v in range(1,n):ch[par[v]].append(v)
    desc=[{u for u in range(n) if dep[u]-dep[v]==D[v][u]} for v in range(n)]
    U=[F(0)]*n;k=[0]*n
    for h,w in weights.items():
        if h:v=par[h];U[v]+=min(F(w,W),z[v]);k[v]+=1
    b=[sum(z[u] for u in range(n) if D[g][u]<=1) for g in range(n)]
    V=[min(U[v],b[par[v]]) if dep[v]>=2 else F(0) for v in range(n)]
    eps=F(rng.choice([1,2,4]),100);eta=F(rng.choice([3,5,8,15]),100)
    theta=F(rng.choice([4,8,15,30]),100);rho=F(rng.choice([3,8,15,30]),100)
    tau_b=F(rng.choice([10,20,50,100]),100);tau_t=F(1,5)
    P={v for v in range(n) if V[v]>=eps and z[v]<=eta}
    M=sum((z[v] for v in P),F(0));c=1-M;q=[z[v] if v not in P else F(0) for v in range(n)]
    def mass(a,S):return sum((a[u] for u in S),F(0))
    pp=[z[v] if v in P else F(0) for v in range(n)]
    balls=[[{u for u in range(n) if D[x][u]<=r} for x in range(n)] for r in range(max(B-3,4)+1)]
    t=[F(0)]*n
    for v in P:t[par[v]]+=V[v]
    for x in range(n):
        assert mass(t,balls[B-3][x])<=1
        assert mass(pp,balls[3][x])<=eta/eps
    for a in range(n):
        if mass(pp,{v for v in desc[a] if D[a][v]<=8})>theta:
            for g in ch[a]:t[g]=0
    e0=theta+eta/eps;e=e0+max(tau_t,c*tau_b/tau_t)
    for g in range(n):
        if b[g]>tau_b:t[g]=0
        assert t[g]<=c+e0
        assert t[g]<=mass(q,balls[3][g])+e
    # Use variable tau to exercise nonvacuous instances; only keep groups <=tau.
    tau=F(rng.choice([1,2,4,8,15,30]),100)
    for g in range(n):
        if t[g]>tau:t[g]=0
    # Delete close to heavy sibling and grandchild masses.
    for a in range(n):
        for j in (1,2):
            if mass(q,{v for v in desc[a] if D[a][v]==j})>rho:
                for g in balls[j+1][a]:t[g]=0
    for g in balls[1][0]:t[g]=0
    L=[mass(t,balls[1][x]) for x in range(n)]
    X={x for x in range(n) if q[x]>0 and L[x]>0};R=mass(q,X)
    qx=[q[x] if x in X else F(0) for x in range(n)]
    assert all(x and q[x]<=rho for x in X)
    for a in range(n):
        for j in (0,1,2):assert mass(qx,{v for v in desc[a] if D[a][v]==j})<=rho
    J=sum((q[x]*mass(pp,balls[4][x]) for x in X),F(0))
    K=sum((q[x]*mass(qx,balls[4][x]) for x in X),F(0))
    assert J<=5*eta/eps+6*rho and K<=30*rho*R
    Bq=sum(q[x]*L[x] for x in range(n));Bp=sum(pp[x]*L[x] for x in range(n))
    T=sum(t);assert Bp<=M*tau+2*eta*T
    assert Bq<=R*(c-R)+J+K+(2*B-3)*rho*(M+R)+tau*R
    assert sum(t[g]*b[g] for g in range(n))==Bq+Bp
    assert M*R*(1-M-R)<=F(1,27)
    return bool(P),bool(T),bool(X),bool(J),bool(K)


def sharp(B,k):
    par=[-1];layer=[0];branch=(1,(B+1)//2+1,B)
    for d in range(1,B+1):
        nxt=[]
        for v in layer:
            for _ in range(k if d in branch else 1):nxt.append(len(par));par.append(v)
        layer=nxt
    w={h:1 for h in layer};assert len(w)==k**3
    for odd in [False,True]:
        W,_,_,_=core_dual(par,w,B,odd)
        assert 3*k*k-3*k<=W<=3*k*k,(B,k,odd,W)
    return W


def main():
    rng=Random(371214);counts=[0]*5;cases=0
    for B,odd in itertools.product([6,7,8],[False,True]):
        for _ in range(100):
            n=rng.randrange(20,66);par=[-1]+[rng.randrange(i) for i in range(1,n)]
            dep=[0]*n
            for i in range(1,n):dep[i]=dep[par[i]]+1
            hp=rng.randrange(2);poss=[i for i in range(n) if not odd or dep[i]%2==hp]
            hubs=rng.sample(poss,rng.randrange(1,len(poss)+1));w={h:rng.randrange(1,21) for h in hubs}
            res=check(par,w,B,odd,rng);counts=[a+b for a,b in zip(counts,res)];cases+=1
    print('PASS',cases,'three-budget exact regressions; nonzero P,T,X,J,K:',counts)
    for B in [6,7]:
        print('B',B,'sharp family W:',[(k,sharp(B,k)) for k in [2,3,4]])

if __name__=='__main__':main()
