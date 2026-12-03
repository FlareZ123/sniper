#!/usr/bin/env python3
"""Exact coefficient check of tree loop and resolvent Levy densities."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
from math import factorial, prod
from random import Random


def check(n,edges,K):
    adj=[[] for _ in range(n)]
    for i,j,c in edges:
        adj[i].append((j,c));adj[j].append((i,c))
    direct_loop=defaultdict(Q);direct_path=defaultdict(int)
    def walk(start,at,counts,weight,length):
        direct_path[(start,at,tuple(counts))]+=weight
        if length>1:
            for nxt,c in adj[at]:
                if nxt==start:
                    direct_loop[tuple(counts)]+=Q(weight*c,length)
        if length<K:
            for nxt,c in adj[at]:
                counts[nxt]+=1
                walk(start,nxt,counts,weight*c,length+1)
                counts[nxt]-=1
    for i in range(n):
        counts=[int(i==j) for j in range(n)]
        walk(i,i,counts,1,1)
    pred_loop=defaultdict(Q);pred_path=defaultdict(Q)
    for mask in range(1,1<<n):
        S=[i for i in range(n) if mask>>i&1]
        E=[(i,j,c) for i,j,c in edges if i in S and j in S]
        if len(E)!=len(S)-1: continue
        if len(S)>1:
            for ms in product(range(1,K//2+1),repeat=len(E)):
                if 2*sum(ms)>K: continue
                counts=[0]*n
                for (i,j,c),m in zip(E,ms): counts[i]+=m;counts[j]+=m
                coef=prod(factorial(counts[i]-1) for i in S)
                coef*=prod(Q(m*c**(2*m),factorial(m)**2) for (_,_,c),m in zip(E,ms))
                pred_loop[tuple(counts)]+=coef
        for i in S:
            for j in S:
                def route(u,prev):
                    if u==j: return [u]
                    for v,c in adj[u]:
                        if v==prev or v not in S: continue
                        r=route(v,u)
                        if r: return [u]+r
                    return None
                P=route(i,-1);pe={frozenset((a,b)) for a,b in zip(P,P[1:])}
                ranges=[range(0 if frozenset((a,b)) in pe else 1,K//2+1) for a,b,c in E]
                for ms in product(*ranges):
                    if 2*sum(ms)+len(P)>K:continue
                    counts=[int(v in P) for v in range(n)]
                    for (a,b,c),m in zip(E,ms):counts[a]+=m;counts[b]+=m
                    coef=prod(factorial(counts[v]-1) for v in S)
                    for (a,b,c),m in zip(E,ms):
                        coef*=Q(c**(2*m+1) if frozenset((a,b)) in pe else m*c**(2*m),factorial(m)**2)
                    pred_path[(i,j,tuple(counts))]+=coef
    assert dict(direct_loop)==dict(pred_loop),(n,edges,'loops')
    assert dict(direct_path)==dict(pred_path),(n,edges,'paths')
    return len(pred_loop),len(pred_path)


def main():
    rng=Random(20261203);loops=paths=0
    for n in range(2,7):
        for trial in range(5):
            E=[(i,rng.randrange(i),rng.randint(1,4)) for i in range(1,n)]
            a,b=check(n,E,12);loops+=a;paths+=b
    print(f'PASS 25 trees: {loops} exact closed-walk coefficients and {paths} exact open-path coefficients, degree <= 12.')

if __name__=='__main__':main()
