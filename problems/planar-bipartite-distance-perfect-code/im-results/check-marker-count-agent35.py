#!/usr/bin/env python3
"""Independent diagnostic of nonport markers and single-query RED1 counts.
Only exact abstract graph metrics are tested; the grid embedding proof is analytic.
"""
from collections import deque
from itertools import product
import random


def red1(formula):
    out = []
    for c in formula:
        out.append(c)
        out.extend((-a, -b) for i, a in enumerate(c) for b in c[i+1:])
    return out


def lit(a, x):
    return a[abs(x)-1] == (x > 0)


def exact_one(a, f):
    return all(sum(lit(a, x) for x in c) == 1 for c in f)


def clause_factor(a, c, ks):
    w = [k for x, k in zip(c, ks) if lit(a, x)]
    p = q = 1
    for k in w:
        p *= k+1
        q *= k
    return p-q


def build(d, nvar, formula, ks):
    L = 2*d+1
    f = list(formula) + [(x, -x) for x in range(1, nvar+1)]
    ks = list(ks) + [(1, 1)]*nvar
    adj, cycles, ports, wires = [], [], {}, []
    def vertex():
        adj.append([])
        return len(adj)-1
    def edge(u, v):
        adj[u].append(v); adj[v].append(u)
    for x in range(1, nvar+1):
        occ = [(j, i, int(l < 0)) for j, c in enumerate(f)
               for i, l in enumerate(c) if abs(l)==x]
        pos = 0
        places = []
        for j, i, residue in occ:
            pos += L
            while pos%2 or pos%L != residue:
                pos += 1
            places.append((j, i, pos))
        N = ((pos+L+2*L-1)//(2*L))*(2*L)
        vs = [vertex() for _ in range(N)]
        for i in range(N): edge(vs[i], vs[(i+1)%N])
        cycles.append(vs)
        for j, i, p in places: ports[j, i] = vs[p]
    for j, c in enumerate(f):
        clause = vertex()
        for i, k in enumerate(ks[j]):
            v = ports[j, i]
            path = [v] + [vertex() for _ in range(d+k*L-1)] + [clause]
            for u, w in zip(path, path[1:]): edge(u, w)
            wires.append((k, path))
    return adj, cycles, wires


def balls(adj, r):
    out=[]
    for v in range(len(adj)):
        seen={v}; q=deque([(v,0)])
        while q:
            u,j=q.popleft()
            if j==r: continue
            for w in adj[u]:
                if w not in seen: seen.add(w); q.append((w,j+1))
        out.append(sum(1<<w for w in seen))
    return out


def bits(x):
    while x:
        b=x&-x; x-=b; yield b.bit_length()-1


def markers(d, cycles, wires):
    L=2*d+1
    W=[path[j*L-1] for k,path in wires for j in range(1,k+1)]
    C=[[v for cyc in cycles for i,v in enumerate(cyc) if i%L==a]
       for a in range(2,L)]
    return W,C


def literal_count(adj, d, p, W, node_cap=1_000_000):
    """Exactly one center per separated witness, no phase assumptions."""
    n=len(adj); bd=balls(adj,d); bp=balls(adj,p)
    groups=[bd[w] for w in W]; owner={v:i for i,g in enumerate(groups) for v in bits(g)}
    assert sum(g.bit_count() for g in groups)==len(owner)
    avail=sum(groups); full=(1<<n)-1
    nodes=0
    def solve(avail, uncovered, remaining):
        nonlocal nodes
        nodes+=1
        if nodes>node_cap: raise RuntimeError('node cap')
        if not remaining: return int(not uncovered)
        # Necessary cover constraints from literal radius-d balls.
        while True:
            old=avail
            for u in bits(uncovered):
                opts=avail&bd[u]
                if not opts: return 0
                v=next(bits(opts)); g=groups[owner[v]]
                if opts&~g==0: avail &= ~g|opts
            if old==avail: break
        cand=min((avail&groups[i] for i in bits(remaining)), key=int.bit_count)
        if not cand: return 0
        i=owner[next(bits(cand))]
        return sum(solve(avail&~groups[i]&~bp[v], uncovered&~bd[v], remaining&~(1<<i))
                   for v in bits(cand))
    return solve(avail,full,(1<<len(W))-1),nodes


def check_metrics(d,nvar,f,ks,do_count=False,p=0):
    adj,cycles,wires=build(d,nvar,f,ks)
    W,C=markers(d,cycles,wires); b2=balls(adj,2*d); bd=balls(adj,d)
    assert len({len(W)+len(c) for c in C})==1
    for c in C:
        mask=sum(1<<v for v in W+c)
        assert all((b2[v]&mask).bit_count()==1 for v in W+c)
    cyclemask=sum(1<<v for cyc in cycles for v in cyc)
    wm=sum(1<<v for v in W); cm=[sum(1<<v for v in c) for c in C]
    for v,b in enumerate(bd):
        if b&wm: assert all(not b&m for m in cm)
        if all(b&m for m in cm): assert cyclemask>>v&1
    if do_count: return literal_count(adj,d,p,W+C[0])


def main():
    rng=random.Random(3501); metric_tests=0; factor_tests=0
    for nvar in (1,2,3):
        for _ in range(40):
            f=[tuple(rng.choice((-1,1))*rng.randint(1,nvar) for _ in range(rng.choice((2,3))))
               for _ in range(rng.randint(1,3))]
            g=red1(f); m3=sum(len(c)==3 for c in f)
            k=rng.randint(1,6); ks=[(k,)*len(c) for c in g]
            for a in product((False,True),repeat=nvar):
                count=1
                for c,z in zip(g,ks): count*=clause_factor(a,c,z)
                assert count==int(exact_one(a,f))*(2*k+1)**m3
                factor_tests+=1
            # More general per-clause pair sums; use nonuniform arms with a
            # common sum in each group of three binary pair clauses.
            ks2=[]; weight=1
            for c in f:
                ks2.append(tuple(rng.randint(1,5) for _ in c))
                S=rng.randint(2,8)
                for i in range(len(c)*(len(c)-1)//2):
                    x=rng.randint(1,S-1); ks2.append((x,S-x))
                if len(c)==3: weight*=S+1
            for a in product((False,True),repeat=nvar):
                count=1
                for c,z in zip(g,ks2): count*=clause_factor(a,c,z)
                assert count==int(exact_one(a,f))*weight
                factor_tests+=1
            d=rng.randint(1,4)
            check_metrics(d,nvar,g,ks2); metric_tests+=1
    exact_tests=nodes=0
    for f in [[(1,1,-1)],[(1,-1,-1)],[(1,1,1)],[(1,-1)],[(1,1,-1),(-1,-1,1)]]:
        g=red1(f); m3=sum(len(c)==3 for c in f)
        for d,k in [(1,1),(1,2),(2,1)]:
            ks=[(k,)*len(c) for c in g]
            for p in (0,2*d-1):
                a,n=check_metrics(d,1,g,ks,True,p)
                want=sum(exact_one((x,),f) for x in (False,True))*(2*k+1)**m3
                assert a==want,(f,d,k,p,a,want)
                exact_tests+=1;nodes+=n
    print(f'PASS: {factor_tests} factor identities; {metric_tests} all-residue metric checks; '
          f'{exact_tests} literal exact counts, {nodes} search nodes')

if __name__=='__main__': main()
