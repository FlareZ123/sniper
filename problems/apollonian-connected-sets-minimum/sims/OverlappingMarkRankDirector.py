#!/usr/bin/env python3
"""Exact finite-prime regression of the overlapping-mark rank theorem."""
from itertools import combinations
from functools import lru_cache
from random import Random

P = 101

def rank(rows):
    basis = {}
    for raw in rows:
        v = {i:x % P for i,x in raw.items() if x % P}
        while v:
            a = max(v)
            if a not in basis:
                q = pow(v[a], -1, P)
                basis[a] = {i:x*q % P for i,x in v.items()}
                break
            q = v[a]
            for i,x in basis[a].items():
                y = (v.get(i,0)-q*x) % P
                if y: v[i] = y
                else: v.pop(i,None)
    return len(basis)

@lru_cache(None)
def monomials(d,degree):
    if degree < 0: return ()
    if d == 1: return ((degree,),)
    return tuple((a,)+b for a in range(degree+1)
                 for b in monomials(d-1,degree-a))

@lru_cache(None)
def product(d,roots):
    ans = {(0,)*d:1}
    for r in roots:
        nxt = {}
        for e,c in ans.items():
            for h in range(d):
                f = e[:h]+(e[h]+1,)+e[h+1:]
                nxt[f] = (nxt.get(f,0)+c*pow(-r,d-1-h,P)) % P
        ans = {e:c for e,c in nxt.items() if c}
    return ans

def module_rows(n,j,k,spaces,marks):
    # Rows of sum_{A in marks} g_A M_D; marks=(empty set,) gives M_D.
    d = j+1
    D = n-j
    for A in marks:
        for h,vs in enumerate(spaces):
            if not vs: continue
            roots = tuple(n+1+h*k+a for a in range(k))+tuple(v+1 for v in sorted(A))
            degree = D-len(roots)
            if degree < 0: continue
            poly = product(d,roots)
            for e in monomials(d,degree):
                for v in vs:
                    yield {(u,tuple(a+b for a,b in zip(e,f))):c*x % P
                           for u,x in enumerate(v) if x
                           for f,c in poly.items() if c*x % P}

def ranks_for_masks(spaces):
    return [rank({u:x for u,x in enumerate(v)}
                 for h,vs in enumerate(spaces) if mask>>h&1
                 for v in vs)
            for mask in range(1<<len(spaces))]

def path_mass(n,j,k,ranks):
    return sum(ranks[sum((b-a>k)<<h for h,(a,b) in enumerate(zip(S,S[1:])))]
               for S in combinations(range(n),j))

def bound(n,j,k,ranks,marks):
    out = 0
    for mask in range(1<<len(marks)):
        U = set().union(*(A for h,A in enumerate(marks) if mask>>h&1))
        out += (-1)**mask.bit_count()*path_mass(n-len(U),j,k,ranks)
    return out

def graph_mass(n,j,parents,ranks,marks):
    ans = 0
    for S in combinations(range(n),j):
        T = set(S)
        if not all(T & A for A in marks): continue
        mask = sum((not parents[S[h+1]].intersection(S[:h+1]))<<h
                   for h in range(j-1))
        ans += ranks[mask]
    return ans

def main():
    rng = Random(20261215)
    checked = exceeded_atom_budget = four_or_more = exact_boundary = graph_checks = 0
    for trial in range(180):
        n = rng.randint(5,8)
        j = rng.randint(2,min(n,5))
        k = rng.randint(1,min(3,n-1))
        m = rng.randint(1,j-1)
        active = set(rng.sample(range(j-1),m))
        t = rng.randint(1,j+2-m)
        if trial % 3 == 0: t = j+2-m
        spaces = [tuple(tuple(rng.randint(0,P-1) for _ in range(2))
                        for __ in range(rng.randint(1,2))) if h in active else ()
                  for h in range(j-1)]
        # Force nonzero active subspaces so the count budget is exact.
        spaces = [vs if not vs or any(any(v) for v in vs) else ((1,0),) for vs in spaces]
        marks = [set(rng.sample(range(n),rng.randint(1,min(n,3)))) for _ in range(t)]
        if trial % 4 == 0: marks[0] = set()
        ranks = ranks_for_masks(spaces)
        want = bound(n,j,k,ranks,marks)
        total = rank(module_rows(n,j,k,spaces,[set()]))
        assert total == path_mass(n,j,k,ranks),(n,j,k,spaces,total)
        got = total-rank(module_rows(n,j,k,spaces,marks))
        assert got == want,(n,j,k,spaces,marks,got,want)
        checked += 1
        atoms = {sum((v in A)<<h for h,A in enumerate(marks)) for v in range(n)}-{0}
        exceeded_atom_budget += (m+len(atoms)>j+1)
        four_or_more += (t>=4)
        exact_boundary += (m+t==j+2)
        for _ in range(5):
            parents = [set(rng.sample(range(v),min(k,v))) for v in range(n)]
            lhs = graph_mass(n,j,parents,ranks,marks)
            assert lhs <= want,(n,j,k,parents,marks,lhs,want)
            graph_checks += 1
    assert exceeded_atom_budget and four_or_more and exact_boundary
    # m=3, t=4, j=4: precise failure immediately outside m+t<=j+2.
    spaces = [((1,),)]*3
    ranks = ranks_for_masks(spaces)
    marks = [{0},{1},{3},{4}]
    parents = [set()]+[{v-1} for v in range(1,6)]
    assert [path_mass(n,4,1,ranks) for n in (6,5,4)] == [12,3,0]
    assert bound(6,4,1,ranks,marks)==0
    assert graph_mass(6,4,parents,ranks,marks)==1
    assert rank(module_rows(6,4,1,spaces,[set()]))-rank(module_rows(6,4,1,spaces,marks))==1
    print("PASS exact module comparisons:",checked,
          "beyond old atom budget:",exceeded_atom_budget,
          "four or more marks:",four_or_more,"new count boundary:",exact_boundary,
          "graph comparisons:",graph_checks,"sharp counterexample: 1 > 0")

if __name__ == "__main__":
    main()
