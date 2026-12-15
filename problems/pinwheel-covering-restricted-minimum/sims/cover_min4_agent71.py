"""Exact certificates for the four-type pinwheel covering bounds (Agent 71).
Only fractions, integer arithmetic, and finite enumeration; no scheduler oracle.
The analytic lift of each fold and the b,c,d cutoffs are in the manuscript.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import permutations
from functools import lru_cache

T3 = Q(13, 12)
T = Q(809, 720)
HOLES = {
    ((4,1),(5,1),(7,4)): '.ACBCACCBC',
    ((4,2),(5,2),(7,1)): '.AABCAABBAACBB',
    ((4,3),(5,1),(9,1)): '.AAABAAACAAABAAA',
    ((4,1),(6,1),(11,7)): '.ACCBACCCABCCCC',
    ((4,1),(6,4),(7,1)): '.ABBBABCBABBBABC',
    ((4,1),(7,5),(9,1)): '.ABBBABCBABBBABBCABBB',
    ((4,1),(7,5),(10,1)): '.ABBBABBCBABBBABB',
    ((5,3),(6,2),(8,1)): '.AAABCAAABBAACAB',
    ((5,1),(7,2),(9,5)): '.CACBCCABCCBC',
    ((5,2),(7,4),(9,1)): '.AABBBAABCBAABBBAABCBAABB',
    ((5,2),(7,4),(10,1)): '.AABBBAABCBAABBBAABC',
}

def ceil(x):
    return -(-x.numerator // x.denominator)

def dens(teams):
    return sum((Q(m,p) for p,m in teams), Q(0))

def transform(p, ops):
    for t in ops:
        p = ceil(p*t)
    return p

def params(teams):
    """None means a prefix already saturates the residual calendar."""
    ops, slope, error = [], Q(1), Q(0)
    for p,m in teams:
        q = transform(p, ops)
        if m >= q:
            return None
        t = 1-Q(m,q)
        ops.append(t)
        slope *= t
        error = error*t + 1-Q(1,t.denominator)
    return tuple(ops), slope, error

def merged(teams):
    acc = Counter()
    for p,m in teams:
        acc[p] += m
    return tuple(sorted(acc.items()))

@lru_cache(maxsize=16384)
def fold_test(teams):
    """Sufficient criterion; four-team theorem NEVER used as a premise."""
    teams = merged(teams)
    if any(m >= p for p,m in teams):
        return True
    if len(teams) <= 1:
        return False
    if len(teams) == 2 and dens(teams) >= 1:
        return True
    if len(teams) == 3 and dens(teams) >= T3:
        return True
    for i,(p,m) in enumerate(teams):
        t = 1-Q(m,p)
        rem = merged((ceil(q*t),k) for j,(q,k) in enumerate(teams) if i!=j)
        if fold_test(rem):
            return True
    return False

def verify_hole_word(teams, word, threshold):
    L = len(word)
    assert word.count('.') == 1 and set(word) <= set('.ABC')
    assert dens(teams) + Q(1,L) <= threshold
    for i,(p,m) in enumerate(teams):
        ch = chr(65+i)
        assert all(sum(word[(j+k)%L] == ch for k in range(p)) <= m for j in range(L))

def verify(minimum, threshold, bmax, words):
    # 1+(b-2)(b+13)/(12*b*(b-1)) decreases for b>=5.
    b = bmax+1
    assert b >= 5 and 1+Q(b-2,b-1)*(Q(1,12)+Q(13,12*b)) <= threshold
    seen = set()
    stats = Counter()
    for a in range(minimum,bmax+1):
        for b in range(a+1,bmax+1):
            for x in range(1,a):
                t = 1-Q(x,a)
                q = ceil(b*t)
                if Q(x,a)+T3*(t+(1-Q(1,t.denominator))/b) <= threshold:
                    continue
                for y in range(1,q):
                    pair = ((a,x),(b,y))
                    head = dens(pair)
                    if head >= 1:
                        continue
                    pp = params(pair)
                    assert pp is not None
                    _, s, e = pp
                    assert threshold > head+s, (pair,head+s)
                    cmax = ceil(e/(threshold-head-s))-1
                    stats['max_c'] = max(stats['max_c'],cmax)
                    for c in range(b+1,cmax+1):
                        for z in range(1,c):
                            ts = pair+((c,z),)
                            D = dens(ts)
                            if D >= T3 or any(dens(t) >= 1 for t in permutations(ts,2)):
                                continue
                            opts = [params(o) for o in permutations(ts)]
                            if None in opts:
                                continue
                            stats['prefix'] += 1
                            bounds = [ceil(e/(threshold-D-s))-1 for _,s,e in opts if D+s < threshold]
                            if not bounds:
                                assert ts in words, ('unbounded',ts)
                                verify_hole_word(ts,words[ts],threshold)
                                seen.add(ts)
                                continue
                            dmax = min(bounds)
                            stats['max_d'] = max(stats['max_d'],dmax)
                            if dmax > c:
                                stats['finite_prefixes'] += 1
                            for d in range(c+1,dmax+1):
                                w = ceil((threshold-D)*d)
                                assert w > 0
                                if w >= d:
                                    continue
                                stats['finite_cases'] += 1
                                assert fold_test(ts+((d,w),)), ('fold failure',ts,d,w)
    assert seen == set(words), (seen,set(words))
    stats['unbounded_prefixes'] = len(seen)
    return dict(sorted(stats.items()))

def check_barrier():
    ts=((4,3),(5,1),(9,1))
    # Direct finite-prefix enumeration, independent of the analytic barrier.
    words={''}
    for length in range(1,17):
        words={w+chr(65+i) for w in words for i,(p,m) in enumerate(ts)
               if w[-(p-1):].count(chr(65+i)) < m}
        if length==15:
            assert words
        if length==16:
            assert not words
    assert dens(ts)+Q(1,16)==T

if __name__ == '__main__':
    check_barrier()
    result=verify(4,T,23,HOLES)
    expected={'finite_cases':116673,'finite_prefixes':3408,'max_c':29,'max_d':84489,'prefix':4417,'unbounded_prefixes':11}
    assert result==expected,(result,expected)
    print('minimum four, four types:',result)
    print('barrier and all finite certificates PASS')
