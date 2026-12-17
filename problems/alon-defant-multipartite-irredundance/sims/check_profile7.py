#!/usr/bin/env python3
"""Independent exact regression for Alon--Defant's open-neighborhood profile.
The literal graph oracle does not use support compression or Ferrers shapes.
The Boolean-ideal oracle independently enumerates every downset at d <= 5.
"""
from fractions import Fraction
from itertools import product
from math import prod
from random import Random


def suffix_min(v):
    out = list(v)
    for i in range(len(out)-2, -1, -1):
        out[i] = min(out[i], out[i+1])
    return out


def ferrers(parts, transpose=False):
    ab = [(max(p), sum(p)-max(p)) for p in parts]
    N = prod(sum(p) for p in parts)
    if any(b == 0 for a,b in ab):
        return [0]*(N+1)
    A = [x for x in ab if x[1] <= x[0]]
    B = sorted([x for x in ab if x[1] > x[0]], key=lambda x: Fraction(x[1],x[0]), reverse=True)
    def atoms(seq):
        ws = [1]
        for a,b in seq:
            ws = [a*v for v in ws]+[b*v for v in ws]
        return ws
    wa, wb = atoms(A), atoms(B)
    ma, mb = len(wa)-1,len(wb)-1
    order = sorted(range(ma+1),key=lambda i:(-wa[i], i.bit_count(),i))
    x,y = [wa[i] for i in order],[wa[ma^i] for i in order]
    z,w = wb,[wb[mb^i] for i in range(mb+1)]
    if transpose:
        x,y,z,w=z,w,x,y
    # Row length h; sparse exact mass -> min boundary maps.
    P,Q = [0],[0]
    for a,b in zip(z,w): P.append(P[-1]+a); Q.append(Q[-1]+b)
    C=len(z)
    dp=[{} for _ in range(C+1)]
    for h in range(C+1): dp[h][x[0]*P[h]]=y[0]*Q[h]
    for xx,yy in zip(x[1:],y[1:]):
        nd=[{} for _ in range(C+1)]; suff={}
        for h in range(C,-1,-1):
            for m,c in dp[h].items(): suff[m]=min(suff.get(m,N+1),c)
            for m,c in suff.items(): nd[h][m+xx*P[h]]=c+yy*Q[h]
        dp=nd
    vals=[N+1]*(N+1)
    for row in dp:
        for m,c in row.items(): vals[m]=min(vals[m],c)
    return suffix_min(vals)


def graph_oracle(parts, clones):
    if clones:
        labels=[tuple(j for j,k in enumerate(p) for _ in range(k)) for p in parts]
    else:
        labels=[tuple(range(len(p))) for p in parts]
    vertices=list(product(*labels))
    n=len(vertices)
    weights=[1]*n if clones else [prod(p[j] for p,j in zip(parts,v)) for v in vertices]
    N=sum(weights)
    neigh=[sum(1<<j for j,v in enumerate(vertices) if all(a!=b for a,b in zip(u,v))) for u in vertices]
    mass=[0]*(1<<n); bd=[0]*(1<<n); val=[N+1]*(N+1)
    val[0]=0
    for s in range(1,1<<n):
        bit=s&-s; i=bit.bit_length()-1; rest=s^bit
        mass[s]=mass[rest]+weights[i]
        bd[s]=bd[rest]|neigh[i]
        # bd[s] need not be <= s, so only mass can be read after complete enumeration.
    for s in range(1<<n): val[mass[s]]=min(val[mass[s]],mass[bd[s]])
    return suffix_min(val)


def ideals(d):
    if d==0: return [0,1]
    old=ideals(d-1); k=1<<(d-1)
    return [a|(b<<k) for a in old for b in old if b&~a==0]


def ideal_oracle(parts, fams):
    ab=[(max(p),sum(p)-max(p)) for p in parts]
    N=prod(sum(p) for p in parts)
    if any(b==0 for a,b in ab):return [0]*(N+1)
    d=len(parts); k=1<<d; mask=k-1
    weights=[prod(b if s>>i&1 else a for i,(a,b) in enumerate(ab)) for s in range(k)]
    vals=[N+1]*(N+1)
    for fam in fams:
        src=0; bd=0; f=fam
        while f:
            bit=f&-f; s=bit.bit_length()-1; f^=bit
            src+=weights[s]; bd+=weights[mask^s]
        vals[src]=min(vals[src],bd)
    return suffix_min(vals)


def main():
    rng=Random(71202595)
    choices=[(1,),(1,1),(2,1),(3,1),(4,1),(1,1,1),(2,1,1),(3,2,1),(1,1,1,1),(2,2,1),(3,1,1,1)]
    literal=collapsed=ideal_cases=0
    for d in (1,2,3):
        for parts in product(choices,repeat=d):
            N=prod(map(sum,parts)); cells=prod(map(len,parts))
            if N<=15:
                assert graph_oracle(parts,True)==ferrers(parts)==ferrers(parts,True),parts
                literal+=1
            if cells<=12 and N<=120 and rng.random()<0.45:
                assert graph_oracle(parts,False)==ferrers(parts)==ferrers(parts,True),parts
                collapsed+=1
    for d in range(1,6):
        fs=ideals(d)
        assert len(fs)==[2,3,6,20,168,7581][d]
        for i in range(24):
            parts=tuple(rng.choice(choices[1:]) for _ in range(d))
            assert ideal_oracle(parts,fs)==ferrers(parts)==ferrers(parts,True),parts
            ideal_cases+=1
    assert ferrers(((3,1),)*3)[46]==10
    print(f'PASS {literal} literal clone graphs; {collapsed} weighted label graphs; {ideal_cases} exhaustive ideal instances, both DP orientations')

if __name__=='__main__': main()
