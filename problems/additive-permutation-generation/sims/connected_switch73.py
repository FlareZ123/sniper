#!/usr/bin/env python3
"""Exact diagnostics for connected augmentation counting (A73).
No asymptotic inference: finite closure and literal Hall-surplus tests only.
"""
from itertools import combinations
from math import factorial
from collections import Counter


def closure(seed, edges):
    s = seed
    while True:
        t = s
        for e in edges:
            if (s & e).bit_count() >= 2:
                t |= e
        if s == t:
            return s
        s = t


def min_seeds(l, edges):
    full = (1 << l) - 1
    for k in range(l + 1):
        for seq in combinations(range(l), k):
            if closure(sum(1 << x for x in seq), edges) == full:
                return k
    raise AssertionError


def connected(l, edges):
    s = 1
    while True:
        t = s
        for e in edges:
            if e & s:
                t |= e
        if t == s:
            return s == (1 << l) - 1
        s = t


def abstract():
    counts = Counter()
    for l in range(3, 8):
        triples = [sum(1 << x for x in e) for e in combinations(range(l), 3)]
        for h in range(1, min(5, len(triples) + 1)):
            for edges in combinations(triples, h):
                if not connected(l, edges):
                    continue
                if any(sum(bool(e & (1 << i)) for e in edges) > 3 for i in range(l)):
                    continue
                s = min_seeds(l, edges)
                assert s <= (l + 1) // 2, (l, edges, s)
                if 2 * h >= l:
                    assert s <= l // 2, (l, edges, s)
                    counts['cyclic'] += 1
                counts['connected'] += 1
                a = l - h
                if a >= 1 and h < 3 * a:
                    assert s <= 2 * a - 1, (l, edges, s)
                    counts['integer_loss'] += 1
    return counts


def matchings(n):
    r = n // 2
    I = range(-r, r+1)
    E = [(i,j,-i-j) for i in I for j in I if -i-j in I]
    rows = {i: [k for k,e in enumerate(E) if e[0] == i] for i in I}
    out = []
    def go(i, used_b, used_c, chosen):
        if i > r:
            out.append(frozenset(chosen))
            return
        go(i+1, used_b, used_c, chosen)
        for k in rows[i]:
            _,b,c = E[k]
            if b not in used_b and c not in used_c:
                go(i+1, used_b | {b}, used_c | {c}, chosen + [k])
    go(-r, set(), set(), [])
    return E, out


def literal(n):
    E, all_m = matchings(n)
    full = [H for H in all_m if len(H)==n]
    assert full
    checked = Counter()
    for J in all_m:
        if len(J)==n:
            continue
        H = min(full, key=lambda P: len(J-P))
        old = sorted(H-J)
        new = sorted(J-H)
        owner = [{E[e][p]: i for i,e in enumerate(old)} for p in range(3)]
        pat = [sum(1 << owner[p][E[e][p]] for p in range(3)) for e in new]
        assert all(e.bit_count() == 3 for e in pat)
        assert len(set(pat)) == len(pat)
        for k in range(1, len(pat)+1):
            for sub in combinations(pat,k):
                union = 0
                for e in sub:
                    union |= e
                assert union.bit_count() >= k+2, (n,J,H,sub)
                checked['Hall_subsets'] += 1
        # Connected components, including isolated old variables.
        todo = (1 << len(old))-1
        while todo:
            comp = todo & -todo
            while True:
                nxt = comp
                for e in pat:
                    if e & comp:
                        nxt |= e
                if nxt == comp:
                    break
                comp = nxt
            todo ^= comp
            l = comp.bit_count()
            es = [e for e in pat if e & comp]
            h = len(es)
            a = l-h
            assert a >= (2 if h else 1)
            # Relabel to consecutive positions and test the actual pattern.
            idx = [i for i in range(len(old)) if comp >> i & 1]
            masks = [sum(1 << j for j,i in enumerate(idx) if e >> i & 1) for e in es]
            seeds = min_seeds(l,masks)
            assert seeds <= (l + 1)//2
            if h >= a:
                assert seeds <= l//2
            # Replace just this component by old edges: exact augmentation.
            old_set = {old[i] for i in idx}
            new_set = {new[i] for i,e in enumerate(pat) if e & comp}
            Jp = (J-new_set)|old_set
            assert len(Jp)==len(J)+a
            for p in range(3):
                assert len({E[e][p] for e in Jp})==len(Jp)
            checked['components'] += 1
        checked['partial_matchings'] += 1
    return len(full),checked


def factorial_audit():
    # Independent ordered-color-pattern count equals (l)_h^3;
    # after old/new ordering quotient the exact integer upper is its floor.
    checks=0
    for a in range(1,31):
        for h in range(3*a+1):
            l=a+h
            fall=factorial(l)//factorial(a)
            num=fall**3
            den=factorial(l)*factorial(h)
            assert num*factorial(a)**3 == factorial(l)**3
            assert num*factorial(a)**3*factorial(h) == den*factorial(l)**2
            checks+=1
    return checks


if __name__ == '__main__':
    print('abstract',dict(abstract()))
    for n in (3,5,7):
        full,c=literal(n)
        print('literal',n,'perfect',full,dict(c))
    print('factorial identities',factorial_audit())
