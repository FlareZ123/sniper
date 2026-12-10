#!/usr/bin/env python3
"""Exact rational cactus bridge-component surgery diagnostics (Agent 10)."""
from fractions import Fraction as Q
from itertools import product
from random import Random

def solve(A,b):
    n=len(b);a=[list(row)+[rhs] for row,rhs in zip(A,b)]
    for i in range(n):
        p=next(j for j in range(i,n) if a[j][i]);a[i],a[p]=a[p],a[i]
        v=a[i][i];a[i]=[x/v for x in a[i]]
        for j in range(n):
            if i==j:continue
            v=a[j][i]
            if v:a[j]=[x-v*y for x,y in zip(a[j],a[i])]
    return [row[-1] for row in a]

def potential(n,edges,R,eta):
    par=list(range(n))
    def root(v):
        while par[v]!=v:v=par[v]
        return v
    for (u,v),r in zip(edges,R):
        if r==0:par[root(u)]=root(v)
    ids={v:i for i,v in enumerate(sorted(set(root(j) for j in range(n))))}
    k=len(ids);idx=[ids[root(v)] for v in range(n)]
    A=[[Q(0) for _ in range(k)] for _ in range(k)];b=[Q(0)]*k
    for v in range(n):b[idx[v]]+=eta[v]
    for (u,v),r in zip(edges,R):
        if r==0:continue
        i,j=idx[u],idx[v]
        A[i][i]+=1/r;A[j][j]+=1/r;A[i][j]-=1/r;A[j][i]-=1/r
    p=solve([row[:-1] for row in A[:-1]],b[:-1])+[Q(0)]
    return [p[idx[v]] for v in range(n)]

def energy(n,edges,R,eta):
    p=potential(n,edges,R,eta)
    return sum((a*b for a,b in zip(p,eta)),Q(0))

def penalty(d):return Q((d-2)*(d-3),6*d)
def f(x):return 2*x*(1-x)

def check(cycles,beta,mu):
    n=len(beta);edges=[(u,v) for c in cycles for u,v in zip(c,c[1:]+c[:1])]
    d=beta.copy()
    for u,v in edges:d[u]+=1;d[v]+=1
    rho=[Q(1,2)-Q(1,x) for x in d];R=[rho[u]+rho[v] for u,v in edges]
    t=sum(beta);ret=[v for v in range(n) if d[v]>=3];B=len(ret);ix={v:i for i,v in enumerate(ret)}
    kcyc=[];kes=[];kr=[];loops=[0]*n;loopverts=[];parallelverts=[];cdeg=[0]*n
    for C in cycles:
        inds=[i for i,v in enumerate(C) if d[v]>=3];assert inds
        if len(inds)==1:
            loops[C[inds[0]]]+=1;loopverts.extend(v for v in C if d[v]==2)
            continue
        ids=[]
        for i,j in zip(inds,inds[1:]+inds[:1]):
            u,v=C[i],C[j];ids.append(len(kes));kes.append((ix[u],ix[v]))
            kr.append(rho[u]+rho[v]);cdeg[u]+=1
        kcyc.append(ids)
        if len(ids)==2:
            choices=[v for v in C if d[v]==2];assert choices;parallelverts.append(choices[0])
    # Original exact electrical component cost, ignoring common -sum_i x_i^2.
    dv=[];fv=[]
    for v in range(n):
        eta=mu.copy();eta[v]-=1
        rp=[r+(Q(1,d[v]) if v in e else 0) for e,r in zip(edges,R)]
        x=d[v]*(energy(n,edges,rp,eta)-energy(n,edges,R,eta));dv.append(x)
        fv.append(Q(1,2)+Q(1,d[v])-x)
    RH=sum(fv,Q(0))-1+Q(t-2,6)
    # Kernel incoming currents at branch targets, and exact target perturbation.
    a=[[Q(0)]*len(kes) for _ in ret]
    for j,v in enumerate(ret):
        eta=[mu[x] for x in ret];eta[j]-=1
        p=potential(B,kes,kr,eta)
        for i,(u,w) in enumerate(kes):
            if w==j:a[j][i]=(p[u]-p[w])/kr[i]
            if u==j:a[j][i]=(p[w]-p[u])/kr[i]
        assert all(x>=0 for x in a[j])
        assert dv[v]<=sum(x*x for x in a[j])
        kp=[r+(Q(1,d[v]) if j in e else 0) for e,r in zip(kes,kr)]
        assert dv[v]==d[v]*(energy(B,kes,kp,eta)-energy(B,kes,kr,eta))
    # Resistance-weighted deletion in each nonloop cycle.
    qs=[Q(0)]*len(kes)
    for C in kcyc:
        total=sum(kr[i] for i in C)
        for i in C:qs[i]=kr[i]/total
    mean=[[Q(0)]*len(kes) for _ in ret];msq=Q(0);recip=Q(0);rt=Q(0);wsum=Q(0);best=None
    for deleted in product(*kcyc):
        w=Q(1)
        for i in deleted:w*=qs[i]
        wsum+=w;deleted=set(deleted);adj=[[] for _ in ret];dt=[beta[v] for v in ret]
        for i,(u,v) in enumerate(kes):
            if i in deleted:continue
            adj[u].append((v,i));adj[v].append((u,i));dt[u]+=1;dt[v]+=1
        cuts=Q(0)
        for i,(u,v) in enumerate(kes):
            if i in deleted:continue
            seen={u};stack=[u]
            while stack:
                x=stack.pop()
                for y,j in adj[x]:
                    if j!=i and y not in seen:seen.add(y);stack.append(y)
            s=sum(mu[ret[j]] for j in seen)
            mean[v][i]+=w*s;mean[u][i]+=w*(1-s);msq+=w*(s*s+(1-s)*(1-s));cuts+=f(s)
        rec=sum(Q(1,dt[j])-Q(1,d[v]) for j,v in enumerate(ret));recip+=w*rec
        cost=sum(penalty(x) for x in dt)+cuts;rt+=w*cost
        best=cost if best is None else min(best,cost)
    assert wsum==1 and mean==a
    V=sum((q*(1-q) for q in qs),Q(0))
    var=msq-sum(x*x for row in a for x in row)
    assert var>=V/2
    for v in loopverts:assert fv[v]==Q(1,2)
    for v in parallelverts:assert fv[v]>Q(1,6)
    assert RH-rt>=sum(fv[v] for v in range(n) if d[v]==2)+V/2-recip
    if t>=4:assert RH>rt,(cycles,beta,mu,RH,rt)
    return RH-rt,RH-best,len(kes),len(loopverts),len(parallelverts)

def main():
    rng=Random(10);count=0;worst=None;loops=pars=0
    # Include all-ports, concentrated ports, b=1 loop, b=2 parallel, articulation cases.
    for z in range(160):
        cycles=[];n=0
        for j in range(rng.randint(1,3)):
            l=rng.randint(3,5)
            if j==0:C=list(range(l));n=l
            else:C=[rng.randrange(n)]+list(range(n,n+l-1));n+=l-1
            cycles.append(C)
        beta=[0]*n
        for _ in range(rng.randint(4,24)):beta[rng.randrange(n)]+=1
        if z%8==0:beta=[sum(beta)]+[0]*(n-1)
        if z%8==1:beta=[2,2]+[0]*(n-2)
        for j in range(2):
            if j==0:
                mu=[Q(0)]*n;mu[rng.choice([v for v in range(n) if beta[v]])]=Q(1)
            else:
                w=[rng.randint(0,8)*x for x in beta]
                if sum(w)==0:w=beta
                mu=[Q(x,sum(w)) for x in w]
            gap,best,b,lo,pa=check(cycles,beta,mu);count+=1;loops+=lo;pars+=pa
            if worst is None or gap<worst[0]:worst=(gap,cycles,beta,mu,best)
    print('PASS exact cactus mixtures',count,'loop-target checks',loops,'parallel-target checks',pars)
    print('minimum sampled mean-tree improvement',worst)
if __name__=='__main__':main()
