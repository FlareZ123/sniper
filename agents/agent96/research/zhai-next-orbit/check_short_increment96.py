#!/usr/bin/env python3
"""Exact rational regression of the short-increment downset theorem.

Reconstructs the lexicographically selected least-cost representative of
almost every circle point; independently checks its downward closure, both
integer arms, the rank-mean estimate, and the fractional-cell budget.
This finite check is not the analytic proof for real parameters.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product


def representatives(P, q, u, theta):
    sections = defaultdict(list)
    total = D = Q(0)
    for n in range(q):
        anchors = {}
        s = n
        while s <= n + P:
            for b in range(s + 1):
                a = s - b
                z = (s*u+b*theta) % P
                key = (s-z,a,b,z)
                if z not in anchors or key < anchors[z]:
                    anchors[z] = key
            s += q
        xs = sorted(anchors)
        prefix, suffix = [], [None]*len(xs)
        for z in xs:
            key = anchors[z]
            prefix.append(min(prefix[-1],key) if prefix else key)
        for j in reversed(range(len(xs))):
            v,a,b,z = anchors[xs[j]]
            key = (v+P,a,b,z-P)
            suffix[j] = min(key,suffix[j+1]) if j+1<len(xs) else key
        for j,y in enumerate(xs):
            h = (xs[j+1] if j+1<len(xs) else xs[0]+P)-y
            # The last gap can cross the origin. Its active anchor remains
            # unchanged until the first anchor of the next lifted period.
            v,a,b,z = min(prefix[j],suffix[j+1]) if j+1<len(xs) else prefix[j]
            x = y-z
            assert x >= 0 and x+h <= P
            w = x+a+b
            assert w == y+v
            sections[a,b].append((x,x+h))
            total += h*w+h*h/2
            D = max(D,w+h)
    lengths = {}
    for ab, intervals in sections.items():
        end = Q(0)
        for l,h in sorted(intervals):
            assert l == end, (P,q,u,theta,ab,intervals)
            end = h
        lengths[ab] = end
    assert sum(lengths.values()) == P*q
    return lengths, total, D


def budget(l, r):
    return l*l/2-2*r*l/3-2*max(Q(0),l-r)/3


def check_cells(lengths, total, D, theta):
    cells = {}
    for (a,b), l in lengths.items():
        assert l > 0 and a+b+l <= D
        if a:
            assert l <= theta and lengths.get((a-1,b),0) >= l
        if b:
            assert lengths.get((a,b-1),0) >= l
        for k in range(int(l)+1):
            h = min(Q(1),l-k)
            if h > 0:
                cells[k,a,b] = h
                assert k*a == 0
    m = int(D)
    r = D-m
    J = total-2*D*sum(lengths.values())/3
    reconstructed = sum(l*(k+a+b)+l*l/2 for (k,a,b),l in cells.items())
    assert reconstructed == total
    # Verify both-arm rank bound at all slice breakpoints, by evaluating
    # within each interval where the occupied slice and rank cap are fixed.
    endpoints = sorted({Q(0),Q(1),r,*cells.values()})
    overlap = Q(0)
    for l,h in zip(endpoints,endpoints[1:]):
        rho = (l+h)/2
        M = int(D-rho) if D>=rho else -1
        S = [p for p,t in cells.items() if t>rho]
        A = sum(a>0 for k,a,b in S)
        B = sum(k>0 for k,a,b in S)
        assert all(sum(p)<=M for p in S)
        assert 3*sum(map(sum,S)) <= 2*M*len(S)+min(A,B)
        overlap += (h-l)*min(A,B)
    F = {p:budget(l,r) for p,l in cells.items()}
    assert all(-6*F[p] >= l*l for p,l in cells.items())
    assert J <= sum(F.values())+overlap/3
    A = sorted((l,p) for p,l in cells.items() if p[1]>0)[::-1]
    B = sorted((l,p) for p,l in cells.items() if p[0]>0)[::-1]
    used = set()
    paired_partial = 0
    assert overlap == sum(min(l,h) for (l,p),(h,z) in zip(A,B))
    for (l,p),(h,z) in zip(A,B):
        support = z if h==1 else (0,0,z[2])
        paired_partial += h<1
        assert support not in used and p not in used and support != p
        assert cells[support]==1
        assert -F[support]-F[p] >= min(l,h)/3
        used.update((p,support))
    assert any(p not in used and F[p]<0 for p in cells)
    assert J < 0
    Pq = sum(lengths.values())
    if paired_partial:
        assert -J >= Q(1,12)
    else:
        assert -J >= cells[0,0,0]**2/6
    return paired_partial


def main():
    seen = set()
    partial = count_pair = 0
    best = Q(0)
    for q,den,num,phase_den,phase_num,inc in product(
            range(1,5),range(1,4),range(1,13),range(1,5),range(4),
            (Q(0),Q(1,5),Q(1,2),Q(4,5),Q(1))):
        if phase_num>=phase_den:
            continue
        P = Q(num,den)
        u = P*Q(phase_num,phase_den)
        theta = inc % P
        key = (P,q,u,theta)
        if key in seen:
            continue
        seen.add(key)
        lengths,total,D = representatives(P,q,u,theta)
        mu = total/(P*q)
        assert D>0 and 3*mu<2*D
        best = max(best,mu/D)
        p = check_cells(lengths,total,D,theta)
        partial += bool(p)
        count_pair += p
    assert partial>0
    print('PASS exact distinct parameters:',len(seen))
    print('cases with paired fractional forward cell:',partial,'pairs:',count_pair)
    print('largest sampled ratio:',best)


if __name__=='__main__':
    main()
