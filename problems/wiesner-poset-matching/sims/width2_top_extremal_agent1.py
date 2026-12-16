#!/usr/bin/env python3
from width2_extremal_agent1 import mubs

def construct(d,p,extra=0):
    q=d+2-p
    assert p>=3 and q>=3
    alpha=[1]*(d+max(0,d-q-3)+extra)+list(range(2,p))
    beta=[1]*(d+max(0,d-p-3))+list(range(2,q))
    gamma=list(range(d-p)); eta=list(range(d-q))
    lengths=[p,q,len(alpha),len(beta),len(gamma),len(eta),1]
    chains=[]; n=0
    for k in lengths:
        chains.append(list(range(n,n+k)));n+=k
    X,Y,A,B,W,V,T=chains;t=T[0]
    up=[(1<<i)|(1<<t) for i in range(n)]
    for C in chains:
        for k,i in enumerate(C): up[i]|=sum(1<<j for j in C[k:])
    for i,x in enumerate(X):
        up[x]|=sum(1<<j for j in B+W+V)+sum(1<<j for j,a in zip(A,alpha) if i<a)
    for i,y in enumerate(Y):
        up[y]|=sum(1<<j for j in A+W+V)+sum(1<<j for j,b in zip(B,beta) if i<b)
    for i,a in enumerate(A):
        up[a]|=sum(1<<j for j in W)+sum(1<<j for j,v in zip(V,eta) if i<v)
    for i,b in enumerate(B):
        up[b]|=sum(1<<j for j in V)+sum(1<<j for j,w in zip(W,gamma) if i<w)
    return up,chains

def check(d,p,extra):
    up,chains=construct(d,p,extra);n=len(up);q=d+2-p
    assert n==5*d-1+max(0,d-q-3)+max(0,d-p-3)+extra,(n,d,p)
    assert all(not (u & ((1<<i)-1)) for i,u in enumerate(up))
    for i,u in enumerate(up):
        for j in range(i,n):
            if u>>j&1: assert up[j]&~u==0
    mu=[[mubs(up,a,x) for x in range(n)] for a in range(n)]
    delta,pair=min((sum(not(mu[a][x]&mu[b][x]) for x in range(n) if x not in (a,b)),(a,b)) for a in range(n) for b in range(a+1,n))
    if delta!=d:
        names={i:f'{k}{j+1}' for k,C in zip('XYABWVT',chains) for j,i in enumerate(C)}
        print('FAIL',d,p,extra,n,delta,tuple(names[i] for i in pair),[names[x] for x in range(n) if x not in pair and not(mu[pair[0]][x]&mu[pair[1]][x])]);return False
    return True
if __name__=='__main__':
    count=0
    for d in range(4,21):
        for p in range(3,d):
            for e in range(3):
                assert check(d,p,e);count+=1
        print(d,count,flush=True)
    print('PASS',count)
