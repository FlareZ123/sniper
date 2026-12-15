#!/usr/bin/env python3
"""Explicit all-k lower construction; finite literal checks are diagnostics."""
from itertools import permutations, combinations
from math import factorial

def poly(t):
    p=[1]
    for _ in range(t):
        q=[0]*(len(p)+2)
        for i,c in enumerate(p):
            q[i]+=c; q[i+1]-=3*c; q[i+2]+=c
        p=q
    return p

def count_gain(k):
    n=k-1; M=n-3
    return (M+1)*sum(sum(c*factorial(M-q) for q,c in enumerate(poly(t)))
                     for t in range(n//3))

def construct(k):
    assert k>=5
    n=k-1; A0=tuple(range(n)); z=n; next_pet=k
    unused=set(permutations(A0)); E=[]; gadgets=0
    forbidden=set()
    def add_component(seqs,common):
        nonlocal next_pet
        x=next_pet; next_pet+=1
        assert len(common)>=2
        for i,seq in enumerate(seqs):
            p=seq.index(common[i]) if i<len(common) else len(seq)
            E.append(seq[:p]+(x,)+seq[p:])
    def line(pi,i):
        rem=tuple(x for x in pi if x!=i)
        return {rem[:p]+(i,)+rem[p:] for p in range(n)}
    for t in range(n//3):
        B=tuple(range(3*t,3*t+3)); a,b,c=B
        C=tuple(x for x in A0 if x not in B)
        accepted=0
        for order in permutations(C):
            if any(p in forbidden for p in zip(order,order[1:])): continue
            for s in range(len(C)+1):
                pi=order[:s]+B+order[s:]
                R=set().union(*(line(pi,i) for i in B))
                assert len(R)==3*n-4 and R<=unused
                unused-=R; gadgets+=1; accepted+=1
                for u in range(len(C)+1):
                    if u==s: continue
                    common=order[:u]+(z,)+order[u:]
                    seqs=[]
                    for i in B:
                        rem=tuple(x for x in B if x!=i)
                        seq=[]
                        for j in range(len(C)+1):
                            if j==s: seq.extend(rem)
                            if j==u: seq.append(z)
                            if j<len(C): seq.append(order[j])
                        seqs.append(tuple(seq))
                    add_component(seqs,common)
                common=order[:s]+(z,)+order[s:]
                for local in [((b,z,c),(z,a,c),(z,a,b)),
                              ((b,c,z),(a,c,z),(a,z,b))]:
                    add_component([order[:s]+L+order[s:] for L in local],common)
        M=len(C)
        assert accepted==(M+1)*sum(c*factorial(M-q) for q,c in enumerate(poly(t)))
        forbidden.update(combinations(B,2))
    for pi in sorted(unused):
        E.append(pi+(next_pet,));next_pet+=1
    assert gadgets==count_gain(k)
    assert len(E)==factorial(k-1)+gadgets
    return E

def pair_check(E,k):
    assert len(set(map(frozenset,E)))==len(E)
    P=[];R=[];pet=[]
    for e in E:
        assert len(e)==len(set(e))==k
        anc=[v for v in e if v<k]
        x=next(v for v in e if v>=k);pet.append(x)
        P.append(sum(1<<(a*k+b) for a,b in combinations(anc,2)))
        R.append(sum(1<<(b*k+a) for a,b in combinations(anc,2)))
    checks=0
    for i,e in enumerate(E):
        for j in range(i):
            if not (P[i]&R[j]):
                assert pet[i]==pet[j]
                common=set(e)&set(E[j])
                assert tuple(v for v in e if v in common)!=tuple(v for v in E[j] if v in common)
            checks+=1
    return checks

if __name__=='__main__':
    for k in range(5,9):
        E=construct(k)
        print('k',k,'edges',len(E),'gain',count_gain(k),'pairs',pair_check(E,k),flush=True)
    for k in range(5,21):
        print(k,count_gain(k),float(count_gain(k)/factorial(k-2)))
