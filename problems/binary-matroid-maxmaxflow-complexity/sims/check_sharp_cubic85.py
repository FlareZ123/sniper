#!/usr/bin/env python3
"""Literal signed incidence construction, finite diagnostics only.
The manuscript proves the unbounded graph/rank and rounding assertions.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from random import Random

def scaffold(n):
    if n == 4:
        return list(combinations(range(4), 2))
    k = n // 2
    return [(i+j*k, ((i+1)%k)+j*k) for j in range(2) for i in range(k)] + [(i,i+k) for i in range(k)]

def build(n, edges):
    E = [tuple(sorted(e)) for e in edges]
    S = scaffold(n)
    assert len(set(E)) == len(E) == 3*n//2
    assert Counter(v for e in E for v in e) == Counter({v:3 for v in range(n)})
    A = []
    def add(a,b,sgn):
        assert a != b
        A.append((min(a,b),max(a,b),sgn))
    for v in range(n):
        for i in range(9): add(9*v+i,9*v+(i+1)%9,0)
    inport = [0]*n
    inp = []
    for u,v in E:
        a,b = 9*u+inport[u],9*v+inport[v]
        inport[u]+=1; inport[v]+=1
        inp.append((a,b)); add(a,b,1)
    outport = [3]*n
    links = []
    for i,(u,v) in enumerate(S):
        a,b,c,d = [9*n+4*i+j for j in range(4)]
        add(a,b,0); add(b,c,1); add(c,d,0); add(d,a,0)
        for vtx,q in [(u,a),(u,b),(v,c),(v,d)]:
            add(9*vtx+outport[vtx],q,0); outport[vtx]+=1
        links.append((u,v,a,b,c,d))
    N=15*n
    assert all(x==9 for x in outport)
    assert len(A)==3*N//2 and len({(a,b) for a,b,s in A})==len(A)
    assert Counter(x for a,b,s in A for x in (a,b))==Counter({v:3 for v in range(N)})
    assert sum(s for a,b,s in A)==3*n
    return N,A,inp,links

def connected(N,A,removed):
    adj=[[] for _ in range(N)]
    for u,v,s in A:
        adj[u].append(v); adj[v].append(u)
    seen=set(removed)
    start=next(v for v in range(N) if v not in seen)
    q=[start]; seen.add(start)
    while q:
        for v in adj[q.pop()]:
            if v not in seen: seen.add(v); q.append(v)
    return len(seen)==N

def rank(vectors):
    piv={}
    for x in vectors:
        while x:
            j=x.bit_length()-1
            if j in piv: x^=piv[j]
            else: piv[j]=x; break
    return len(piv)

def verify(n,E,rng):
    N,A,inp,links=build(n,E)
    # Delete one incidence row, keep marker row at index N-1.
    cols=[(0 if u==N-1 else 1<<u)^(0 if v==N-1 else 1<<v)^(s<<(N-1)) for u,v,s in A]+[1<<(N-1)]
    assert len(set(cols))==len(cols) and all(0<c.bit_count()<=3 for c in cols)
    assert rank(cols)==N
    for r in range(3):
        for deleted in combinations(range(N),r): assert connected(N,A,deleted)
    # Every singleton deletion in the projected graph preserves an odd signed
    # cycle: the literal disjoint negative 4-cycles suffice, and check rank.
    for i in range(len(cols)): assert rank(cols[:i]+cols[i+1:])==N
    def energy(x): return 1+sum(x[u]^x[v]^s for u,v,s in A)
    def round_cost(x):
        y=[sum(x[9*v:9*v+3])>=2 for v in range(n)]
        return 1+len(links)+sum(y[u]==y[v] for u,v in E)
    for _ in range(200):
        x=[rng.randrange(2) for _ in range(N)]
        assert round_cost(x)<=energy(x)
        # Also compare the graph weight against the literal binary matrix.
        z=x[-1]
        row_mask=sum((x[i]^z)<<i for i in range(N-1))|(1<<(N-1))
        assert energy(x)==sum((c&row_mask).bit_count()%2 for c in cols)
    for y in product(range(2),repeat=n):
        x=[b for b in y for _ in range(9)]
        for u,v,a,b,c,d in links: x.extend([y[u],y[u],y[v],y[v]])
        assert energy(x)==1+len(links)+sum(y[u]==y[v] for u,v in E)
    return sum(len(list(combinations(range(N),r))) for r in range(3)),2**n

if __name__=='__main__':
    rng=Random(851210)
    cases=[]
    for n in (4,6,8,10,12):
        base=scaffold(n)
        for _ in range(3):
            perm=list(range(n)); rng.shuffle(perm)
            cases.append((n,[(perm[u],perm[v]) for u,v in base]))
    # Disconnected hard inputs are explicitly allowed.
    cases.append((8,list(combinations(range(4),2))+list(combinations(range(4,8),2))))
    deletion_tests=cuts=0
    for n,E in cases:
        d,c=verify(n,E,rng); deletion_tests+=d; cuts+=c
    print(f'{len(cases)} literal signed graphs; {deletion_tests} deletion connectivity checks; {cuts} uniform cut extensions; {200*len(cases)} arbitrary assignment and matrix checks: PASS')
