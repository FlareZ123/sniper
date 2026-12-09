#!/usr/bin/env python3
"""Exact diagnostics for the mixed-lifetime connected-component surgery.
No external libraries. Tests are supplementary to the unbounded counting proof.
"""
from collections import defaultdict
from itertools import product
import random


def trace(pref, life, skip=frozenset()):
    out = {}
    for k, p in enumerate(pref):
        if k in skip:
            continue
        occupied = {x for r, x in out.items() if k-r <= life[r]}
        x = p
        while x in occupied:
            x += 1
        out[k] = x
    return out


def components(s, *traces):
    cells = {(k//s, x) for tr in traces for k, x in tr.items()}
    groups = []
    while cells:
        todo = [cells.pop()]
        C = set(todo)
        while todo:
            b, x = todo.pop()
            for db in (-1, 0, 1):
                for dx in (-1, 0, 1):
                    y = b+db, x+dx
                    if y in cells:
                        cells.remove(y)
                        C.add(y)
                        todo.append(y)
        groups.append(C)
    labels = [{k for tr in traces for k, x in tr.items() if (k//s, x) in C}
              for C in groups]
    return list(zip(groups, labels))


def validate(pref, s, lives, traces):
    comps = components(s, *traces)
    for tr in traces:
        assert len({(k//s, x) for k,x in tr.items()}) == len(tr)
    for C, J in comps:
        for k in J:
            assert all((k//s, tr[k]) in C for tr in traces)
            assert (k//s, pref[k]) in C or (k//s-1, pref[k]) in C
        assert len(J) <= len(C) <= len(traces)*len(J)
        for tr, life in zip(traces, lives):
            assert trace(pref, life, J) == {k:x for k,x in tr.items() if k not in J}
    return comps


def check_pair(n, s, pref, short, j, rng=None):
    long = list(short)
    assert short[j] == s-1
    long[j] = s
    a, b = trace(pref, short), trace(pref, long)
    comps = validate(pref, s, (short, long), (a,b))
    i = j+s
    diff = {k for k in a if a[k] != b[k]}
    C, J = next((C,J) for C,J in comps if j in J)
    assert diff <= J
    assert all(k >= i for k in diff)
    if diff:
        assert i in diff and a[i] == a[j] < b[i]
    sa, sb = max(a.values(), default=0)<=n, max(b.values(), default=0)<=n
    gain = sb and not sa
    loss = sa and not sb
    if gain:
        k = next(k for k in a if a[k] > n)
        assert j<i<k and any(i<h<k for h in diff)
        assert len(J)>=4 and k in J
        assert any(x == n for _,x in C)
    surgery = 0
    if rng is not None and (sa or sb):
        tr, life = (a,short) if sa else (b,long)
        for _, J in comps:
            out = {k:x for k,x in tr.items() if k not in J}
            new = list(pref)
            chosen = {}
            for k in sorted(J):
                forbid = {x for r,x in out.items() if abs(r-k)<=s}
                forbid |= {x for r,x in chosen.items() if k-r<=s}
                choices = [x for x in range(1,n+1) if x not in forbid]
                assert len(choices)>=n-3*s
                if not choices:
                    break
                chosen[k] = new[k] = rng.choice(choices)
            else:
                assert trace(new,life) == out|chosen
                surgery += 1
        if sa and i<len(pref):
            single = components(s,a)
            good = all(any(k in J and len(J)==1 for _,J in single) for k in (j,i))
            good &= all(x != n for k,x in a.items() if j-s<=k<=i+s)
            if good:
                new = list(pref)
                new[j]=new[i]=n
                anew,bnew=trace(new,short),trace(new,long)
                assert max(anew.values())<=n and bnew[i]>n
                assert all(anew[k]==a[k] for k in a if k not in (j,i))
                surgery += 1
    return int(gain),int(loss),surgery


def count(n, ls):
    # Full exact outcome-weight DP, no enumeration of individual words.
    D={():1}; active=[]
    for i in range(len(ls)):
        new={}; keep=[j for j,r in enumerate(active) if i-r<ls[r]]
        for q,w in D.items():
            prev=0
            for x in range(1,n+1):
                if x in q:
                    continue
                Q=tuple(q[j] for j in keep)+(x,)
                new[Q]=new.get(Q,0)+w*(x-prev)
                prev=x
        D=new; active=[active[j] for j in keep]+[i]
    return sum(D.values())


def main():
    rng=random.Random(180708)
    pairs=gains=losses=surgeries=0
    for n,s,m in [(3,2,6),(4,2,6),(4,3,6)]:
        relevant=m-s
        for bits in product((s-1,s),repeat=relevant):
            short=bits+(s-1,)*s
            for j in range(relevant):
                if short[j]!=s-1: continue
                for pref in product(range(1,n+1),repeat=m):
                    g,l,v=check_pair(n,s,pref,short,j)
                    pairs+=1;gains+=g;losses+=l;surgeries+=v
    print('exhaustive word/schedule-pair checks',pairs,'gains',gains,'losses',losses,flush=True)
    for _ in range(3500):
        s=rng.randint(2,8); n=rng.randint(4*s,12*s); m=rng.randint(s+1,60)
        pref=[rng.randint(1,n) for _ in range(m)]
        life=[rng.choice((s-1,s)) for _ in range(m)]
        j=rng.randrange(m-s);life[j]=s-1
        g,l,v=check_pair(n,s,pref,life,j,rng)
        gains+=g;losses+=l;surgeries+=v
    print('random union checks',3500,'total gains',gains,'total losses',losses,'valid surgeries',surgeries,flush=True)
    comparisons=0
    for s in range(2,6):
        for n in range(s+1,min(s+4,8)):
            for r in range(1,9):
                vals={b:count(n,b+(s-1,)*s) for b in product((s-1,s),repeat=r)}
                for b,v in vals.items():
                    for j in range(r):
                        if b[j]==s-1:
                            comparisons+=1
                            assert vals[b[:j]+(s,)+b[j+1:]] <= v
    print('small dense exact mixed-schedule comparisons',comparisons,'PASS',flush=True)
    # Dyadic constants used in the proof, with exact rationals.
    from fractions import Fraction as F
    x=F(1,2**37); K=2**17; H=2**9
    assert 4*K**4*x*x/(1-K*x)<=F(1,8)
    assert 4*H*H*x/(1-H*x)+4*H*x/(1-H*x)<F(1,2)
    print('scalar bounds PASS')

if __name__=='__main__':main()
