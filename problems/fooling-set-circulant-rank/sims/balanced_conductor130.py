#!/usr/bin/env python3
"""Exact diagnostics for the balanced-conductor analytic proof (not a proof of all orders)."""
from fractions import Fraction
from itertools import product, combinations
from math import prod
from random import Random

rng = Random(130)

def phi_level(p, e):
    return 1 if e == 0 else (p - 1) * p ** (e - 1)

def weight(ps, v):
    return prod(phi_level(p, e) for p, e in zip(ps, v))

def divisors(a):
    return list(product(*(range(e + 1) for e in a)))

def pure(v, I):
    return all(not e or i in I for i, e in enumerate(v))

def supported(a, b, c):
    return all(z <= max(x, y) and (x == y or z == max(x, y))
               for x, y, z in zip(a, b, c))

def full(a, I):
    return tuple(e if i in I else 0 for i, e in enumerate(a))

def partitions(a, degree):
    k = len(a)
    return [frozenset(I) for j in range(1, k) for I in combinations(range(k), j)
            if sum(a[i] for i in I) == degree]

def level(x, p, a):
    if not x:
        return 0
    while x % p == 0:
        x //= p
        a -= 1
    return a

literal = 0
for p in (3, 5, 7):
    for a in range(1, 4):
        n = p**a
        lv = [level(x, p, a) for x in range(n)]
        seen = set()
        for x in range(n):
            for y in range(n):
                seen.add((lv[x], lv[y], lv[(x+y) % n]))
                literal += 1
        expect = {(i,j,k) for i,j,k in product(range(a+1), repeat=3)
                  if supported((i,), (j,), (k,))}
        assert seen == expect

patterns = [(1,)*k for k in range(4,9)] + [
    (1,2,3), (2,2,2,2), (1,2,1,3), (2,3,1,2), (2,2,1,1,2),
    (1,1,2,3), (2,3,4), (1,2,2,2,2), (1,1,1,2,2,2)]
checks = hits = 0
for a in patterns:
    m = sum(a)//2
    D = divisors(a)
    V = frozenset(range(len(a)))
    for I in partitions(a,m)[:3]:
        J = V-I
        for A,B in ((I,J),(J,I)):
            top = full(a,A)
            for c in D:
                s = sum(c)
                if not (0 < s < m and pure(c,B)):
                    continue
                target = tuple(x+y for x,y in zip(top,c))
                active = [v for v in D if sum(v)<=s or pure(v,A) or pure(v,B)]
                for x,y in combinations(active,2):
                    checks += 1
                    if supported(x,y,target):
                        hits += 1
                        assert {x,y} == {top,c}, (a,A,c,x,y)
                for x in active:
                    checks += 1
                    assert not supported(x,x,target)

# One chosen edge per lowered B coordinate. A tree-root orientation must
# charge distinct child vertices, including with repeated prime powers.
ps0 = (1009,1013,1019,1021,1031,1033,1039,1049,1051)
forest_checks = charges = 0
for a in [t for t in patterns if sum(t)%2] + [(1,)*9]:
    m = sum(a)//2
    k = len(a)
    ps = ps0[:k] if k <= len(ps0) else tuple(range(1009,1009+2*k,2))
    # Integer diagnostics only need ordered bases with gaps at least two.
    D = [v for v in divisors(a) if sum(v)==m]
    V = frozenset(range(k))
    cut = next((i for i in range(1,k) if sum(a[:i])==m+1),None)
    if cut is not None:
        B0 = frozenset(range(cut)); A0 = V-B0
        wA0 = weight(ps,full(a,A0)); wB0 = weight(ps,full(a,B0))
        assert max(weight(ps,v) for v in D)==wA0
        assert min(weight(ps,v) for v in divisors(a) if sum(v)==m+1)==wB0
    else:
        wA0 = max(weight(ps,v) for v in D)
    for I in partitions(a,m)[:8]:
        J = V-I
        topA, topB = full(a,I),full(a,J)
        wA,wB = weight(ps,topA),weight(ps,topB)
        labels = sorted(J)
        choices = []
        for j in labels:
            target = list(a); target[j]-=1
            edges=[]
            for x in D:
                y=tuple(c-z for c,z in zip(target,x))
                if any(z<0 for z in y) or not x<y or any(u and v for u,v in zip(x,y)):
                    continue
                assert sum(y)==m and supported(x,y,target)
                edges.append((x,y))
            assert edges
            choices.append(edges)
        count=prod(map(len,choices))
        trials = product(*choices) if count<=1000 else (
            tuple(rng.choice(e) for e in choices) for _ in range(100))
        for edges in trials:
            roots={topA:topA}
            adj={topA:[]}
            def find(x):
                roots.setdefault(x,x)
                while roots[x]!=x:
                    x=roots[x]
                return x
            for j,(x,y) in zip(labels,edges):
                rx,ry=find(x),find(y)
                assert rx!=ry, (a,I,edges)
                roots[rx]=ry
                adj.setdefault(x,[]).append((y,j))
                adj.setdefault(y,[]).append((x,j))
                c=list(topB); c[j]-=1
                assert weight(ps,x)*weight(ps,y)==wA*weight(ps,c)
            seen=set(); lower=Fraction(wA)
            for root in [topA,*adj]:
                if root in seen: continue
                if root!=topA: lower += weight(ps,root)
                todo=[root]; seen.add(root)
                while todo:
                    x=todo.pop()
                    for y,j in adj[x]:
                        if y in seen: continue
                        seen.add(y); todo.append(y)
                        c=list(topB);c[j]-=1
                        lb=Fraction(wA*weight(ps,c),wA0)
                        assert weight(ps,y)>=lb
                        lower+=lb;charges+=1
            assert sum(weight(ps,v) for v in adj)>=lower
            forest_checks+=1
        if cut is not None and J!=B0:
            def last(j): return ps[j] if a[j]>1 else ps[j]-1
            x=Fraction(wB,wB0)
            delta=sum((Fraction(1,last(j)) for j in B0),Fraction())-sum((Fraction(1,last(j)) for j in J),Fraction())
            assert x-1>=2*delta
            assert x-1>=Fraction(2,max(ps))
            Dgap=(wB-wB0)-(wA0-wA)-wB0*delta
            assert Dgap>0
            # These concrete bases satisfy the bracket even when the
            # deliberately coarse theorem threshold is not imposed.
            assert Dgap>=Fraction(wB0,2*max(ps))

arith=0
for m in range(2,13):
    K=2**(m+2)
    for c in (1,2,3,5,10):
        L=4*K*c**(m+1); U=c*L; gap=L-2
        assert L**(m+2)>=4*K*U**(m+1)
        assert L**(m+2)>K*U**(m+1)+gap
        assert L**(m+1)>K*U**m+gap
        assert L**(m+1)>2*U**m+gap
        assert 4*U**m<=L**(m+1)
        assert L**(m+1)>2*U*(K*U**(m-1)+gap)
        for s in range(2,m+1):
            assert L**s>K*U**(s-1)+gap
            arith+=1
        assert L>1+gap

# Full 16-stratum mask census at the actual rank budget, not just
# minimal covers. The zero stratum may be absent from a support cover;
# its necessity for a fooling function is the separate additive lemma.
mask_checks=low_covers=0
pairs=[[sum(1<<k for k in range(16) if (i^j)&~k==0 and k&~(i|j)==0)
        for j in range(16)] for i in range(16)]
cover=[0]*65536
for M in range(1,65536):
    b=M&-M;i=b.bit_length()-1; R=M^b
    val=cover[R]|pairs[i][i];z=R
    while z:
        c=z&-z;j=c.bit_length()-1;val|=pairs[i][j];z^=c
    cover[M]=val
for ps in [(101,103,107,109),(1009,1013,1019,1021),(1009,1103,1201,1301)]:
    L=min(ps)-1;U=max(ps);m=2
    assert L**4>=64*U**3
    T=min(prod(ps[i] for i in I)+prod(ps[i] for i in range(4) if i not in I)-1
          for I in combinations(range(4),2))
    w=[prod(ps[j]-1 for j in range(4) if i>>j&1) for i in range(16)]
    for M in range(65536):
        mask_checks+=1
        if cover[M]!=65535 or sum(w[i] for i in range(16) if M>>i&1)>T+L-2:continue
        low_covers+=1
        active={i for i in range(16) if M>>i&1}
        assert any(active-{0}=={i for i in range(1,16) if i&~A==0 or i&A==0}
                   for A in range(16) if A.bit_count()==2)

print(f'PASS {literal} literal residue pairs; {checks} descending checks ({hits} hits); '
      f'{forest_checks} distinct-label forests, {charges} child charges; {arith} threshold inequalities; '
      f'{mask_checks} full masks ({low_covers} low covers)')
