#!/usr/bin/env python3
"""Exact real-arrangement certificate: two disjoint binary palettes, eight ternary.
All arithmetic is integer. No numerical label bound. See companion proof.
"""
from collections import Counter, defaultdict
from functools import lru_cache, reduce
from itertools import combinations
from math import gcd

MIN = 13

def unit(n, i):
    return tuple(int(i == j) for j in range(n))

def add(x, y):
    return tuple(a + b for a, b in zip(x, y))

def sub(x, y):
    return tuple(a - b for a, b in zip(x, y))

def mul(x, k):
    return tuple(k * a for a in x)

def embed(x, inds, n):
    z = [0] * n
    for i, a in zip(inds, x):
        z[i] = a
    return tuple(z)

def primitive(x, unoriented=False):
    g = reduce(gcd, x, 0)
    if not g:
        return tuple(x)
    if unoriented and next(a for a in x if a) < 0:
        g = -g
    return tuple(a // g for a in x)

def pivot(x):
    return next(i for i, a in enumerate(x) if a)

def reduce_form(x, basis, unoriented=False):
    for r in basis:
        p = pivot(r)
        if x[p]:
            x = primitive(sub(mul(x, r[p]), mul(r, x[p])), unoriented)
    return x

def insert(x, basis):
    x = primitive(reduce_form(x, basis, True), True)
    if not any(x):
        return basis
    p = pivot(x)
    out = [primitive(sub(mul(r, x[p]), mul(x, r[p])), True) if r[p] else r
           for r in basis]
    return tuple(sorted(out + [x], key=pivot))

def residue(x, basis):
    # Common positive scaling for every x at this basis, not primitive rays.
    for r in basis:
        p = pivot(r)
        x = sub(mul(x, r[p]), mul(r, x[p]))
    return x

def positive(strict, basis):
    """Strict homogeneous linear feasibility via exact Fourier--Motzkin."""
    vs = {reduce_form(v, basis) for v in strict}
    z = (0,) * len(strict[0])
    for i in range(len(z)):
        if z in vs:
            return False
        p = [v for v in vs if v[i] > 0]
        n = [v for v in vs if v[i] < 0]
        vs = {v for v in vs if not v[i]} | {
            primitive(sub(mul(y, x[i]), mul(x, y[i]))) for x in p for y in n}
    return z not in vs

def flats(forms, strict):
    hs = sorted({primitive(sub(x, y), True) for x, y in combinations(forms, 2)
                 if x != y})
    hs = [v for v in hs if positive(strict, (v,))]
    all_flats = {()}; level = {()}; examined = {()}
    ranks = [1]
    for _ in range(1, len(strict[0])):
        new = set()
        for r in level:
            for v in hs:
                s = insert(v, r)
                if s in examined:
                    continue
                examined.add(s)
                if positive(strict, s):
                    new.add(s)
        all_flats |= new; level = new; ranks.append(len(new))
    print('positive flats by rank', ranks, 'hyperplanes', len(hs), flush=True)
    return sorted(all_flats)

def classes(forms, r):
    out = {}
    for i, v in enumerate(forms):
        key = residue(v, r)
        out[key] = out.get(key, 0) | (1 << i)
    return out

def masks3(forms, r):
    for a, b, c in combinations(classes(forms, r).values(), 3):
        yield a | b | c

def independent_masks(coords, threshold):
    """All inclusion-maximal feasible subsets of size >= threshold."""
    n = len(coords); conflicts = [0] * n
    for i, j in combinations(range(n), 2):
        if any(a == b for a, b in zip(coords[i], coords[j])):
            conflicts[i] |= 1 << j; conflicts[j] |= 1 << i
    seen = set(); ans = set()
    def dfs(mask):
        if mask.bit_count() < threshold or mask in seen:
            return
        seen.add(mask)
        ids = [i for i in range(n) if mask >> i & 1]
        if any(len({coords[i][k] for i in ids}) < threshold for k in range(len(coords[0]))):
            return
        j = max(ids, key=lambda i: (conflicts[i] & mask).bit_count())
        cm = conflicts[j] & mask
        if not cm:
            ans.add(mask); return
        dfs(mask & ~(1 << j)); dfs(mask & ~cm)
    if n >= threshold:
        dfs((1 << n) - 1)
    return tuple(sorted(s for s in ans if not any(s != t and s & t == s for t in ans)))

def join(r1, r2, inds1, inds2, n):
    r = tuple(embed(v, inds1, n) for v in r1)
    for v in r2:
        r = insert(embed(v, inds2, n), r)
    return r

def screen_four():
    n = 4; z = (0,) * n; a, b, c, d = [unit(n, i) for i in range(n)]
    S = [z, a, b, add(a, b)]; C = [z, c, d]
    forms = [sub(s, t) for s in S for t in C]
    fs = flats(forms, [a, b, c, sub(d, c)])
    configs = []
    for r in fs:
        for mask in masks3(forms, r):
            p = tuple(((mask >> (3*i)) & 7).bit_count() for i in range(4))
            if sum(p)*3 >= MIN:
                configs.append((r, mask, p))
    print('four configs', len(configs), flush=True)
    n = 6; z = (0,) * n; a, b, c, d, e, f = [unit(n, i) for i in range(n)]
    A = [z, a, z, a]; B = [z, z, b, b]; C = [z, c, d]; E = [z, e, f]
    S = [add(x, y) for x, y in zip(A, B)]
    F1 = [sub(s, t) for s in S for t in C]
    F2 = [sub(s, t) for s in S for t in E]
    strict = [a, b, c, sub(d, c), e, sub(f, e)]
    rows = []
    for p in range(4):
        for i in range(3):
            for j in range(3):
                x = sub(add(C[i], E[j]), B[p])
                rows.append((p, i, j, (x, sub(mul(A[p],2),x), sub(mul(C[i],2),x), sub(mul(E[j],2),x))))
    cls = {r: len(classes(forms, r)) for r in fs}
    @lru_cache(None)
    def base(r1, r2):
        r = join(r1, r2, [0,1,2,3], [0,1,4,5], 6)
        if not positive(strict, r): return 0, None
        if len(classes(F1,r)) != cls[r1] or len(classes(F2,r)) != cls[r2]: return 1, None
        return 2, r
    counts = Counter(); seen = set(); hist = Counter()
    for idx, (r1, k1, p1) in enumerate(configs):
        for r2, k2, p2 in configs[idx:]:
            if sum(x*y for x,y in zip(p1,p2)) < MIN: continue
            counts['profile'] += 1
            status,r = base(r1,r2)
            if status < 1: continue
            counts['positive'] += 1
            if status < 2: continue
            counts['exact'] += 1
            ids = tuple(q for q,(p,i,j,_) in enumerate(rows) if k1>>(3*p+i)&1 and k2>>(3*p+j)&1)
            key = r,ids
            if key in seen: continue
            seen.add(key)
            coords = [tuple(residue(x,r) for x in rows[q][3]) for q in ids]
            if any(len({v[i] for v in coords}) < MIN for i in range(4)): continue
            counts['coordinate'] += 1
            mm = independent_masks(coords,MIN)
            if not mm: continue
            counts['matching'] += 1
            hist[(len(r),len(ids),len(mm),max(x.bit_count() for x in mm))] += 1
            # Every possible 13-row case is in the off-diagonal total a=b.
            assert not any(residue(sub(a,b),r)), (r,ids)
            assert all(rows[q][0] in (1,2) for q in ids), (r,ids)
    print('four screen',dict(counts),'unique',len(seen),'hist',sorted(hist.items()),flush=True)
    assert counts['matching'] == 14

def fifth_configs():
    n=5; z=(0,)*n; a,e,f,g,h=[unit(n,i) for i in range(n)]
    B=[z,a]; E=[z,e,f]; W=[z,g,h]
    forms=[add(sub(b,x),w) for b in B for x in E for w in W]
    fs=flats(forms,[a,e,sub(f,e),g,sub(h,g)])
    configs=[]; count=0
    for r in fs:
        coords=[tuple(residue(v,r) for v in (sub(b,x),add(b,x),add(sub(b,x),mul(w,2))))
                for b in B for x in E for w in W]
        for mask in masks3(forms,r):
            if sum(bool((mask>>(3*i))&7) for i in range(6)) < 5: continue
            if any(not (mask & sum(1<<j for j in range(k,18,3))) for k in range(3)): continue
            count += 1
            if independent_masks([coords[i] for i in range(18) if mask>>i&1],5):
                configs.append((r,mask))
    print('fifth configs before/after fixed-C injection',count,len(configs),flush=True)
    return configs,forms

def rowmask(k1,k2):
    mask=0; cnt=0
    for b in range(2):
        for c in range(3):
            cw=(k1>>(9*b+3*c))&7
            if not cw: continue
            for e in range(3):
                r=cw&((k2>>(9*b+3*e))&7)
                if r: cnt+=1; mask|=r<<(27*b+9*c+3*e)
    return mask,cnt

def screen_fifth():
    configs,forms=fifth_configs()
    n=7; z=(0,)*n; a,c,d,e,f,g,h=[unit(n,i) for i in range(n)]
    B=[z,a]; C=[z,c,d]; E=[z,e,f]; W=[z,g,h]
    strict=[a,c,sub(d,c),e,sub(f,e),g,sub(h,g)]
    F1=[add(sub(b,x),w) for b in B for x in C for w in W]
    F2=[add(sub(b,x),w) for b in B for x in E for w in W]
    rows=[]
    for b in B:
        for cv in C:
            for ev in E:
                for w in W:
                    x=sub(add(cv,ev),b)
                    coords=(x,sub(mul(sub(a,b),2),x),sub(mul(cv,2),x),sub(mul(ev,2),x),sub(mul(w,2),x))
                    rows.append((coords,sub(add(w,a),add(cv,ev))))
    cls={r:len(classes(forms,r)) for r,_ in configs}
    @lru_cache(None)
    def base(r1,r2):
        r=join(r1,r2,[0,1,2,5,6],[0,3,4,5,6],7)
        if not positive(strict,r): return None
        if len(classes(F1,r))!=cls[r1] or len(classes(F2,r))!=cls[r2]:return None
        return r
    @lru_cache(None)
    def coord_values(r):return [tuple(residue(v,r) for v in row[0]) for row in rows]
    bymask=defaultdict(list)
    for r,k in configs:bymask[k].append(r)
    masks=sorted(bymask); counts=Counter(); seen=set(); work=set()
    for i,k1 in enumerate(masks):
        for k2 in masks[i:]:
            rm,cap=rowmask(k1,k2)
            if cap<MIN:continue
            counts['mask pairs']+=1
            for j,r1 in enumerate(bymask[k1]):
                for r2 in bymask[k2][j if k1==k2 else 0:]:
                    counts['configuration pairs']+=1
                    r=base(r1,r2)
                    if r is None:continue
                    counts['positive exact joins']+=1
                    key=r,rm
                    if key in seen:continue
                    seen.add(key)
                    ids=tuple(i for i in range(54) if rm>>i&1)
                    coords=[coord_values(r)[i] for i in ids]
                    if any(len({v[k] for v in coords})<MIN for k in range(5)):continue
                    counts['coordinate']+=1
                    mm=independent_masks(coords,MIN)
                    if not mm:continue
                    counts['matching']+=1
                    for mask in mm:work.add((r,sum(1<<i for j,i in enumerate(ids) if mask>>j&1)))
    print('fifth join',dict(counts),'unique',len(seen),'maximal sets',len(work),flush=True)
    base.cache_clear();coord_values.cache_clear()
    seen.clear()
    @lru_cache(None)
    def pos(r):return positive(strict,r)
    @lru_cache(None)
    def vals(r):return [(tuple(residue(v,r) for v in x),residue(y,r)) for x,y in rows]
    counts=Counter()
    def dfs(r,mask):
        if mask.bit_count()<MIN or (r,mask) in seen:return
        seen.add((r,mask));counts['nodes']+=1
        ids=[i for i in range(54) if mask>>i&1]; v=vals(r)
        for k in range(5):
            previous={}
            for i in ids:
                x=v[i][0][k]
                if x in previous:
                    counts['coordinate conflicts']+=1
                    dfs(r,mask&~(1<<i));dfs(r,mask&~(1<<previous[x]));return
                previous[x]=i
        cls=defaultdict(list)
        for i in ids:cls[v[i][1]].append(i)
        if len(cls)<=3:raise AssertionError(('SURVIVOR',r,ids,list(cls.values())))
        groups=sorted(cls.values(),key=lambda g:(-len(g),g[0]))[:4]
        for grp in groups:
            if len(ids)-len(grp)>=MIN:
                counts['deletions']+=1
                dfs(r,mask&~sum(1<<i for i in grp))
        for x,y in combinations(groups,2):
            rr=insert(sub(rows[x[0]][1],rows[y[0]][1]),r)
            assert rr!=r
            counts['equalities']+=1
            if pos(rr):dfs(rr,mask)
    for r,mask in sorted(work):dfs(r,mask)
    print('PASS final',dict(counts),flush=True)

if __name__=='__main__':
    screen_four()
    screen_fifth()
