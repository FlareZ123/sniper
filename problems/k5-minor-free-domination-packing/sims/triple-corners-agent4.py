#!/usr/bin/env python3
"""Finite diagnostics for the enhanced target budget and low donor residuals.
All tests are overinclusive abstract corner models, not graph searches.
The manuscript also gives analytic arguments for the target budget and bounds.
"""
from itertools import product

def max_saving(ops, d):
    dp = [-100] * (1 << d)
    dp[0] = 0
    for mask, w in ops:
        for used in range(1 << d):
            if not used & mask and dp[used] >= 0:
                dp[used | mask] = max(dp[used | mask], dp[used] + w)
    return max(dp)

def target_budget():
    ncases = nviol = 0
    # A single triple occupies incidences 1,2,3, flanked by O incidences 0,4.
    # Its two inner corner positions (1,2) carry no old charge. The remaining
    # old charged corners are arbitrary (overinclusive). All have weight <= 1.
    for d in range(5, 10):
        avail = [i for i in range(d) if i not in (1, 2)]
        for flags in product((0, 1), repeat=len(avail)):
            charged = {i for i, f in zip(avail, flags) if f}
            # At d=5 the closing edge is O-O and cannot carry old charge.
            if d == 5 and 4 in charged:
                continue
            for good in (None, 0, 3):
                bad = (0, 3) if good is None else (3-good,)
                extra = 2 - sum(i in charged for i in bad)
                total = len(charged) + extra
                ops = [((1 << i) | (1 << ((i+1) % d)), 1) for i in charged]
                triple = (1 << 1) | (1 << 2) | (1 << 3)
                ops.append((triple, 1))
                if good in charged:
                    ops.append((triple | (1 << (0 if good == 0 else 4)), 2))
                s = max_saving(ops, d)
                ncases += 1
                if total > 2*d-10:
                    nviol += 1
                    assert s >= d-4, (d, charged, good, extra, s)
    # Two triples necessarily use the two complementary arcs between the two
    # O incidences, giving d=8. Each package contributes at most 3 units.
    n2 = 0
    for flanks in product((0, 1), repeat=4):
        for g1, g2 in product((None, 0, 1), repeat=2):
            def pkg(f, good):
                return 2 + (0 if good is None else f[good])
            assert pkg(flanks[:2], g1) + pkg(flanks[2:], g2) <= 6
            n2 += 1
    return ncases, nviol, n2

def low_donor_bound():
    # d=4, t=0 or 1. Enumerate actual triangular corners and subsets of poor
    # corners, of which a subset are candidate donations. All targets interior.
    # The donor has at most one induced O edge: a P3 would permit a pivot;
    # two disjoint O edges would make it a matching center.
    d=4
    stats = {}
    count=0
    for o in (None,0,1,2,3,4,5):
        # 0..3 consecutive O-pairs; 4,5 opposite O-pairs.
        edge = None if o is None else ((o,(o+1)%d) if o<4 else (o-4,o-2))
        for t in (0,1):
            if t and (o is None or o>=4): continue
            T={o} if t else set()
            for Pmask in range(1<<d):
                P={i for i in range(d) if Pmask>>i&1}
                if P & T: continue
                for Kmask in range(1<<d):
                    K={i for i in range(d) if Kmask>>i&1}
                    if not K <= P: continue
                    # Matching-opposite candidate corners have nonadjacent targets.
                    if o is not None and o<4 and o in K: continue
                    # If both corners at a port are candidates, its only possible
                    # private partner is the opposite port. This cannot be an O edge.
                    if o is not None and o>=4 and any({(x-1)%d,x}<=K for x in edge):continue
                    triples=[]
                    for x in range(d):
                        if not {(x-1)%d,x} <= K:continue
                        y,z=(x-1)%d,(x+1)%d
                        w=(x+2)%d
                        if edge and (set(edge)=={y,w} or set(edge)=={z,w}):triples.append(x)
                    # No more than 1 unit need be assumed per good-flank triple.
                    # At d=4 t=0 and a nonempty O-edge this settles every shortage.
                    D=10-4*d+3*t+len(P)
                    shortage=max(0,D+len(K)-len(triples))
                    assert shortage<=2, (o,t,P,K,triples,shortage)
                    if t==0 and o is not None:assert shortage==0,(o,t,P,K,triples,shortage)
                    # If any O edge endpoint is a leaf, that port cannot be in K.
                    if edge:
                        for leaf in edge:
                            if {(leaf-1)%d,leaf} & K:continue
                            C=t  # one actual mixed triangle => >=1 O-B payment
                            assert D+len(K)-len(triples)-C<=0,(o,t,P,K,triples,leaf)
                    count+=1
                    key=(t,o is not None,len(K))
                    stats[key]=max(stats.get(key,0),shortage)
    return count, stats

if __name__ == '__main__':
    a,b,c=target_budget()
    print(f'{a} one-triple target patterns, {b} excessive-charge patterns have saving certificate; {c} two-triple patterns')
    n,stats=low_donor_bound()
    print(f'{n} quartic donor patterns: max residual {max(stats.values())}; all O-edge t=0 and leaf-O patterns funded')
