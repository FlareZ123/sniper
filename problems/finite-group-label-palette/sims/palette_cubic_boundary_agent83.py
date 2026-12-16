#!/usr/bin/env python3
"""Exhaustive local profile certificate, fixed palette {1,3} mod 8.
Standard library only. Two independent witness computations: row-count DP and
literal Gray-code enumeration of every edge bit (with early exit on coverage).
"""
from functools import lru_cache
from itertools import product

@lru_cache(None)
def matrices(rows, lam):
    types = sorted(a for a in product(*(range(x+1) for x in rows))
                   if sum(a) >= lam)
    out = []
    def rec(rem, lo, acc):
        if not any(rem):
            out.append(tuple(acc))
            return
        if sum(rem) < lam:
            return
        for i in range(lo, len(types)):
            a = types[i]
            if all(x <= y for x,y in zip(a,rem)):
                rec(tuple(y-x for x,y in zip(a,rem)), i, acc+[a])
    rec(rows,0,[])
    return out

@lru_cache(None)
def row_choices(counts):
    states = {(0,0)}
    for j,k in enumerate(counts):
        states = {(r+t, m^((t%2)<<j)) for r,m in states for t in range(k+1)}
    return tuple(sorted(states))

def masks_for(cols, ds):
    k = len(ds)-1
    choices = [row_choices(tuple(a)) for a in zip(*cols)]
    p = [(d//2)%2 for d in ds]
    masks = set()
    for x in product(range(2),repeat=k):
        for r0,m0 in choices[0]:
            r0 += sum(x)
            if r0%2 != p[0]:
                continue
            w = (ds[0]+2*r0)%8
            reach = {m0}
            for i in range(1,k+1):
                vals = {m for r,m in choices[i]
                        if (r+x[i-1])%2 == p[i]
                        and (ds[i]+2*(r+x[i-1]))%8 != w}
                reach = {a^b for a in reach for b in vals}
                if not reach:
                    break
            masks.update(reach)
    return masks

def connected_cut(cols,k,lam):
    edges = [(0,i,1) for i in range(1,k+1)]
    for j,col in enumerate(cols):
        for i,n in enumerate(col):
            if n:
                edges.append((i,k+1+j,n))
    n = k+1+len(cols)
    # By complement symmetry, cuts with the center on this side suffice.
    for mask in range(1,(1<<n)-1,2):
        if sum(w for a,b,w in edges if ((mask>>a)^(mask>>b))&1) < lam:
            return False
    return True

def literal_masks(cols,ds):
    k = len(ds)-1
    edges = [(0,i,None) for i in range(1,k+1)]
    for j,col in enumerate(cols):
        for i,n in enumerate(col):
            edges.extend([(i,None,j)]*n)
    r = [0]*(k+1)
    p = [(d//2)%2 for d in ds]
    colmask = 0
    reach = set()
    wanted = 1<<(len(cols)-1)
    gray = 0
    for z in range(1<<len(edges)):
        if z:
            e = (z&-z).bit_length()-1
            u,v,c = edges[e]
            gray ^= 1<<e
            d = 1 if gray&(1<<e) else -1
            r[u] += d
            if v is not None:
                r[v] += d
            else:
                colmask ^= 1<<c
        if any((a-b)%2 for a,b in zip(r,p)):
            continue
        w = (ds[0]+2*r[0])%8
        if all((d+2*a)%8 != w for d,a in zip(ds[1:],r[1:])):
            reach.add(colmask)
            if len(reach) == wanted:
                return reach
    return reach

def main():
    report = []
    for k in range(1,4):
        for t in range(1,k+1):
            ds = (3,)+(3,)*(k-t)+(5,)*t
            rows = (3-k,)+tuple(x-1 for x in ds[1:])
            ms = matrices(rows,3)
            tested = masks = 0
            for cols in ms:
                if not connected_cut(cols,k,3):
                    continue
                target = sum(d//2 for d in ds)%2
                allm = {b for b in range(1<<len(cols))
                        if b.bit_count()%2 == target}
                a = masks_for(cols,ds)
                b = literal_masks(cols,ds)
                assert a == b == allm, (k,t,cols,allm-a)
                tested += 1
                masks += len(a)
            report.append((k,t,len(ms),tested,masks))
    expected = [(1,1,3,2,3),(2,1,7,4,7),(2,2,23,14,33),
                (3,1,14,8,15),(3,2,59,33,91),(3,3,253,158,595)]
    assert report == expected, report
    print("k, quintic neighbors, profiles, valid cuts, parity vectors")
    for row in report:
        print(*row)
    print("PASS",sum(x[2] for x in report),sum(x[3] for x in report),
          sum(x[4] for x in report))

if __name__ == "__main__":
    main()
