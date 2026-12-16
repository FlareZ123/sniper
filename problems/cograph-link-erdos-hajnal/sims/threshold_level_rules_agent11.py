#!/usr/bin/env python3
"""Exhaustive finite check of threshold links in binary level-rule 4-graphs.
No third-party dependencies. This is supplementary to the unbounded proof.
"""
import itertools as I
from functools import cache
from collections import Counter

@cache
def seqs(m,n):
    if n==1: return ((),)
    if m==0: return ()
    return tuple(a+(h,)+b for h in range(1,m+1)
                 for l in range(1,n) for a in seqs(h-1,l)
                 for b in seqs(h-1,n-l))

def constraints(m):
    V=seqs(m,4)
    idx={t:i+1 for i,t in enumerate(V)}
    P=list(I.combinations(range(6),2))
    pc={p:i for i,p in enumerate(P)}
    opts=[]
    for a,b,c,d in I.combinations(range(6),4):
        opts.append([(pc[a,b],pc[c,d]),(pc[a,c],pc[b,d]),
                     (pc[a,d],pc[b,c])])
    clauses=set()
    for s in seqs(m,6):
        vals=[]
        for p in P:
            q=[v for v in range(6) if v not in p]
            vals.append(idx[tuple(max(s[a:b]) for a,b in zip(q,q[1:]))])
        for opt in opts:
            for ij,kl in I.permutations(opt,2):
                x,y=[vals[z] for z in ij]
                u,v=[vals[z] for z in kl]
                C=frozenset((-x,-y,u,v))
                if not any(-a in C for a in C):
                    clauses.add(tuple(sorted(C)))
    return V,tuple(sorted(clauses))

def assignments(n,cs):
    def rec(A,C):
        while True:
            if any(not c for c in C): return
            units={c[0] for c in C if len(c)==1}
            if not units: break
            if any(-u in units or -u in A for u in units): return
            A=A|units
            C=[tuple(x for x in c if -x not in units)
               for c in C if not any(x in units for x in c)]
        if not C:
            missing=[v for v in range(1,n+1) if v not in A and -v not in A]
            for bits in I.product((-1,1),repeat=len(missing)):
                yield A|{v*b for v,b in zip(missing,bits)}
            return
        freq=Counter(abs(x) for c in C for x in c)
        v=max(freq,key=lambda x:(freq[x],-x))
        for u in (v,-v):
            yield from rec(A|{u},[tuple(x for x in c if x!=-u)
                                for c in C if u not in c])
    yield from rec(set(),list(cs))

def typ(t):
    if len(set(t))<3:
        assert t[0]==t[2]<t[1]
        return 6
    return list(I.permutations(range(3))).index(
        tuple(sorted(t).index(x) for x in t))

def run():
    expected={2:2,3:16,4:132,5:1136}
    for m in range(2,6):
        V,C=constraints(m)
        rules=list(assignments(len(V),C))
        assert len(rules)==expected[m]
        assert len({frozenset(A) for A in rules})==len(rules)
        dim=(m+1)//2
        for A in rules:
            assert all(any(l in A for l in cl) for cl in C)
            assert any(len({i+1 in A for i,t in enumerate(V)
                           if set(t)<=set(L)})<=1
                       for L in I.combinations(range(1,m+1),dim))
        if m==3:
            masks=[]
            for mask in range(128):
                A={i+1 if mask>>typ(t)&1 else -i-1
                   for i,t in enumerate(V)}
                if all(any(l in A for l in cl) for cl in C):
                    masks.append(mask)
            assert masks==[0,127]
        print("depth",m,"six-patterns",len(seqs(m,6)),
              "variables",len(V),"clauses",len(C),
              "valid",len(rules),"subcube PASS")
    print("rank-order masks PASS [0,127]")

if __name__=="__main__":
    run()
