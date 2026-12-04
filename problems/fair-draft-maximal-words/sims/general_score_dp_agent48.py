#!/usr/bin/env python3
"""Exact worst EFhX defect for a fixed rational scoring vector.

No numerical solver, Borda recurrence, or author program is imported. The DP
uses the three-chain normal form proved in scoring-and-margin-agent48.md.
Run with --self-test for independent exhaustive ranking diagnostics.
"""
from fractions import Fraction
from itertools import permutations, product
from math import lcm
import argparse
import json


def max_defect(word, observer, target, scores, h=1, witness=False):
    """Return exact Fraction defect, optionally with a realizing ranking.

    Ranking is a list of zero-based turn/good indices, best first. Target-empty
    cases return max(-own value), although such comparisons are EFX-vacuous.
    """
    if observer == target or h < 0 or int(h) != h:
        raise ValueError("Distinct observer/target and integer h>=0 required")
    scores = tuple(map(Fraction, scores))
    m = len(word)
    if len(scores) != m or any(scores[t] <= scores[t+1] for t in range(m-1)):
        raise ValueError("Require one strictly decreasing score per good")
    if scores and scores[-1] < 0:
        raise ValueError("Require nonnegative scores")
    P = [t for t,x in enumerate(word) if x == observer]
    Q = [t for t,x in enumerate(word) if x == target]
    R = [t for t,x in enumerate(word) if x not in (observer,target)]
    A,B,C = len(P),len(Q),len(R)
    q_need = [sum(p < q for p in P) for q in Q]
    r_need = [sum(p < r for p in P) for r in R]
    denominator = 1
    for s in scores:
        denominator = lcm(denominator,s.denominator)
    scaled = [int(s*denominator) for s in scores]
    retained = max(B-h,0)
    values = {(0,0,0): 0}
    previous = {} if witness else None
    for c in range(C+1):
        for a in range(A+1):
            for b in range(B+1):
                state = (a,b,c)
                if state not in values:
                    continue
                k = a+b+c
                if k == m:
                    continue
                moves = []
                if a < A:
                    moves.append(((a+1,b,c),-scaled[k],P[a]))
                if b < B and a >= q_need[b]:
                    moves.append(((a,b+1,c),scaled[k] if b < retained else 0,Q[b]))
                if c < C and a >= r_need[c]:
                    moves.append(((a,b,c+1),0,R[c]))
                for nxt,increment,good in moves:
                    candidate = values[state]+increment
                    if nxt not in values or candidate > values[nxt]:
                        values[nxt] = candidate
                        if witness:
                            previous[nxt] = (state,good)
    terminal = (A,B,C)
    result = Fraction(values[terminal],denominator)
    if not witness:
        return result
    ranking = []
    state = terminal
    while state != (0,0,0):
        state,good = previous[state]
        ranking.append(good)
    ranking.reverse()
    return result,ranking


def brute_all_h(word,scores):
    """Directly optimize ALL observer-admissible rankings, without sorting."""
    m = len(word)
    P = [t for t,x in enumerate(word) if x == 0]
    Q = [t for t,x in enumerate(word) if x == 1]
    best = [None]*(len(Q)+2)
    ranking_count = 0
    for order in permutations(range(m)):
        rank = [0]*m
        for r,t in enumerate(order):
            rank[t] = r
        if any(rank[p] > rank[t] for p in P for t in range(p+1,m)):
            continue
        ranking_count += 1
        own = sum(scores[rank[p]] for p in P)
        target = sorted((scores[rank[q]] for q in Q),reverse=True)
        for h in range(len(Q)+2):
            defect = sum(target[:max(len(Q)-h,0)])-own
            if best[h] is None or defect > best[h]:
                best[h] = defect
    return best,ranking_count


def self_test(max_m=6):
    cases = rankings = witnesses = shift_checks = 0
    words = 0
    for m in range(max_m+1):
        vectors = [tuple(Fraction(m-t) for t in range(m)),
                   tuple(Fraction(m-t-1) for t in range(m)),
                   tuple(Fraction((m-t)**2) for t in range(m)),
                   tuple(Fraction(1,t+1)-Fraction(1,m) for t in range(m))]
        # Empty vector is generated four times intentionally to test each path.
        for w in product(range(3),repeat=m):
            words += 1
            for scores in vectors:
                direct,count = brute_all_h(w,scores)
                rankings += count
                for h,expected in enumerate(direct):
                    got,order = max_defect(w,0,1,scores,h,witness=True)
                    assert got == expected,(w,scores,h,got,expected)
                    rank = [0]*m
                    for r,t in enumerate(order):
                        rank[t]=r
                    assert sorted(order)==list(range(m))
                    assert all(rank[p] < rank[t] for p,x in enumerate(w) if x==0
                               for t in range(p+1,m))
                    own = sum(scores[rank[p]] for p,x in enumerate(w) if x==0)
                    target = sorted((scores[rank[q]] for q,x in enumerate(w) if x==1),reverse=True)
                    assert sum(target[:max(len(target)-h,0)])-own == got
                    cases += 1
                    witnesses += 1
                    shifted = tuple(s+Fraction(3,2) for s in scores)
                    shift_expected = got+Fraction(3,2)*(max(w.count(1)-h,0)-w.count(0))
                    assert max_defect(w,0,1,shifted,h)==shift_expected
                    shift_checks += 1
    # Material zero-boundary exception: unbalanced n=2 word 1222.
    exception = (0,1,1,1)
    for i,j in [(0,1),(1,0)]:
        assert max_defect(exception,i,j,(3,2,1,0),1) <= 0
    report = {"max_m":max_m,"three_letter_words":words,
              "score_word_h_cases":cases,"observer_rankings_inspected":rankings,
              "realizing_witnesses_checked":witnesses,"translation_checks":shift_checks,
              "zero_boundary_unbalanced_n2":"1222 with scores 3,2,1,0 PASS"}
    print(json.dumps(report,indent=2,sort_keys=True))


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--self-test",action="store_true")
    parser.add_argument("--max-m",type=int,default=6)
    args = parser.parse_args()
    if args.self_test:
        self_test(args.max_m)
    else:
        parser.error("Import max_defect, or run --self-test")
