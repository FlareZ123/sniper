#!/usr/bin/env python3
"""Finite diagnostics for the commuting-prefix robustness theorem; no proof dependency."""
from itertools import product
from random import Random

def extendible(rows, n):
    states = {(0, 0)}
    for row in rows:
        states = {(cm | 1 << c, sm | 1 << s)
                  for cm, sm in states for c, s in enumerate(row)
                  if not ((cm >> c) & 1 or (sm >> s) & 1)}
    e = [0] * n
    allmask = (1 << n) - 1
    for cm, sm in states:
        for c in range(n):
            if not (cm >> c) & 1:
                e[c] |= allmask ^ sm
    return e

def row_from_shifts(groups, shifts):
    row = []
    for mods, shift in zip(groups, shifts):
        pts = list(product(*(range(m) for m in mods)))
        idx = {x: i + len(row) for i, x in enumerate(pts)}
        row.extend(idx[tuple((a+b) % m for a,b,m in zip(x,shift,mods))] for x in pts)
    return row

def actual_orbits(rows, n):
    todo = set(range(n)); out = []
    while todo:
        a = min(todo); orbit = {a}; frontier = [a]
        while frontier:
            x = frontier.pop()
            for row in rows:
                y = row[x]
                if y not in orbit:
                    orbit.add(y); frontier.append(y)
        todo -= orbit; out.append(sorted(orbit))
    return sorted(out, key=lambda a: (len(a), a))

def check(rows,n):
    assert len(rows)==n-2
    assert all(sorted(row)==list(range(n)) for row in rows)
    assert all(a[b[x]]==b[a[x]] for a in rows for b in rows for x in range(n))
    e = extendible(rows,n)
    full=(1<<n)-1
    universal={x for x in range(n) if e[x]==full and all(mask>>x&1 for mask in e)}
    assert len(universal)>=(n+1)//2, (rows,e,universal)
    orbits=actual_orbits(rows,n)
    j=0; pref=0
    for i, o in enumerate(orbits):
        if len(o)>=pref: j=i
        pref+=len(o)
    for o in orbits[j:]:
        if len(orbits)==1 or len(o)>len(orbits[0]):
            assert set(o)<=universal, (rows,o,e)
        for x in o:
            for y in range(n):
                if y not in o:
                    assert e[x]>>y&1 and e[y]>>x&1
    if len(orbits)>1 and len(orbits[j])==len(orbits[0]):
        assert sum(not set(o)<=universal for o in orbits if len(o)==len(orbits[0]))<=1
    return e, universal

def partitions(n,lo=1):
    if n==0: yield ()
    else:
        for a in range(lo,n+1):
            for tail in partitions(n-a,a): yield (a,)+tail

def main():
    rng=Random(36041204); count=0
    for n in range(3,10):
        for sizes in partitions(n):
            for _ in range(10):
                groups=[(2,2) if m==4 and rng.randrange(2) else (m,) for m in sizes]
                rows=[list(range(n))]+[row_from_shifts(groups,[tuple(rng.randrange(m) for m in g) for g in groups]) for _ in range(n-3)]
                check(rows,n); count+=1
    groups=[(4,),(4,)]; rows=[row_from_shifts(groups,[(a,),(b,)]) for a,b in zip([0,0,0,0,0,1],[0,0,0,1,1,1])]
    e,u=check(rows,8)
    assert not (e[0]>>1&1) and not(e[0]>>2&1) and u==set(range(4,8))
    print(f'{count} random commuting-prefix instances plus equal-orbit obstruction: PASS')

if __name__=='__main__': main()
