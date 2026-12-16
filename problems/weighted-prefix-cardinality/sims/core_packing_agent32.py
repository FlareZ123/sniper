"""Deterministic finite checks of Agent32 core packing (not the general proof)."""
from collections import Counter, defaultdict
from itertools import combinations
import random


def ud(words):
    C = set(words)
    Q = {w[k:] for w in C for k in range(1, len(w)) if w[:k] in C}
    seen = set()
    while Q:
        s = Q.pop()
        if s in C:
            return False
        if s in seen:
            continue
        seen.add(s)
        Q.update(s[k:] for k in range(1, len(s)) if s[:k] in C)
        Q.update(w[len(s):] for w in C if len(w) > len(s) and w.startswith(s))
    return True


def gaps(w):
    return tuple(map(len, w.strip('b').split('a')[1:-1]))


def profile(words):
    return Counter((w.count('a'), w.count('b')) for w in words)


def construct(C):
    one, = [w for w in C if w.count('a') == 1]
    p = len(one) - len(one.lstrip('b'))
    q = len(one) - len(one.rstrip('b'))
    D2 = [w for w in C if w.count('a') == 2]
    D3 = [w for w in C if w.count('a') == 3]
    if D2 and D3 and q == 0:
        return construct([w[::-1] for w in C])
    assert not (D2 and D3) or p == 0
    t = p + q
    P = ['b', 'a' + 'b'*t]
    caps = {}
    for w in D2:
        s, = gaps(w)
        d = w.count('b') - s
        assert 0 <= s < t and s not in caps
        caps[s] = d
        P.append('a' + 'b'*s + 'a' + 'b'*d)
    groups = defaultdict(list)
    for w in D3:
        x,y = gaps(w)
        s = x if x < t else y
        assert 0 <= s < t
        groups[s].append(w.count('b'))
    for s,Bs in groups.items():
        for k,B in enumerate(sorted(Bs)):
            assert k <= B-s and (s not in caps or k < caps[s])
            P.append('a' + 'b'*s + 'a' + 'b'*k + 'a' + 'b'*(B-s-k))
    assert len(set(P)) == len(P) == len(C)
    assert not any(v.startswith(w) for w in P for v in P if v != w)
    assert profile(C) == profile(P)
    return P


def candidates(t, rs, bmax=6):
    for r in rs:
        for B in range(bmax+1):
            for I in combinations(range(r+B),r):
                I = set(I)
                w = ''.join('a' if k in I else 'b' for k in range(r+B))
                if any(s<t for s in gaps(w)):
                    yield w


def run():
    rng = random.Random(32331206)
    N = 0
    for t in range(1,6):
        for p in range(t+1):
            for rs in [(2,), (3,), (2,3)]:
                if len(rs)==2 and p not in (0,t):
                    continue
                pool = list(candidates(t,rs))
                for _ in range(40):
                    rng.shuffle(pool)
                    C = ['b','b'*p+'a'+'b'*(t-p)]
                    for w in pool[:100]:
                        if ud(C+[w]):
                            C.append(w)
                    construct(C)
                    N += 1
    construct(['b','a'])
    print(f'PASS {N+1} UD code samples; literal prefix and Parikh tests')


if __name__ == '__main__':
    run()
