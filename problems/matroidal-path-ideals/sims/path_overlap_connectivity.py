#!/usr/bin/env python3
"""Exhaustive overlapping-path union certificate for k-exchange connectivity."""
from itertools import combinations, permutations
from collections import Counter


def bases(adj,t):
    n=len(adj); states=[{1<<v} for v in range(n)]
    for _ in range(1,t):
        nxt=[set() for _ in range(n)]
        for v in range(n):
            for m in states[v]:
                b=adj[v]&~m
                while b:
                    w=b&-b;b-=w;nxt[w.bit_length()-1].add(m|w)
        states=nxt
    return set().union(*states)


def connected(A,B,adj,t,k):
    if (A&B).bit_count()>=t-k:return True
    S=bases(adj,t);assert A in S and B in S
    seen={A};todo=[A];S.remove(A)
    while todo:
        a=todo.pop()
        for b in list(S):
            if (a&b).bit_count()>=t-k:
                if b==B:return True
                S.remove(b);seen.add(b);todo.append(b)
    return False


def check(t,k):
    A=(1<<t)-1;counts=Counter();fail=0
    for s in range(1,t-k):
        n=2*t-s
        for pos in combinations(range(t),s):
            for v in permutations(range(t),s):
                q=[None]*t
                for i,x in zip(pos,v):q[i]=x
                j=t
                for i in range(t):
                    if q[i] is None:q[i]=j;j+=1
                # Outside vertices may be relabeled in order of occurrence.
                adj=[0]*n
                for p in (list(range(t)),q):
                    for u,w in zip(p,p[1:]):adj[u]|=1<<w;adj[w]|=1<<u
                B=sum(1<<x for x in q)
                counts[s]+=1
                if not connected(A,B,adj,t,k):
                    print('FAIL',t,k,s,q,flush=True);return False
    print('t',t,'k',k,'counts',sorted(counts.items()),'total',sum(counts.values()),'PASS',flush=True)
    return True
if __name__=='__main__':
    import sys
    for t in range(3,int(sys.argv[1])+1 if len(sys.argv)>1 else 7):assert check(t,(t-1)//2)
