#!/usr/bin/env python3
"""Ordered two-marker spine construction: finite structural tests and bound DP."""
from itertools import combinations
from math import comb
from random import Random

def marker_degrees(ks):
    return [k-1 if t==0 else k-2 for t,k in enumerate(ks)]

def check(n,r,ks,seed):
    assert sum(ks)<=r-2
    rng=Random(seed);deg=marker_degrees(ks);ends=[];K=0
    for k in ks:K+=k;ends.append(K)
    M=[]
    for t,(k,d) in enumerate(zip(ks,deg)):
        prob=min(1.,(2.7 if t==0 else 2.)/comb(k,d))
        M.append({a for a in combinations(range(1,n+1),d) if rng.random()<prob})
    def marked(B,t):return any(a in M[t] for a in combinations(B,deg[t]))
    def classify(A):
        start=0
        for t,K in enumerate(ends):
            if marked(A[start:K-1],t):return False,t
            if marked(A[start:K],t):return True,t
            start=K
        return False,len(ks)
    def checksum(T):
        y=T[0];return sum(x-y for x in T)%(n-y+1)==0
    def equations(A,t):
        return [A[ends[s]-1:] for s in range(min(t+1,len(ks))) if checksum(A[ends[s]-1:])]
    A=list(combinations(range(1,n+1),r));status={a:classify(a) for a in A}
    H0={a for a,(dense,t) in status.items() if dense or equations(a,t)}
    good=set()
    for a,(dense,t) in status.items():
        if not dense:continue
        K=ends[t];tail=a[K:];y=tail[0]
        x=y+(-sum(z-y for z in tail))%(n-y+1)
        if x in a:continue
        c=tuple(sorted(a+(x,)));assert c[:K]==a[:K]
        for h in range(r+1):
            b=c[:h]+c[h+1:];dd,tt=status[b]
            if h>=K:assert dd and tt==t
            if not dd:assert tt>=t and c[K:] in equations(b,tt)
            assert b in H0
        good.add(a)
    H=set();C=0;leading=0;rank2=0
    for c in combinations(range(1,n+1),r+1):
        faces=[c[:i]+c[i+1:] for i in range(r+1)]
        start=0;first=len(ks);witness=[];short=False
        for t,K in enumerate(ends):
            if marked(c[start:K],t):
                first=t;short=marked(c[start:K-1],t)
                marker=next(m for m in combinations(c[start:K],deg[t]) if m in M[t])
                witness=[i for i in range(start,K) if c[i] not in marker]
                break
            start=K
        if first==len(ks):witness=list(range(start,r+1))[:2]
        assert witness and all(status[faces[i]]==(False,first) for i in witness)
        if first>0:assert len(witness)>=2
        if short:
            h=ends[first];assert status[faces[h]]==(False,first)
            witness=[witness[0],h]
        if not all(a in H0 for a in faces):continue
        C+=1;H.update(faces)
        if first<len(ks) and not short and checksum(c[ends[first]:]):leading+=1
        else:
            assert len(witness)>=2,(c,first,short,witness)
            S=equations(faces[witness[0]],first);T=equations(faces[witness[1]],first)
            assert S and T and all(x!=y for x in S for y in T),(c,S,T)
            rank2+=1
    assert good<=H
    assert leading+rank2==C
    for c in combinations(range(1,n+1),r+1):
        f=[c[:i]+c[i+1:] for i in range(r+1)]
        if all(a in H for a in f):assert all(a in H0 for a in f)
    return len(H0),len(good),C,leading,rank2,len(A)-len(H)+C

def best_u(b,bound,exponent):
    a=1-1/b;d=bound-1/b
    if d<=0:return 1.,bound
    u=min(1.,(a/(d*exponent))**(1/(exponent-1)))
    return u,1-a*u+d*u**exponent

def dp(R):
    D=[1.]*(R+1);B=[1.]*(R+1);choice=[None]*(R+1)
    for r in range(5,R+1):
        for k in range(3,r-1):
            b=r-k;u,v=best_u(b,D[b],k/2)
            if v<D[r]:D[r]=v
        for k in range(2,r-1):
            b=r-k;u,v=best_u(b,D[b],k)
            if v<B[r]:B[r]=v;choice[r]=(k,1-u)
    return D,B,choice

if __name__=='__main__':
    cases=[(9,5,[3]),(10,6,[3]),(12,8,[3,3]),(13,9,[4,3]),(15,10,[4,3]),(17,12,[4,3,3]),(19,13,[5,3,3])]
    total=0
    for n,r,ks in cases:
        for seed in range(5):
            z=check(n,r,ks,seed);total+=1
            print('finite',n,r,ks,seed,z,flush=True)
    print('PASS',total,'cases',flush=True)
    D,B,ch=dp(2000)
    for r in [5,10,20,30,40,50,100,200,500,1000,2000]:
        print('DP',r,D[r],B[r],r*B[r],ch[r],flush=True)
