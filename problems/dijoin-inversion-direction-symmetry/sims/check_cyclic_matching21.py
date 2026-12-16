#!/usr/bin/env python3
"""Independent exact finite diagnostics of the signed matching rank formula."""
from itertools import permutations
from collections import Counter
from math import factorial
from random import Random
from check_switch_rank21 import rank


def init_edge(v, socket, N):
    return (v - 1 + socket) % N  # 0 = incoming, 1 = outgoing


def signed_rows(p, diag):
    N=len(p)
    rows=[0]*N
    par=list(range(2*N))
    def root(x):
        while par[x]!=x:
            par[x]=par[par[x]];x=par[x]
        return x
    def join(x,y):
        a,b=root(x),root(y);par[a]=b
    for j,u in enumerate(p):
        v=p[(j+1)%N]
        i=init_edge(u, 1^((diag>>u)&1), N)
        k=init_edge(v, (diag>>v)&1, N)
        rows[i]^=1<<j;rows[k]^=1<<j
        join(i,N+j);join(k,N+j)
    return rows,len({root(i) for i in range(2*N)})


def actual_rows(p,diag,cut=0):
    N=len(p);pos=[0]*N
    for i,v in enumerate(p):pos[v]=i
    D=[sum((((i!=j) and ((i<j)!=(pos[i]<pos[j]))) ^ ((i==j) and ((diag>>i)&1)) ^ (((cut>>i)^(cut>>j))&1))<<j for j in range(N)) for i in range(N)]
    rows=[]
    for i in range(N):
        z=D[i]^D[(i+1)%N]
        rows.append(sum((((z>>p[j])^(z>>p[(j+1)%N]))&1)<<j for j in range(N)))
    return rows,rank(D)


def check(p,diag,cut):
    N=len(p)
    A,d=actual_rows(p,diag,cut)
    B,c=signed_rows(p,diag)
    assert A==B, (p,diag,cut,A,B)
    assert rank(A)==N-c and N-c<=d<=N-c+2


def matchings(a):
    if not a:
        yield [];return
    x,*b=a
    for j,y in enumerate(b):
        for rest in matchings(b[:j]+b[j+1:]):yield [(x,y)]+rest


def matching_cycle_count(M,N):
    adj=[[] for _ in range(2*N)]
    for a,b in list(M)+[(2*i,2*i+1) for i in range(N)]:
        adj[a].append(b);adj[b].append(a)
    seen=set();c=0
    for i in range(2*N):
        if i not in seen:
            c+=1;todo=[i];seen.add(i)
            while todo:
                for j in adj[todo.pop()]:
                    if j not in seen:seen.add(j);todo.append(j)
    return c


def main():
    rng=Random(211211)
    count=0
    for N in range(3,8):
        for p in permutations(range(N)):
            for diag in range(1<<N):
                check(p,diag,rng.getrandbits(N));count+=1
        print('exhaustive through N=',N,'cases=',count,flush=True)
    for _ in range(4000):
        N=rng.randrange(3,101);p=list(range(N));rng.shuffle(p)
        check(p,rng.getrandbits(N),rng.getrandbits(N))
    print('random signed rank cases: 4000 PASS')
    a=[1]
    for N in range(1,8):
        if N>1:
            i=N-1;a=[a[0]]+[a[j]+2*i*a[j-1] for j in range(1,len(a))]+[2*i*a[-1]]
        c=Counter(N-matching_cycle_count(M,N) for M in matchings(list(range(2*N))))
        assert [c[j] for j in range(N)]==a
        assert sum(a)==factorial(2*N)//(2**N*factorial(N))
        print('matching polynomial N=',N,'cases=',sum(a),flush=True)
    print('PASS')

if __name__=='__main__':main()
