#!/usr/bin/env python3
"""Finite diagnostics for the initial cumulative bound for arbitrary wide mixed-radix heads."""
from collections import Counter
from random import Random
from rectangular_rank_two52 import ud
from tight_chain52 import compatible
from one_axis_rank_two52 import construct

def tilings(m,d):
    def rec(A,B,s):
        while s<m:
            count=sum(s-a in B for a in A)
            if count>1:return
            if count==0:break
            s+=1
        if s==m:
            if len({a+b for a in A for b in B})==len(A)*len(B):yield A,B
            return
        for AA,BB in ((A|{s},B),(A,B|{s})):
            if len({a+b for a in AA for b in BB})==len(AA)*len(BB):
                yield from rec(AA,BB,s+1)
    if m==d:yield set(range(d)),{0};return
    yield from rec(set(range(d)),{0,d},d+1)

def check(H,m,L):
    V=[(i,s-i) for s in range(m+1,m+L+1) for i in range(s+1) if ud(H+[(i,s-i)])]
    if len(V)<=L+1:return len(V),None
    adj=[{j for j in range(len(V)) if j!=i and ud(H+[v,V[j]])} for i,v in enumerate(V)]
    best=0;arg=[]
    def dfs(chosen,P):
        nonlocal best,arg
        if len(chosen)>best:best=len(chosen);arg=chosen[:]
        if best>L+1:return
        if len(chosen)+len(P)<=best:return
        while P and len(chosen)+len(P)>best:
            i=P.pop();w=chosen+[V[i]]
            if ud(H+w):dfs(w,P&adj[i])
            if best>L+1:return
    dfs([],set(range(len(V))))
    return best,arg

def exact_small():
    cases=0
    for d in range(2,6):
        for m in range(2*d,8*d+1):
            for A,B in tilings(m,d):
                if max(A)<d:continue
                H=[(a,b) for a in A for b in B if a+b<m]
                assert len(H)==m and ud(H)
                for L in range(1,d):
                    n,w=check(H,m,L)
                    assert n<=L+1,(d,m,L,A,B,w)
                    cases+=1
    return cases

def random_wide():
    rng=Random(5203216);cases=0;feasible=0;maxcols=0;double=0;early=0
    for d in (16,21,42):
        for e,g in ((2,2),(2,3),(3,2)):
            aa=[x+e*d*y for x in range(d) for y in range(g)]
            bb=[d*x+e*g*d*y for x in range(e) for y in range(2)]
            for _ in range(8):
                m=rng.randrange(e*d+1,2*e*g*d)
                A={a for a in aa if a<m};B={b for b in bb if b<m}
                H=[(a,b) for a in A for b in B if a+b<m]
                assert len(H)==m
                outside={abs(a-b) for a in A for b in A}
                inside={abs(a-b) for a in B for b in B}-{0}
                assert not outside&inside
                K=m+d+20
                S=inside|{k for k in range(1,K+1) if k not in outside and rng.random()<0.5}
                assert all(compatible(v,w,S) for i,v in enumerate(H) for w in H[:i])
                V=[(i,s-i) for s in range(m+1,m+d) for i in range(s+1)]
                rng.shuffle(V)
                near=sorted(V[:400],key=lambda v:sum(v))
                for v in near:
                    if v not in H and all(compatible(v,w,S) for w in H):H.append(v)
                for _ in range(250):
                    s=rng.randrange(m+d,K+1);i=rng.randrange(s+1);v=(i,s-i)
                    if v not in H and all(compatible(v,w,S) for w in H):H.append(v)
                c=Counter(i+j for i,j in H)
                assert all(c[k]==1 for k in range(m)) and c[m]==0
                assert all(sum(c[s] for s in range(m,m+L+1))<=L+1 for L in range(d))
                if c[m+1]<=1:
                    construct(set(H));feasible+=1
                else:
                    double+=1
                    tau=next((k for k in range(2,d) if c[m+k]==0),d)
                    l=d-tau
                    if l>=21 and tau<=l:
                        construct(set(H));early+=1
                maxcols=max(maxcols,len(B));cases+=1
    return cases,feasible,double,early,maxcols

if __name__=='__main__':
    assert exact_small()==1160
    assert random_wide()==(72,72,0,0,6)
    print('PASS: 1160 exact deep-head cases, 72 wide cut-certified literal rank-two constructions')
