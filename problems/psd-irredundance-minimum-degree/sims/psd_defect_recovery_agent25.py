#!/usr/bin/env python3
"""Literal PSD/matroid diagnostics for Agent25's boundary-defect formulas.
No external dependencies. Synthetic attachment tests exercise recovery only,
not the promise that the synthetic graph is PSD-matroidal.
"""
from itertools import combinations
from collections import Counter
import random


def bits(s):
    while s:
        t = s & -s
        yield t
        s ^= t


def graph(n, edges):
    g = [0] * n
    for i,j in edges:
        g[i] |= 1 << j
        g[j] |= 1 << i
    V = (1 << n) - 1
    def H(s):
        a = V ^ s
        for x in bits(s):
            a &= ~g[x.bit_length()-1]
        return a
    def comps(s):
        while s:
            todo = s & -s
            c = todo
            while todo:
                x = todo & -todo
                todo ^= x
                a = g[x.bit_length()-1] & s & ~c
                c |= a
                todo |= a
            yield c
            s ^= c
    return g, V, H, comps


def literal(n, edges):
    g,V,H,comps = graph(n,edges)
    cyc = [0] * (V+1)
    for w in range(1,V+1):
        for c in comps(w):
            for b in bits(V^w):
                s = g[b.bit_length()-1] & c
                if s and not s & (s-1):
                    break
            else:
                continue
            cyc[w] = cyc[w^s]
            break
        else:
            cyc[w] = w
    # Closure exchange at every closed blue set (equivalent to full exchange).
    for w in range(V+1):
        if cyc[w] != w:
            continue
        for x in bits(w):
            for y in bits(w ^ cyc[w^x] ^ x):
                if cyc[w^y] & x:
                    return None
    rk = [0] * (V+1)
    for w in range(1,V+1):
        if not cyc[w]:
            rk[w] = w.bit_count()
        else:
            rk[w] = rk[w ^ (cyc[w]&-cyc[w])]
    return g,V,H,comps,cyc,rk


def powerset(seq):
    s = [0]
    for a in seq:
        s += [x|a for x in s]
    return s


def attachments(g, C, x):
    return sum(1<<j for j,c in enumerate(C) if c & g[x.bit_length()-1])


def recovered_components(D, labels, H, comps):
    ans = set()
    for z in powerset(labels):
        ans.update(comps(D & H(z)))
    return ans


def check_recovery(g,V,H,comps,L,D,counts):
    C = list(comps(L))
    att = {x:attachments(g,C,x) for x in bits(D & ~L)}
    types = set(att.values())
    assert types and 0 not in types and (1<<len(C))-1 not in types
    for x,s in att.items():
        cross = {a for a in types if a&s and a&~s}
        p = next((p for p in bits(V&~L&~D) if
                  g[p.bit_length()-1]&x and not attachments(g,C,p)&s),0)
        # A first-force label could itself belong to D, so allow that too.
        if not p:
            p = next((p for p in bits(V&~L) if
                      g[p.bit_length()-1]&x and not attachments(g,C,p)&s),0)
        assert p
        labels = [x,p]
        for a in cross:
            q = next(z for z,b in att.items() if b==a)
            z = next((z for z in bits(V&~L) if g[z.bit_length()-1]&q
                      and not attachments(g,C,z)&a),0)
            assert z
            labels.append(z)
        # Realize the actual witnesses, independently of the rank derivation.
        # Every component of L must occur verbatim in the computed list.
        assert set(C) <= recovered_components(D,labels,H,comps)
        counts['recovery certificates'] += 1
        counts['crossing types '+str(len(cross))] += 1
    counts['strict flats c='+str(len(C))] += 1


def inspect(n, edges, counts):
    res = literal(n,edges)
    if res is None:
        counts['rejected promises'] += 1
        return
    g,V,H,comps,cyc,rk = res
    d = rk[V]
    counts['positive graphs'] += 1
    for L in range(V+1):
        if cyc[L]!=L:
            continue
        if any(rk[L|b]==rk[L] for b in bits(V^L)):
            continue
        C=list(comps(L))
        R=H(L)
        B=V&~(L|R)
        F=L|R
        delta=d-rk[F]
        assert rk[F]==rk[L]+rk[R]
        counts['cyclic flats']+=1
        for S in powerset(C):
            T=B&H(S)
            assert d-rk[S]-rk[H(S)] == delta-(rk[F|T]-rk[F])
            counts['boundary identities']+=1
        D=H(R)
        if delta==1 and D!=L:
            assert rk[D]==rk[L]+1
            check_recovery(g,V,H,comps,L,D,counts)


BASE=[(0,4),(0,5),(0,8),(0,10),(1,4),(1,5),(1,8),(1,10),(2,3),(2,4),
      (2,7),(2,9),(3,4),(3,5),(3,7),(4,7),(5,6),(5,7),(6,9),(8,10)]


def synthetic(c, types, rng):
    # Each true component is one vertex in this abstract recovery test.
    # x_t and p_t attach to disjoint supports; the latter attaches to the
    # complement. Ensure all disjoint attachments are adjacent, randomize
    # optional edges. This tests only the combinatorial implication.
    m=len(types)
    full=(1<<c)-1
    at=[1<<i for i in range(c)]+types+[full^a for a in types]
    n=c+2*m
    e=[]
    for i in range(c,n):
        for j in range(c):
            if at[i]&(1<<j):e.append((i,j))
    for i in range(c,n):
        for j in range(i+1,n):
            if not (at[i]&at[j]) or rng.randrange(2):e.append((i,j))
    g,V,H,comps=graph(n,e)
    L=(1<<c)-1
    D=(1<<(c+m))-1
    C=list(comps(L))
    for i,s in enumerate(types):
        cross={a for a in types if a&s and a&~s}
        labels=[1<<(c+i),1<<(c+m+i)]
        labels.extend(1<<(c+m+types.index(a)) for a in cross)
        assert set(C)<=recovered_components(D,labels,H,comps)
        yield len(cross)


def main():
    counts=Counter()
    inspect(11,BASE,counts)
    for i in range(11):
        inspect(13,BASE+[(i,11),(i,12),(11,12)],counts)
    for i,j in [(0,2),(3,8),(4,7),(6,9),(0,0),(8,8)]:
        inspect(15,BASE+[(i,11),(i,12),(11,12),(j,13),(j,14),(13,14)],counts)
    print('Literal checks (all positive graphs independently tested):')
    for k,v in sorted(counts.items()):print(k,v)
    rng=random.Random(251225)
    syn=Counter()
    for c in range(2,9):
        for _ in range(100):
            ts=rng.sample(range(1,(1<<c)-1),rng.randint(1,min(9,(1<<c)-2)))
            for t in synthetic(c,ts,rng):syn[t]+=1
    print('Synthetic attachment certificates by crossing count:',dict(sorted(syn.items())))
    print('PASS')

if __name__=='__main__':main()
