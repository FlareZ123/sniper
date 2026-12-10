#!/usr/bin/env python3
"""Exact small quotient diagnostic for Agent 107's three-extra-vertex theorem.
No external packages. The exhaustive relation rows for each tested graph are
actual complementary matching generators; the finite test is not a proof premise.
"""
from itertools import combinations
from collections import Counter
from random import Random
from math import comb


def rank_bip(rows, columns):
    owner = {}
    def augment(i, seen):
        for j in rows[i] & columns:
            if j in seen:
                continue
            seen.add(j)
            if j not in owner or augment(owner[j], seen):
                owner[j] = i
                return True
        return False
    return sum(augment(i, set()) for i in rows)


def expand_ok(p, d, rows):
    for mask in range(1, 1 << p):
        inds = [i for i in range(p) if mask >> i & 1]
        if len(set().union(*(rows[i] for i in inds))) < len(inds) + d:
            return False
    return True


def pairings(v, a, edge):
    if a == 0:
        yield (), tuple(v)
        return
    if len(v) < 2*a:
        return
    u, rest = v[0], v[1:]
    if len(rest) >= 2*a:
        for pairs, unused in pairings(rest, a, edge):
            yield pairs, (u,) + unused
    for j,w in enumerate(rest):
        if edge(u,w):
            for pairs, unused in pairings(rest[:j]+rest[j+1:], a-1, edge):
                yield ((u,w),)+pairs, unused


def rows_for(p, d, y, rows):
    x=d+3; k=p+d; m=p+x; t=max(0,k-y)
    Y=set(range(m,m+y))
    cols={s:i for i,s in enumerate(combinations(range(m),3))}
    can={}
    for mask in range(1<<p):
        rem={i:rows[i] for i in range(p) if not mask>>i&1}
        can[mask]=rank_bip(rem,Y)==len(rem)
    def edge(u,v):
        return (u<p)==(v<p) or (v in rows[u] if u<p else u in rows[v])
    for a in range(t,4):
        for D in combinations(range(m),3+a):
            mask=sum(1<<i for i in D if i<p)
            if not can[mask]:
                continue
            for pairs,unused in pairings(D,a,edge):
                v={}
                for choice in range(1<<a):
                    S=tuple(sorted(unused+tuple(pair[(choice>>i)&1] for i,pair in enumerate(pairs))))
                    v[cols[S]]=(-1)**choice.bit_count()
                yield v


def ranks(p,d,y,rows,primes=(2,3,5)):
    m=p+d+3; t=max(0,p+d-y)
    target=comb(m,3)-(0 if t==0 else 1 if t==1 else m)
    piv={q:{} for q in primes}
    for raw in rows_for(p,d,y,rows):
        for q in primes:
            P=piv[q]
            if len(P)==target:
                continue
            v={i:a%q for i,a in raw.items()}
            while v:
                i=min(v); a=v[i]
                if i not in P:
                    inv=pow(a,-1,q)
                    P[i]={j:b*inv%q for j,b in v.items()}
                    break
                for j,b in P[i].items():
                    c=(v.get(j,0)-a*b)%q
                    if c: v[j]=c
                    elif j in v: del v[j]
        if all(len(P)==target for P in piv.values()):
            break
    return target,tuple(len(piv[q]) for q in primes)


def main():
    rng=Random(107); counts=Counter(); cases=[]
    for p in (5,6):
        for d in (1,2):
            x=d+3; m=p+x; X=set(range(p,m))
            for t in (0,1,2):
                y=p+d-t; Y=set(range(m,m+y))
                # Structured no-Y rows; the remaining rows are Y-complete.
                for h in range(4):
                    for attempt in range(2):
                        rows={i: ({j for j in X if rng.random()<.77} | (set() if i<h else Y)) for i in range(p)}
                        if expand_ok(p,d,rows): cases.append((p,d,y,rows))
                # Explicit crossing-rank-one star, possible only at t<=1.
                if t<=1:
                    rows={0:set(sorted(X)[:d+1])}
                    rows.update({i:Y.copy() for i in range(1,p)})
                    assert expand_ok(p,d,rows)
                    cases.append((p,d,y,rows))
    # More variable Y-neighborhoods; exact expansion filtering, reproducible seed.
    for _ in range(140):
        p=5; d=rng.choice((1,2)); t=rng.choice((0,1,2)); y=p+d-t
        m=p+d+3; X=set(range(p,m)); Y=set(range(m,m+y))
        h=rng.randrange(4)
        rows={i:{j for j in X if rng.random()<.83}|({j for j in Y if rng.random()<.68} if i>=h else set()) for i in range(p)}
        if expand_ok(p,d,rows): cases.append((p,d,y,rows))
        if len(cases)>=70: break
    for p,d,y,rows in cases:
        m=p+d+3; X=set(range(p,m)); Y=set(range(m,m+y))
        h=p-rank_bip(rows,Y); r=rank_bip(rows,X); t=max(0,p+d-y)
        target, got=ranks(p,d,y,rows)
        assert got==(target,)*3,(p,d,y,h,r,target,got,rows)
        counts[t,h,r==1]+=1
    assert all(any(h==j for (_,h,_),n in counts.items() if n) for j in range(4)),counts
    print('PASS',len(cases),'graphs, exact quotient ranks over F2,F3,F5')
    for key,n in sorted(counts.items()): print('t,h,star',key,'count',n)

if __name__=='__main__': main()
