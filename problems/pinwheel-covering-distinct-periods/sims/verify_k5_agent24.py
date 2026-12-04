#!/usr/bin/env python3
"""Exact certificate for the distinct-period pinwheel-covering thresholds k=3,5.

Only Python's standard library; no floating point, external solver, or data.
Each successful test is a constructive balanced reservation/folding rule or
an explicitly checked periodic word. See the accompanying manuscript.
"""
from fractions import Fraction as Q
from itertools import combinations, permutations
from math import ceil
from functools import lru_cache

T3, T5 = Q(13, 12), Q(869, 720)


def density(teams):
    return sum((Q(x, p) for p, x in teams), Q(0))


def sufficient(teams):
    """Some subset of at most three distinct compressed periods suffices."""
    byp = {}
    for p, x in teams:
        byp[p] = byp.get(p, 0) + x
    ds = sorted((Q(x, p) for p, x in byp.items()), reverse=True)
    return ((len(ds) >= 1 and ds[0] >= 1)
            or (len(ds) >= 2 and sum(ds[:2]) >= 1)
            or (len(ds) >= 3 and sum(ds[:3]) >= T3))


def fold_part(teams, order):
    """None means solved by one team; otherwise return R,E,remaining teams."""
    m = list(teams)
    R, E = Q(1), Q(0)
    for i in order:
        a, x = m[i]
        if x >= a:
            return None
        u = Q(a-x, a)
        R, E = R*u, E*u+1
        for j, (b, y) in enumerate(m):
            if j != i and b > 0:
                h = (b*(a-x)+a-1)//a
                if y >= h:
                    return None
                m[j] = (h, y)
        m[i] = (0, 0)
    return R, E, tuple((p, x) for p, x in m if p > 0)


def full_bound(teams, T, H):
    """Best all-prefix-fold cutoff, with residual threshold H; None = no bound."""
    S = density(teams)
    vals = []
    for order in permutations(range(len(teams))):
        data = fold_part(teams, order)
        if data is None:
            return Q(0)
        R, E, rem = data
        assert not rem
        D = T-S-H*R
        if D > 0:
            vals.append(H*E/D)
    return min(vals) if vals else None


def periodic_kernel(teams, word, T):
    """A cyclic word with exactly one residual R, and all team windows valid."""
    L = len(word)
    assert word.count('R') == 1
    assert set(word) <= set('ABCD'[:len(teams)]+'R')
    for ch, (p, x) in zip('ABCD', teams):
        for i in range(L):
            assert sum(word[(i+j) % L] == ch for j in range(p)) <= x
    assert density(teams)+Q(1,L) <= T


def verify_three():
    # Prove the arity-three base without relying on the source proof.
    kernels = {
        ((2,1),(3,1)): 'RABA',
        ((3,2),(4,1)): 'RAABAA',
        ((3,1),(5,3)): 'RBABBAB',
        ((4,1),(7,5)): 'RBABBBABB',
        ((5,2),(7,4)): 'RBABABBAB',
    }
    exceptional, cases, cutrows = set(), 0, 0
    maxbound = Q(0)
    for b in range(3,12):
        for a in range(2,b):
            for x in range(1,a):
                for y in range(1,b):
                    teams = ((a,x),(b,y))
                    S = density(teams)
                    if S >= 1:
                        continue
                    B = full_bound(teams,T3,Q(1))
                    if B is None:
                        exceptional.add(teams)
                        periodic_kernel(teams,kernels[teams],T3)
                        continue
                    if B <= b+1:
                        continue
                    cutrows += 1
                    maxbound = max(maxbound,B)
                    for c in range(b+1,ceil(B)):
                        z = max(1,ceil(c*(T3-S)))
                        if z >= c:
                            continue
                        cases += 1
                        inst = teams+((c,z),)
                        # One fold, then at most two teams: no use of T3.
                        ok = False
                        for i in range(3):
                            data = fold_part(inst,(i,))
                            if data is None or density(data[2]) >= 1:
                                ok = True
                                break
                        assert ok, inst
    assert exceptional == set(kernels)
    assert (cutrows,maxbound,cases) == (644,Q(294),10753)
    print('k=3:',cutrows,'finite prefixes,',cases,'finite cases,',len(exceptional),'kernels PASS')


def four_bound(teams):
    """Cutoff for fifth period using 2,3,4 folds of a four-team prefix."""
    S = density(teams)
    if sufficient(teams):
        return Q(0)
    vals = []
    for L in range(2,5):
        for order in permutations(range(4),L):
            data = fold_part(teams,order)
            if data is None:
                return Q(0)
            R,E,rem = data
            if sufficient(rem):
                return Q(0)
            B = density(rem)
            H = T3 if len(set(p for p,x in rem)) == 2 else Q(1)
            q = H-B
            if q <= 0:
                return Q(0)
            D = T5-S-q*R
            if D > 0:
                vals.append(q*E/D)
    return min(vals) if vals else None


@lru_cache(None)
def can_fold(teams):
    """Finite existential search for a sufficient <=3-team terminal."""
    if sufficient(teams):
        return True
    if len(teams) <= 1:
        return False
    for i in range(len(teams)):
        data = fold_part(teams,(i,))
        if data is None or can_fold(tuple(sorted(data[2]))):
            return True
    return False


def verify_five():
    # b>=25 is covered analytically by the two-fold estimate.
    assert Q(1,25)+2*T3/26 <= T5-T3
    pairs = 0
    maxpair = Q(0)
    for b in range(3,25):
        for a in range(2,b):
            for x in range(1,a):
                for y in range(1,b):
                    teams=((a,x),(b,y))
                    if density(teams)>=1:
                        continue
                    pairs += 1
                    B=full_bound(teams,T5,T3)
                    assert B is not None and B<=17, teams
                    maxpair=max(maxpair,B)
    print('k=5 pairs:',pairs,'max cutoff',maxpair,'PASS')
    assert maxpair==Q(62100,3827)

    triples, ext, four, solved, rows, exceptional, cases = 0,0,0,0,0,0,0
    maxtriple,maxfour = Q(0),Q(0)
    for a,b,c in combinations(range(2,17),3):
        for x in range(1,a):
            for y in range(1,b):
                A,B=Q(x,a),Q(y,b)
                if A+B>=1:
                    continue
                for z in range(1,c):
                    C=Q(z,c)
                    if A+C>=1 or B+C>=1 or A+B+C>=T3:
                        continue
                    teams=((a,x),(b,y),(c,z))
                    triples+=1
                    bound=full_bound(teams,T5,Q(1))
                    assert bound is not None and bound<=36, teams
                    maxtriple=max(maxtriple,bound)
                    for d in range(c+1,ceil(bound)):
                        ext+=1
                        for w in range(1,d):
                            four+=1
                            prefix=teams+((d,w),)
                            E=four_bound(prefix)
                            if E is None:
                                assert prefix==((2,1),(3,1),(5,1),(9,1)),prefix
                                periodic_kernel(prefix,'RABACABADABACABA',T5)
                                exceptional+=1
                                continue
                            if E==0:
                                solved+=1
                            if E<=d+1:
                                continue
                            rows+=1
                            maxfour=max(maxfour,E)
                            S=density(prefix)
                            for e in range(d+1,ceil(E)):
                                m=max(1,ceil(e*(T5-S)))
                                if m>=e:
                                    continue
                                cases+=1
                                inst=prefix+((e,m),)
                                assert can_fold(inst),inst
    assert exceptional==1
    assert maxtriple==36
    assert maxfour==Q(4200,101)
    print('k=5 triples:',triples,'extensions',ext,'max cutoff',maxtriple)
    print('k=5 four prefixes:',four,'solved without fifth',solved,
          'bounded exceptional rows',rows,'max fifth cutoff',maxfour)
    print('k=5 finite cases:',cases,'unbounded kernel',exceptional,'PASS')


if __name__=='__main__':
    verify_three()
    verify_five()
    print('ALL EXACT CHECKS PASS')
