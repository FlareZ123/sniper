#!/usr/bin/env python3
"""Exact rational regression for nonintegral diameter, aligned phase/cost.

This is a finite check of the analytic theorem, not a proof over all phases.
The metric is reconstructed directly from the finite route-anchor lower envelope.
"""
from fractions import Fraction as Q
from itertools import product


def gaps(xs, P):
    xs = sorted(set(xs))
    return [b-a for a,b in zip(xs,xs[1:]+[xs[0]+P])]


def metric(P, q, u):
    # The n-jump route with no second jumps costs <n+P.
    # More costly anchors cannot attain the minimum.
    total = D = Q(0)
    for n in range(q):
        anchors = {}
        s = n
        while s <= n+P:
            for i in range(s+1):
                x = (s*u+i) % P
                anchors[x] = min(anchors.get(x,s),s)
            s += q
        xs = sorted(anchors)
        offsets = [anchors[x]-x for x in xs]
        prefix, suffix = [], [None]*len(xs)
        for h in offsets:
            prefix.append(min(prefix[-1],h) if prefix else h)
        for j in reversed(range(len(xs))):
            suffix[j] = min(offsets[j],suffix[j+1]) if j+1<len(xs) else offsets[j]
        for j,x in enumerate(xs):
            gap = (xs[j+1] if j+1<len(xs) else xs[0]+P)-x
            best = min(prefix[j],suffix[j+1]+P) if j+1<len(xs) else prefix[j]
            w = x+best
            assert w >= 0
            total += w*gap+gap*gap/2
            D = max(D,w+gap)
    return total/(P*q),D


def full_rows(P,q,u,m,D):
    covered = Q(0)
    for n in range(q):
        xs = [(s*u)%P for s in range(n,m,q)]
        if xs:
            covered += sum(min(D,g) for g in gaps(xs,P))
    return covered/(P*q)


def check():
    seen, counts = set(), dict(integer=0, small=0, full=0, essential=0, missing=0)
    example = None
    max_ratio = Q(0)
    for q,den,num,phase_den,phase_num in product(range(1,7),range(1,5),range(1,21),range(1,6),range(5)):
        if phase_num >= phase_den:
            continue
        P = Q(num,den)
        u = P*Q(phase_num,phase_den)
        if (P,q,u) in seen:
            continue
        seen.add((P,q,u))
        mu,D = metric(P,q,u)
        assert D >= q-1 and D > 0
        m = int(D)
        r = D-m
        if not r:
            counts['integer'] += 1
            continue
        max_ratio=max(max_ratio,mu/D)
        assert 3*mu < 2*D, (P,q,u,mu,D)
        if m==0:
            counts['small'] += 1
            assert q==1 and D==P and mu==P/2
        elif m>=q:
            beta = full_rows(P,q,u,m,D)
            assert beta >= D/(D+r), (P,q,u,D,beta)
            assert mu <= 2*D/3-(1+2*r*r)/(6*(m+2*r)), (P,q,u,mu,D)
            if beta<1:
                counts['essential'] += 1
                if example is None:
                    example=(P,q,u,mu,D,beta)
            else:
                counts['full'] += 1
        else:
            counts['missing'] += 1
            assert m==q-1 and P <= q*r
            if m>=3:
                assert mu <= m*Q(1,2)+Q(1,2)+P*P/(6*q)
            elif m==2:
                assert P<2 and mu <= 1+(2*r+Q(1,2))/3
            else:
                assert mu <= Q(1,2)+3*r/4
    assert counts['essential'] and counts['missing'] and counts['small']
    print('PASS exact distinct parameter sets:',len(seen),'case counts:',counts)
    print('essential final row example (P,q,u,mu,D,beta):',tuple(map(str,example)))
    print('largest sampled nonintegral ratio:',max_ratio)


if __name__=='__main__':
    check()
