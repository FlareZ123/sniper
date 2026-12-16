#!/usr/bin/env python3
"""Independent exact enumeration of membership patterns and race witnesses.
No external packages; checks against literal independent-subset maximality.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import permutations, combinations

REPS = ((3,4,6,8,9),(3,4,6,7,8,9),(5,6,9,10),(1,5,6,9,10),
        (1,2,5,6,9,10),(1,4,5,6,9,10),(4,6,7,8,9,11),(3,4,6,7,8,9,11))
RATES = ((6,4,5,4,5),(132,88,77,1340,544,63),(1,1,1,1),None,None,
         (4,4,4,9,9,10),(2,1,4,2,1,4),(2,6,10,7,6,10,7))

def graph_masks(f):
    n=len(f)
    return [sum(1<<j for j in range(n) if i!=j and not (f[i]&f[j])) for i in range(n)]

def literal_mis(f):
    """Independent subsets by increasing-index extension; test domination."""
    n=len(f); adj=graph_masks(f); full=(1<<n)-1; out=[]
    def rec(remaining, chosen, covered):
        if covered==full:
            out.append(chosen); return
        if not remaining: return
        b=remaining&-remaining; i=b.bit_length()-1
        rec(remaining^b, chosen, covered)
        rec((remaining^b)&~adj[i], chosen|b, covered|b|adj[i])
    rec(full,0,0)
    return set(out)

def row_masks(f,m):
    return [sum(1<<i for i,p in enumerate(f) if p>>j&1) for j in range(m)]

def canonical(f,m):
    return min(tuple(sorted(sum(1<<s[j] for j in range(m) if p>>j&1) for p in f)) for s in permutations(range(m)))

def enumerate_all(m):
    pats=list(range(1,(1<<m)-1)); counts=Counter(); orbits=set(); ex=set(); ex_labeled=0
    for mask in range(1<<len(pats)):
        f=tuple(p for i,p in enumerate(pats) if mask>>i&1)
        rows=row_masks(f,m)
        valid=len(set(rows))==m and set(rows)==literal_mis(f)
        separated=all(a&~b for i,a in enumerate(rows) for j,b in enumerate(rows) if i!=j)
        bad_triple=any(a&b and b&c and a&c and not a&b&c for a,b,c in combinations(f,3))
        bad_quad=m==4 and set((7,11,13,14))<=set(f)
        assert valid==(separated and not bad_triple and not bad_quad)
        if not valid: continue
        counts['valid']+=1
        c=canonical(f,m); orbits.add(c)
        if sum(p.bit_count()==1 for p in f)<m-1:
            ex.add(c); ex_labeled+=1
    print(f'm={m} valid_labelled={counts["valid"]} orbits={len(orbits)} exceptional_labelled={ex_labeled} exceptional_orbits={len(ex)}')
    if m==4:
        assert ex=={canonical(f,4) for f in REPS} and ex_labeled==93 and len(orbits)==56
    else: assert not ex

def order_law(f,r):
    """Independent of Lean's first-selected recursion: enumerate full orders."""
    adj=graph_masks(f); out=defaultdict(Fraction); n=len(f)
    for order in permutations(range(n)):
        w=Fraction(1); remaining=sum(r); selected=0; blocked=0
        for i in order:
            w*=Fraction(r[i],remaining); remaining-=r[i]
            if not (blocked>>i&1):
                selected|=1<<i; blocked|=adj[i]
        out[selected]+=w
    return dict(out)

for m in (2,3,4): enumerate_all(m)
for i,(f,r) in enumerate(zip(REPS,RATES),1):
    if r is not None:
        law=order_law(f,r)
        assert law=={v:Fraction(1,4) for v in row_masks(f,4)}
        print(f'witness {i}: rates {r}, probabilities exactly 1/4')
    else:
        a=f.index(5); b=f.index(6); rows=row_masks(f,4)
        assert sum(v>>a&1 for v in rows)==sum(v>>b&1 for v in rows)==2
        assert sum((v>>a&1) and (v>>b&1) for v in rows)==1
        adj=graph_masks(f); color={0:0}; stack=[0]
        while stack:
            u=stack.pop()
            for v in range(len(f)):
                if adj[u]>>v&1:
                    if v in color: assert color[u]!=color[v]
                    else: color[v]=1-color[u]; stack.append(v)
        assert len(color)==len(f) and color[a]!=color[b]
        # One vertex from each fast matching edge gives one distinct label.
        for p,q in ((5,6),(5,9),(10,6),(10,9)):
            assert (p&q).bit_count()==1
        for t in (10,100,1000):
            law=order_law(f,[1 if p in (1,2) else t for p in f])
            tv=sum(abs(law[v]-Fraction(1,4)) for v in rows)/2
            assert tv<=Fraction(4*(len(f)-4),t+1)
        print(f'exception {i}: connected bipartite, zero uniform covariance, rate-limit bound checked')
print('PASS')
