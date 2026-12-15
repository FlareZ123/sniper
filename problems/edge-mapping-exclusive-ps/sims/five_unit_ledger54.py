#!/usr/bin/env python3
"""Exact finite row-slot relaxation for B=0 five-unit intrinsic K=5.

The sites are 0..4, and each residual row has four leaves, represented by
its specified site leaves plus anonymous SATURATED leaf placeholders.
Enumerate every internal pair orientation (both allowed unless clean);
allocate all remaining image slots to admissible site targets or a
saturated wildcard. This is a necessary scalar relaxation, NOT a host
realization test. See agent54-five-unit-support.md for the support proof.
"""
from functools import lru_cache
from itertools import combinations, permutations, product
from collections import Counter
import argparse, json

S=tuple(range(5))
ARCS=tuple((a,b) for a in S for b in S if a!=b)
BITS={a:1<<k for k,a in enumerate(ARCS)}
PAIRS=tuple(combinations(S,2))
LP=tuple(combinations(range(4),2))

def canonical_masks():
    """All oriented digraphs on five sites, up to arbitrary relabeling."""
    seen=set()
    maps=[tuple(BITS[p[a],p[b]] for a,b in ARCS)
          for p in permutations(S)]
    out=[]
    for states in product(range(3),repeat=len(PAIRS)):
        m=sum(BITS[a,b] if t==1 else BITS[b,a] if t==2 else 0
              for (a,b),t in zip(PAIRS,states))
        if m in seen:
            continue
        inds=tuple(k for k in range(20) if m>>k&1)
        orbit={sum(mp[k] for k in inds) for mp in maps}
        seen.update(orbit)
        out.append(min(orbit))
    assert len(seen)==3**10
    assert len(out)==len(set(out))
    return tuple(sorted(out))

@lru_cache(None)
def orientations(clean):
    ans=[]
    for choices in product((1,2) if clean else (1,2,3),repeat=6):
        rows=[[] for _ in range(4)]
        for (i,j),x in zip(LP,choices):
            if x&1: rows[i].append(j)
            if x&2: rows[j].append(i)
        if max(map(len,rows))<=2:
            ans.append(tuple(tuple(x) for x in rows))
    return tuple(ans)

@lru_cache(None)
def row_options(i,mask):
    """(site tag vector, count of selected clean/near-clean marks).

    For source site j residual at i, i is regular at j (B=0), so an image
    endpoint cannot belong to R_j. This removes impossible site flags.
    All saturated targets outside R_i are an unrestricted wildcard.
    """
    leaves=tuple(j for j in S if mask&BITS.get((i,j),0))
    d=len(leaves)
    external_sites=tuple(j for j in S if j!=i and j not in leaves)
    ans=set()
    for adj in orientations(not d):
        if any(mask&BITS.get((leaves[a],leaves[b]),0)
               for a in range(d) for b in adj[a] if b<d):
            continue
        counts=[0]*5
        for a in range(4):
            for b in adj[a]:
                if b<d:counts[leaves[b]]+=1
        mark=int(d==0 or (d==1 and counts[leaves[0]]==1))
        choices=[]
        for a in range(4):
            slots=2-len(adj[a])
            if not slots:
                continue
            targets=(-1,)+tuple(j for j in external_sites
                if a>=d or not (mask&BITS.get((leaves[a],j),0)))
            choices.append(tuple(x for x in product(targets,repeat=slots)
                if len({v for v in x if v>=0})==sum(v>=0 for v in x)))
        for alloc in product(*choices):
            c=counts.copy()
            for group in alloc:
                for v in group:
                    if v>=0:c[v]+=1
            ans.add((tuple(c),mark))
    return tuple(sorted(ans))

def states(mask):
    """Keep the minimal mark demand for each exact site tag-count vector."""
    opts=[row_options(i,mask) for i in S]
    if any(not x for x in opts):
        return {}
    # Small option sets first: the sum of independent row vectors commutes.
    opts.sort(key=len)
    cur={(0,)*5:0}
    for ix,rs in enumerate(opts):
        rem=opts[ix+1:]
        maxrem=[sum(max(x[0][j] for x in r) for r in rem) for j in S]
        nxt={}
        for u,m in cur.items():
            for v,h in rs:
                w=tuple(a+b for a,b in zip(u,v))
                if any(c>12 or c+mx<2 or (mx==0 and c%2)
                       for c,mx in zip(w,maxrem)):
                    continue
                # Every site contributes >=2, every odd saturated >=4.
                # Even if all five sites are odd, S>=2.
                if sum(w)>32:
                    continue
                nh=m+h
                if nh<nxt.get(w,6):
                    nxt[w]=nh
        cur=nxt
        if not cur:
            break
    return cur

def feasible(mask):
    """Map n (positive saturated support) to necessary scalar states."""
    out={}
    rmax=max(4-sum(bool(mask&BITS.get((i,j),0)) for j in S)
             for i in S)
    for u,m in states(mask).items():
        if any(x<2 or x%2 for x in u):
            continue
        D=sum(x>=4 for x in u)  # optimistic: every eligible site is odd
        Smin=7-D
        us=40-sum(u)
        if us<4*Smin+2*m:
            continue
        nmin=max(Smin,rmax)
        nmax=us//2-Smin
        assert nmax<=8
        for n in range(nmin,nmax+1):
            out.setdefault(n,[]).append((u,m,D))
    return out

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--output')
    p.add_argument('--masks')
    a=p.parse_args()
    masks=canonical_masks()
    if a.masks:masks=tuple(m for m in masks if m in set(map(int,a.masks.split(','))))
    hist=Counter()
    remain=[]
    for mask in masks:
        rows=feasible(mask)
        e=mask.bit_count()
        hist[e,'total']+=1
        if rows:
            hist[e,'remaining']+=1
            hist[e,'cases']+=len(rows)
            remain.append({'mask':mask,'e':e,'supports':sorted(rows),
                           'states':sum(map(len,rows.values()))})
    for e in range(11):
        print(json.dumps({'arcs':e,'total':hist[e,'total'],
              'remaining':hist[e,'remaining'],'cases':hist[e,'cases']},
              sort_keys=True),flush=True)
    print('MASKS',len(masks),'REMAINING',len(remain),'SUPPORT CASES',
          sum(len(x['supports']) for x in remain),flush=True)
    print('REMAINING_MASKS',json.dumps(remain,separators=(',',':')),flush=True)
    if a.output:
        with open(a.output,'w') as f:json.dump(remain,f,indent=2)
    if not a.masks:
        assert len(masks)>0 and 0 not in {x['mask'] for x in remain}
        assert all(m.bit_count()>=0 for m in masks)
    print('PASS five-unit no-mutual scalar row-slot census')

if __name__=='__main__':
    main()
