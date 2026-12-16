#!/usr/bin/env python3
"""Independent, standard-library coverage check for the finite Testart k=6 search.

Profiles are generated forward from the integer inequalities, not by using
C++ profile totals as a completeness certificate. Optional CSV checking
reconstructs the exact rank-word set and also covers every location of a
singleton tail rank (not only the largest prefix rank).
"""
import argparse
from bisect import bisect_left
from collections import Counter, defaultdict
import csv
from itertools import product
import re

K = 6
TARGET = 46


def require(ok, message):
    if not ok:
        raise ValueError(message)


def distributions(total, allowed):
    """All nonnegative compositions with prescribed zero coordinates."""
    if len(allowed) == 1:
        if allowed[0] or total == 0:
            yield (total,)
        return
    for a in range(total + 1 if allowed[0] else 1):
        for rest in distributions(total - a, allowed[1:]):
            yield (a,) + rest


def structural_profiles():
    # A92, alternating-block-upper-agent92.md, equations (1)--(3).
    # B=0 gives n<=3K-2<TARGET. Each positive block has 2<=t<=K.
    found = []
    for B in range(1, 2 * K - 2):
        for o in product((0, 1), repeat=B - 1):
            O = sum(o)
            Smax = 2 * (K - 1) - 2 * B + O
            for S in range(Smax + 1):
                E = Smax - S
                for g in distributions(S, (True,) + tuple(not x for x in o) + (True,)):
                    # RHS of the *unrelaxed* inequality at each block.
                    R = tuple(2 * (K + j + 1 - B) + sum(o[j:]) - sum(g[j+1:])
                              for j in range(B))
                    def extend(t):
                        j = len(t)
                        if j == B:
                            n = 2 * sum(t) - O + S + K
                            if n > TARGET:
                                found.append((B, o, t, E, g, n))
                            return
                        # Enforce incoming coupling immediately, and use the
                        # minimal next block size 2 for the outgoing bound.
                        hi = min(K, (R[j] - (o[j] if j < B-1 else 0)) // 2)
                        if j and o[j-1]:
                            hi = min(hi, R[j-1] - 2*t[-1] + 1)
                        for a in range(2, hi + 1):
                            if 2*(sum(t)+a+K*(B-j-1))-O+S+K > TARGET:
                                extend(t + (a,))
                    extend(())
    # IDs are only a transport convention: C++ uses little-endian mask,
    # then backwards size order, E, and lexicographic gap order.
    found.sort(key=lambda p: (p[0], sum(x << j for j,x in enumerate(p[1])),
                              p[2][::-1], p[3], p[4]))
    return found


def pattern(p):
    B,o,t,E,g,n = p
    descent = set()
    end = 0
    for j in range(B):
        start = end + g[j] - (o[j-1] if j else 0)
        descent.update(start+2*h for h in range(1,t[j]))
        end = start+2*t[j]
    L = end + g[-1]
    require(L == n-K, 'incorrect reconstructed prefix length')
    A = tuple(i-sum(z<=i for z in descent) for i in range(L))
    # A descent destination and the following high each obey the local
    # nonincrease condition against the vertex two places earlier.
    links = descent | {i+1 for i in descent}
    return L,A,descent,links


def cases(p, all_tail_ranks):
    L,A,_,_ = pattern(p)
    E = p[3]
    D = A[-1]+2-K
    require(L == 2*D+E, 'multiplicity accounting mismatch')
    if E == 0:
        yield 'E0', D, -1, [2]*D
    elif E == 1:
        for r in range(D):
            c = [2]*D
            c[r] = 3
            yield f'E1-triple-{r}',D,-1,c
        for r in range(D+1) if all_tail_ranks else (D,):
            c = [2]*(D+1)
            c[r] = 1
            yield 'E1-tail',D+1,r,c
    else:
        raise ValueError('unexpected E>=2 profile')


def rank_words(p, counts):
    L,A,descent,links = pattern(p)
    d = len(counts)
    word = [0]*L
    desc = tuple(i in descent for i in range(L))
    linked = tuple(i in links for i in range(L))
    cap = tuple((1 << (min(d-1,a)+1))-1 for a in A)
    def dfs(i, avail, tails):
        if i == L:
            yield tuple(word)
            return
        opts = avail & cap[i]
        if i:
            prev = word[i-1]
            opts &= ((1<<prev)-1) if desc[i] else ~((1<<(prev+1))-1)
        if linked[i]:
            opts &= (1<<(word[i-2]+1))-1
        while opts:
            bit = opts & -opts
            opts ^= bit
            x = bit.bit_length()-1
            # Negated-rank patience sorting; reject a decreasing subsequence
            # of length K entirely inside the prefix.
            q = bisect_left(tails,-x)
            if q == K-1:
                continue
            newtails = tails[:q]+(-x,)+tails[q+1:]
            word[i] = x
            counts[x] -= 1
            yield from dfs(i+1, avail if counts[x] else avail^bit, newtails)
            counts[x] += 1
    yield from dfs(0,(1<<d)-1,())


def pair_witness(word,d,protected,A):
    cap = [x+K-1-int(protected>=0) for x in range(d)]
    a = 0
    for i,x in enumerate(word):
        if i and word[i-1]<x:
            a += 1
        cap[x] = min(cap[x],a)
    for x in range(d-2,-1,-1):
        cap[x] = min(cap[x],cap[x+1]-1)
    require(a==A,'inconsistent prefix ascent count')
    for i in range(d):
        if i == protected:
            continue
        for j in range(i+1,d):
            if j == protected:
                continue
            a = 0
            prev = -1
            for x in word:
                if x==i or x==j:
                    continue
                if prev>=0 and prev<x:
                    a+=1
                prev=x
                if a < cap[x]-int(i<x)-int(j<x):
                    break
            else:
                if prev>=0 and a>=A-2:
                    return i,j
    return None


def read_summary(path, profiles):
    pat = re.compile(r'profile=(\d+) B=(\d+) E=(\d+) n=(\d+) leaves=(\d+) pair_witnesses=(\d+) nodes=(\d+)')
    rows = {}
    with open(path,encoding='utf-8') as f:
        for line in f:
            m = pat.fullmatch(line.strip())
            if m:
                i,B,E,n,leaves,witnessed,nodes = map(int,m.groups())
                require(i not in rows,'duplicate profile ID')
                require(1<=i<=len(profiles),f'unknown profile {i}')
                p = profiles[i-1]
                require((B,E,n)==(p[0],p[3],p[5]),f'profile {i}: structural mismatch')
                require(leaves==witnessed and nodes>=leaves,f'profile {i}: inconsistent counters')
                rows[i] = leaves
    require(set(rows)==set(range(1,len(profiles)+1)),'missing profile rows')
    return rows


def read_words(path):
    words = defaultdict(set)
    with open(path,newline='',encoding='utf-8') as f:
        for row in csv.reader(f):
            require(len(row)==8,'invalid certificate CSV row')
            p,tag,d,protected,A,i,j,w = row
            key = int(p),tag,int(d),int(protected)
            word = tuple(map(int,w.split()))
            require(word not in words[key],f'duplicate certificate: {key}')
            words[key].add(word)
    return words


def audit(profiles, summary=None, cert=None):
    expected = read_summary(summary,profiles) if summary else None
    emitted = read_words(cert) if cert else None
    ordinary = extra = 0
    gaps = []
    for pid,p in enumerate(profiles,1):
        A=pattern(p)[1][-1]
        count=0
        for tag,d,r,counts in cases(p,True):
            key=pid,tag,d,r
            additional=tag=='E1-tail' and r!=d-1
            seen=set()
            for w in rank_words(p,counts):
                if pair_witness(w,d,r,A) is None:
                    gaps.append((key,w))
                    print('NO PAIR WITNESS',key,w,flush=True)
                    return ordinary,extra,gaps
                if additional:
                    extra+=1
                else:
                    seen.add(w)
            if not additional:
                if emitted is not None:
                    require(seen==emitted.pop(key,set()),f'exact rank-word coverage mismatch: {key}')
                count+=len(seen)
        if expected is not None:
            require(count==expected[pid],f'profile {pid}: leaf count mismatch: {count} vs {expected[pid]}')
        ordinary+=count
        print(f'independent profile {pid}: {count} original leaves; cumulative additional {extra}',flush=True)
    require(emitted is None or not emitted,'unexpected certificate case(s)')
    return ordinary,extra,gaps


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('summary',nargs='?')
    parser.add_argument('certificate',nargs='?')
    parser.add_argument('--profiles-only',action='store_true')
    args=parser.parse_args()
    profiles=structural_profiles()
    require(all(p[3]<=1 for p in profiles),'a profile with E>=2 exceeds 46')
    print(f'independent structural enumeration: {len(profiles)} profiles; no E>=2',flush=True)
    if args.profiles_only:
        if args.summary:
            read_summary(args.summary,profiles)
        return
    ordinary,extra,gaps=audit(profiles,args.summary,args.certificate)
    require(not gaps,'pair-deletion coverage gap (not necessarily an actual counterexample)')
    print(f'PASS: {ordinary} original rank words and {extra} additional protected-rank words')

if __name__=='__main__':
    main()
