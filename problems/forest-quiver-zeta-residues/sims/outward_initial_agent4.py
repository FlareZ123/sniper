#!/usr/bin/env python3
"""Literal weighted ideal-chain check of outward rank-two initial coefficient."""
from random import Random

def literal(weights, parents, cutoff):
    n=len(weights); M=sum(weights); out=[0]*n
    for p in parents[1:]:out[p]+=1
    E=[weights[i]+M*(1-out[i]) for i in range(n)]
    full=(1<<n)-1; chains={}; H=[1]+[0]*cutoff
    for I in range(1,full):
        if any(I>>i&1 and not I>>parents[i]&1 for i in range(1,n)):continue
        e=sum(E[i] for i in range(n) if I>>i&1);assert e
        a=[1]+[0]*cutoff
        for J,b in chains.items():
            if J&I==J:
                for k,v in enumerate(b):a[k]+=v
        c=[0]*(cutoff+1)
        for k in range(0 if e>0 else -e,cutoff+1,abs(e)):
            for i in range(cutoff+1-k):c[i+k]+=(-1 if e>0 else 1)*a[i]
        chains[I]=c
        for i,v in enumerate(c):H[i]+=v
    return H

def predicted(weights, parents):
    n=len(weights);children=[[] for _ in weights]
    for i,p in enumerate(parents[1:],1):children[p].append(i)
    h=len(children[0]);assert h>=3
    branch=[]
    for a in children[0]:
        stack=[a];leaf=[]
        while stack:
            v=stack.pop()
            if children[v]:stack.extend(children[v])
            else:leaf.append(weights[v])
        b=min(leaf);branch.append((b,leaf.count(b)))
    B=min(a+b for i,(a,_) in enumerate(branch) for b,_ in branch[i+1:]);C=sum(c*d for i,(a,c) in enumerate(branch) for b,d in branch[i+1:] if a+b==B)
    return [1-h]+[0]*(B-1)+[-C]

def truncation(weights, parents):
    n=len(weights);children=[[] for _ in weights];m=weights[:]
    for i,p in enumerate(parents[1:],1):children[p].append(i)
    for i in reversed(range(1,n)):m[parents[i]]+=m[i]
    D=m[0]-max(m[i] for i in children[0]);A={}
    for v in reversed(range(1,n)):
        a=[[0]*D for _ in range(D)];a[0][0]=1
        for r in range(1,D):
            for k in range(min(r,(D-1)//m[v])+1):
                j=r-k
                if j==0:a[r][k*m[v]]+=1
                else:
                    for c in children[v]:
                        for d,z in enumerate(A[c][j][:D-k*m[v]]):a[r][d+k*m[v]]+=z
        A[v]=a
    ans=[1-len(children[0])]+[0]*(D-1)
    for j,u in enumerate(children[0]):
        for v in children[0][j+1:]:
            for r in range(1,D):
                for i,z in enumerate(A[u][r]):
                    if z:
                        for k,w in enumerate(A[v][r][:D-i]):ans[i+k]-=z*w
    return ans

def main():
    rng=Random(408104);total=0
    for _ in range(3000):
        n=rng.randrange(4,11);h=rng.randrange(3,n);parents=[-1]+[0]*h
        for i in range(h+1,n):parents.append(rng.randrange(i))
        weights=[rng.randrange(1,8) for _ in range(n)]
        expect=predicted(weights,parents);got=literal(weights,parents,len(expect)-1)
        assert got==expect,(weights,parents,got,expect)
        if total<300:
            t=truncation(weights,parents);assert t==literal(weights,parents,len(t)-1),(weights,parents,t)
        total+=1
    print('PASS',total,'literal weighted outward initial coefficients; 300 full truncations')
if __name__=='__main__':main()
