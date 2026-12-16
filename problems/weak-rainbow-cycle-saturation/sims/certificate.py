#!/usr/bin/env python3
"""Check all supplied witness paths and exact adversarial partial matchings.
Run: python3 certificate.py --max-k 8 --petals 2
The analytic proof is parametric; this is finite corroboration.
"""
from itertools import combinations
from functools import lru_cache
import argparse

def edge(a,b):
    assert a != b
    return tuple(sorted((a,b)))

def robust(initial, paths, target):
    constraints = []
    for path in paths:
        P = {edge(a,b) for a,b in zip(path,path[1:])}
        I = P & initial
        J = (P - initial) | {target}
        C = frozenset((i,j) for i in I for j in J)
        if not C:
            return True
        if C not in constraints:
            constraints.append(C)
    constraints.sort(key=len)
    # Choose one collision in an unhit cycle, remove every hit cycle and
    # every incompatible collision from remaining constraints.
    @lru_cache(None)
    def can_hit(Cs):
        if not Cs:
            return True
        first=min(Cs,key=len)
        for i,j in first:
            rest=tuple(frozenset((a,b) for a,b in C if a!=i and b!=j)
                       for C in Cs if (i,j) not in C)
            if all(rest) and can_hit(rest):
                return True
            if not rest:
                return True
        return False
    return not can_hit(tuple(constraints))

def construction(k,t):
    assert k>=3 and t>=1
    S=list(range(3*k+1));h=S[0]
    U=list(range(len(S),len(S)+k*k+2))
    petals=[];v0=len(S)+len(U)
    for i in range(t):
        petals.append([h]+list(range(v0,v0+2*k-1)));v0+=2*k-1
    initial={edge(a,b) for a,b in combinations(S,2)} | {edge(a,b) for a in S for b in U}
    for C in petals:
        initial |= {edge(a,b) for a,b in zip(C,C[1:]+C[:1])}
    current=set(initial); steps=0; checked_paths=0
    def add(a,b,paths):
        nonlocal steps,checked_paths
        e=edge(a,b)
        assert e not in current
        for P in paths:
            assert len(P)==k+1 and len(set(P))==k+1, (k,e,P)
            assert edge(P[0],P[-1])==e
            assert all(edge(x,y) in current for x,y in zip(P,P[1:]))
        assert robust(initial,paths,e), (k,e,paths)
        current.add(e);steps+=1;checked_paths+=len(paths)
    def paths_through(a,b,L,count,available):
        avail=[v for v in available if v not in (a,b)]
        assert len(avail)>=count*(L-1) and L>=2
        return [[a]+avail[i*(L-1):(i+1)*(L-1)]+[b] for i in range(count)]
    def extend(prefix,end,L,count,available):
        return [prefix+P[1:] for P in paths_through(prefix[-1],end,L,count,available)]
    for a,b in combinations(U,2):
        add(a,b,paths_through(a,b,k,2,S))
    for C in petals:
        x=C[k]
        add(h,x,[C[:k+1],[h]+C[:k-1:-1]])
        for u in U:
            add(x,u,extend([x,h],u,k-1,3,S))
        for half in [C[:k+1],[h]+C[:k-1:-1]]:
            for d in range(2,k):
                v=half[d]
                for u in U:
                    R=list(reversed(half[:d+1]))+S[1:k-d]+[u]
                    A=extend(half[d:],u,d,k-d+1,U)
                    add(v,u,[R]+A)
            v=half[1]
            for u in U:
                R=[v,h]+S[1:k-1]+[u]
                A=extend([v,half[2]],u,k-1,2,U)
                add(v,u,[R]+A)
    P=[v for C in petals for v in C[1:]]
    for a,b in combinations(P,2):
        if edge(a,b) not in current:
            add(a,b,paths_through(a,b,k,1,U))
    for a in S:
        for b in P:
            if edge(a,b) in current:
                continue
            witnesses=[]
            for w in U[:2]:
                witnesses+=extend([a,w],b,k-1,2,U)
            add(a,b,witnesses)
    assert current==set(combinations(range(v0),2))
    assert len(initial)==len(S)*(len(S)-1)//2+len(S)*len(U)+2*k*t
    print(f'k={k} petals={t} n={v0} m={len(initial)} steps={steps} checked_paths={checked_paths}',flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--max-k',type=int,default=6)
    p.add_argument('--petals',type=int,default=2)
    a=p.parse_args()
    for k in range(3,a.max_k+1):
        construction(k,a.petals)
