#!/usr/bin/env python3
"""Diagnostics for second-stage covered-gap rank reductions (Agent 26)."""
from collections import Counter, defaultdict
import random
from extended_spine26 import ud, prefix_free
from gap_swap26 import gaps, words, sp_tuple, stock


def covered_profile(C, S):
    M = defaultdict(set)
    gg = [gaps(w, S) for w in C-S]
    for p in gg:
        if len(p) == 1:
            t,r = p[0]; M[t].add(r)
    def covered(t,r): return any(r.startswith(m) for m in M[t])
    def incomparable(t,r):
        return all(not(r.startswith(m) or m.startswith(r)) for m in M[t])
    res = []
    for p in gg:
        if len(p)<2: continue
        cv = [covered(t,r) for t,r in p]
        last_inc = incomparable(*p[-1])
        res.append((len(p), sum(not x for x in cv), not cv[0], last_inc,
                    cv[-1] or last_inc))
    return res


def lift(D):
    images = {'A':'ha','B':'hba','C':'hbb'}
    return {'a','b'} | {''.join(images[c] for c in w) for w in D}


def expanded(C, free_limit):
    S={'a','b'}; E=set()
    for w in C-S:
        p=gaps(w,S); t,g=p[-1]
        for x in words(S,free_limit):
            q=p[:-1]+((t,g+x),)
            assert q not in E
            E.add(q)
    return E


def witness(r,s):
    D={'A','A'*r+'B'*s+'A'*r,'B'+'A'*(2*r)+'B'*(s-1)}
    C=lift(D)
    assert ud(D) and ud(C) and not prefix_free(C)
    rows=covered_profile(C,{'a','b'})
    assert {row[1] for row in rows}=={s}
    assert all(row[4] for row in rows)
    assert not all(row[2] for row in rows) and not all(row[3] for row in rows)
    return C


def main():
    rng=random.Random(262752); stats=Counter(); ex=None
    for trial in range(1200):
        kind=trial%3
        R=rng.randrange(2,8) if kind==2 else None
        D={'A'}
        for _ in range(rng.randrange(8,22)):
            rank=R if R is not None else rng.randrange(1,5)
            w='A'*rng.randrange(4)
            for i in range(rank):
                w += rng.choice('BC')+'A'*rng.randrange(4)
            if kind==0: w=w.lstrip('A')
            if kind==1: w=w.rstrip('A')
            if len(w)<=1 or w in D:continue
            if ud(D|{w}):D.add(w)
        C=lift(D)
        assert ud(C)
        rows=covered_profile(C,{'a','b'})
        assert all(row[4] for row in rows)
        assert all(row[1]>=1 for row in rows)
        if kind==0: assert all(row[2] and row[1]<=4 for row in rows)
        elif kind==1: assert all(row[3] and row[1]<=4 for row in rows)
        else: assert all(row[1]==R for row in rows)
        stats['cases']+=1
        if any(row[0]>4 for row in rows):stats['raw_rank_gt4']+=1
        if not prefix_free(C):stats['nonprefix']+=1
        if rows and not all(row[2] for row in rows) and not all(row[3] for row in rows):
            stats['neither_second_orientation']+=1
            if ex is None:ex=sorted(D)
        if trial<100:
            E=expanded(C,1);assert sp_tuple(E);stats['expanded_SP']+=1
        if trial<500:
            stock(C,'abh',12);stats['stock_replays']+=1
    for r in [1,2,4,8,16,32,64]:
        for s in [2,3,7,10]:
            C=witness(r,s); stats['unbounded_uniform_witnesses']+=1
    print(dict(stats));print('neither orientation witness',ex)

if __name__=='__main__':main()
