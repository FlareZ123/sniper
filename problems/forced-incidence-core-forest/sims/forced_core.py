#!/usr/bin/env python3
"""Independent feasible-selection enumeration + constructive residual certificate.

Usage: python forced_core.py [max_left=3] [max_right=5]
All adjacency masks, with no capacity-one vertex or any one capacity-one vertex.
Only standard library. The degree-one deletion condition is checked separately.
"""
from itertools import combinations, product
from collections import Counter, deque
import sys

def bits(x):
    while x:
        v = x & -x
        yield v.bit_length()-1
        x ^= v

def all_selections(adj, cap):
    """Independent exhaustive generator, not the residual path algorithm."""
    opts = [tuple((1<<i)|(1<<j) for i,j in combinations(bits(a),2)) for a in adj]
    use = [0]*len(cap)
    row = []
    def rec(i):
        if i == len(adj):
            yield tuple(row)
            return
        for m in opts[i]:
            a,b = tuple(bits(m))
            if use[a] == cap[a] or use[b] == cap[b]: continue
            use[a]+=1;use[b]+=1;row.append(m)
            yield from rec(i+1)
            row.pop();use[a]-=1;use[b]-=1
    yield from rec(0)

def find_cycles(j, nr):
    """Return left masks of components that are cycles (degree at most two)."""
    reverse = [0]*nr
    for s,a in enumerate(j):
        for h in bits(a): reverse[h] |= 1<<s
    todo=(1<<len(j))-1
    while todo:
        p=todo & -todo; X=p; U=0
        while True:
            u=0
            for s in bits(X): u |= j[s]
            x=X
            for h in bits(u): x |= reverse[h]
            if x == X: U=u; break
            X=x
        todo &= ~X
        if all(j[s].bit_count()==2 for s in bits(X)) and all(reverse[h].bit_count()==2 for h in bits(U)):
            yield X,U

def closure(adj, j, P):
    X=P; U=0
    while True:
        u=U
        for s in bits(X): u |= adj[s]&~j[s]
        x=X
        for s,a in enumerate(j):
            if a&u: x |= 1<<s
        if (x,u)==(X,U): return X,U
        X,U=x,u

def certificate(adj,cap,j,P,Q):
    X,U=closure(adj,j,P)
    assert all(sum((m>>h)&1 for m in j)==cap[h] for h in bits(U))
    assert all((adj[s]&~U)&~j[s]==0 for s in bits(X))
    assert all(not(j[s]&U) for s in range(len(adj)) if not(X>>s&1))
    groups=[0,0,0]
    for s in bits(X): groups[(adj[s]&~U).bit_count()] |= 1<<s
    _,n1,n2=map(int.bit_count,groups)
    eps=sum(cap[h]==1 for h in bits(U))
    assert n1+2*n2==2*X.bit_count()-2*U.bit_count()+eps
    if U&Q==Q: raise AssertionError('all-Q contradicts forcedness')
    D=U;E=groups[2]
    if D.bit_count()+E.bit_count()>=X.bit_count():
        assert D.bit_count()+E.bit_count()==X.bit_count()
        assert not(U&Q)
        q=Q&-Q; ss=[s for s in bits(P) if j[s]&q]
        assert len(ss)==2 and all(E>>s&1 for s in ss)
        D |= q
        E ^= (1<<ss[0])|(1<<ss[1])
    assert D.bit_count()+E.bit_count()<X.bit_count()
    assert E&~X==0
    assert all((adj[s]&~D).bit_count()<=1 for s in bits(X&~E))
    return 'partial' if U&Q else 'empty',X,E,D

def degree_one_condition(adj,nr):
    return all(sum((a&~U).bit_count()<=1 for a in adj)<=U.bit_count() for U in range(1<<nr))

def run(nl,nr):
    counts=Counter();examples={}
    from itertools import combinations_with_replacement
    for adj in combinations_with_replacement(range(1<<nr),nl):
        strong=degree_one_condition(adj,nr)
        for one in range(-1,nr):
            cap=tuple(1 if i==one else 2 for i in range(nr));counts['systems']+=1
            first=None;forced=None;acyclic=False
            for j in all_selections(adj,cap):
                if first is None: first=j;forced=j
                else: forced=tuple(a&b for a,b in zip(forced,j))
                if not acyclic: acyclic=next(find_cycles(j,nr),None) is None
                if not any(forced) and acyclic: break
            if first is None:
                assert not strong, (adj,cap,'feasibility')
                continue
            counts['feasible']+=1
            if strong:
                counts['strong']+=1
                if not acyclic:
                    counts['strong-no-acyclic']+=1
                    examples.setdefault('strong-no-acyclic',(adj,cap,first))
            cycles=list(find_cycles(forced,nr))
            if cycles: counts['cyclic-core-systems']+=1
            for P,Q in cycles:
                counts['forced-cycles']+=1
                tag,X,E,D=certificate(adj,cap,first,P,Q)
                counts['certificate-'+tag]+=1
                examples.setdefault('certificate-'+tag,(adj,cap,first,P,Q,X,E,D))
                assert not strong
    return counts,examples

if __name__=='__main__':
    ml=int(sys.argv[1]) if len(sys.argv)>1 else 3
    mr=int(sys.argv[2]) if len(sys.argv)>2 else 5
    total=Counter()
    for nl in range(1,ml+1):
        for nr in range(2,mr+1):
            c,e=run(nl,nr);total.update(c)
            print(nl,nr,dict(c),e,flush=True)
    print('TOTAL',dict(total),flush=True)
