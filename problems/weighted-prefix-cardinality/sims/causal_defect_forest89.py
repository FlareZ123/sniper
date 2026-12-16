#!/usr/bin/env python3
"""Exact diagnostics of causal rank-two reflection and selected forest."""
from collections import Counter
from fractions import Fraction as F
from itertools import product
import random

P, Q = F(2, 3), F(1, 3)

def ud(code):
    code = set(code)
    S = {v[len(u):] for u in code for v in code if u != v and v.startswith(u)}
    seen = set()
    while S:
        if '' in S or S & code:
            return False
        key = frozenset(S)
        if key in seen:
            return True
        seen.add(key)
        S = {v[len(u):] for u in S for v in code if v.startswith(u)} | {
            u[len(v):] for u in S for v in code if u.startswith(v)}
    return True

def mass(hist):
    return sum((n * P**s * Q**b for (s, b), n in hist.items()), F(0))

def reflect(hist, end):
    u1 = r1 = r2 = 0
    rows, deleted = [], Counter()
    for s in range(end + 1):
        x, y = hist[s, 1], hist[s, 2]
        u1 += 1 - x
        f = u1-y
        c = max(0, x-1-r1)
        r1 += 1-x+c
        d = max(0, y-r1-r2)
        r2 += r1-y+d
        assert 0 <= c <= x and 0 <= d <= y and r1 >= 0 and r2 >= 0
        assert c+d <= max(0,-f)
        if c: deleted[s, 1] = c
        if d: deleted[s, 2] = d
        rows.append((f,r1,r2))
    return rows, deleted

def prefix_repair(hist, end):
    free = {''}
    leaves, roots = set(), []
    levels = {0: set(free)}
    for k in range(1,end+4):
        children = {v+c for v in free for c in 'ab'}
        roots.extend(sorted(v for v in children if v.count('b') == 3))
        free = {v for v in children if v.count('b') <= 2}
        for b in (1,2):
            n = hist[k-b,b]
            choices = sorted(v for v in free if v.count('b') == b)
            assert n <= len(choices)
            for v in choices[:n]:
                free.remove(v)
                leaves.add(v)
        levels[k] = set(free)
    return leaves, roots, levels

def check(hist):
    K = max((s+b for (s,b),n in hist.items() if n), default=0)
    delta = 1-mass(hist)
    assert delta>0
    rows,D = reflect(hist, K+50)
    kept = hist-D
    e = next(s for s,(f,_,_) in enumerate(rows) if f)
    assert rows[e][0]>0 and rows[e][2]==rows[e][0]
    assert all(r2==0 for _,_,r2 in rows[:e])
    assert all(s>e for s,b in D)
    delta_prime=1-mass(kept)
    used, end = F(0),None
    for s,(_,_,r2) in enumerate(rows):
        used += r2*P**s*Q**3
        assert used <= delta_prime
        if used >= delta_prime-delta/2:
            end=s
            break
    assert end is not None
    j=K+1
    _,r1,r2=rows[j]
    lhs=sum(rows[s][2]*P**s*Q**3 for s in range(j+1))
    tail=Q**3*P**j*(r2*P/Q+r1*P/Q**2+P/Q**3)
    assert lhs+tail==delta_prime
    total=0
    for u,(f,r1,r2) in enumerate(rows[e:]):
        total+=abs(f)
        assert r2<=(u+2)*total
    leaves, roots, levels=prefix_repair(kept,max(K,end))
    assert Counter((w.count('a'),w.count('b')) for w in leaves)==kept
    k0=e+1
    assert all(w.count('b')<=1 for w in levels[k0])
    early=[w for w in roots if len(w)<=end+3]
    assert len(early)==sum(r2 for _,_,r2 in rows[:end+1])
    assert all(w.endswith('b') and w.count('b')==3 for w in early)
    S={w[:k0] for w in early}
    assert S<=levels[k0]
    if not any(w.count('b') for w in S):
        cand=sorted(w for w in levels[k0] if w.count('b'))
        if cand:S.add(cand[0])
    removed={w for w in leaves if any(w.startswith(v) for v in S)}
    target=Counter((w.count('a'),w.count('b')) for w in removed)+D
    forest_mass=sum(P**v.count('a')*Q**v.count('b') for v in S)
    assert mass(target)<=forest_mass-delta/2
    assert all(s+b>k0 for s,b in target)
    inv=Counter(v.count('b') for v in S)
    for k in range(k0+1,K+1):
        avail=Counter(inv)
        for b,n in inv.items():avail[b+1]+=n
        demand=sum(target[k-b,b]*2**(k-b) for b in (1,2) if k>=b)
        for b in sorted(avail):
            w=2**(k-b)
            take=min(avail[b],demand//w)
            avail[b]-=take
            demand-=take*w
        assert demand==0
        inv=+avail
    return bool(D),e,len(S),end-e

def main():
    rng=random.Random(89)
    words=[''.join(w) for k in range(1,9) for w in product('ab',repeat=k)
           if 1<=w.count('b')<=2]
    tested=negative=0
    max_e=max_roots=max_age=0
    for _ in range(1000):
        code=[]
        for w in rng.sample(words,rng.randrange(1,30)):
            if ud(code+[w]):code.append(w)
        h=Counter((w.count('a'),w.count('b')) for w in code)
        neg,e,r,age=check(h)
        tested+=1; negative+=neg; max_e=max(max_e,e); max_roots=max(max_roots,r); max_age=max(max_age,age)
    pairs=[(0,0),(0,1),(0,7),(0,13),(0,14),(3,0),(3,2),(3,4),(3,6),
           (8,0),(8,2),(8,4),(8,6),(11,0),(11,1),(11,2)]
    shor=['a'*i+'b'+'a'*j for i,j in pairs]
    assert ud(shor)
    shor_result=check(Counter((w.count('a'),1) for w in shor))
    assert shor_result[0]
    for e in range(1,21):
        h=Counter({(s,2):s+1 for s in range(e+1)})
        h[e,2]-=1
        h[e+1,1]=e+2
        assert 1-mass(h)==P**e*(Q**2+P**2)
        neg,ee,r,age=check(h)
        assert not neg and ee==e
    print('PASS',tested,'UD samples;',negative,'with deletions;',
          'max e, selected roots, local age',max_e,max_roots,max_age,
          '; Shor',shor_result,'; 20 small-relative-defect prefix families')

if __name__=='__main__':main()
