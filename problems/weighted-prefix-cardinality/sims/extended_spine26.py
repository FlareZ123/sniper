#!/usr/bin/env python3
"""Exact constructor and reproducible diagnostic for literal-window spine packing."""
from collections import defaultdict, Counter
from itertools import combinations
import random


def ud(code):
    """Sardinas-Patterson, with nonempty residuals."""
    code = set(code)
    todo = [y[len(x):] for x in code for y in code if x != y and y.startswith(x)]
    seen = set()
    while todo:
        t = todo.pop()
        if t in code:
            return False
        if t in seen:
            continue
        seen.add(t)
        for w in code:
            if w.startswith(t):
                todo.append(w[len(t):])
            if t.startswith(w):
                todo.append(t[len(w):])
    return True


def prefix_free(code):
    code = sorted(code)
    return all(not y.startswith(x) for x, y in zip(code, code[1:]))


def spine(K, B):
    return {'a'*i+'b' for i in range(1, K)} | {'b'*i+'a' for i in range(1, B+1)}


def split(w, S, H):
    U = []
    v = w
    hole = 'b'*H
    while not v.startswith(hole):
        token = next((s for s in S if v.startswith(s)), None)
        if token is None:
            raise ValueError('not an admissible UD extension')
        U.append(token)
        v = v[len(token):]
    end = v.rfind(hole) + H
    return v[:end], tuple(reversed(U)), tuple(v[end:])


def pre(x, y):
    return len(x) <= len(y) and y[:len(x)] == x


def pack(rows, first=None):
    """Rows: (source, reversed left-token list, literal right-bit list)."""
    if len(rows) == 1 and first is None:
        w, L, R = rows[0]
        return {w: ''.join(L+R)}
    if not rows:
        return {}
    if first is None:
        first = 1 if all(row[1] for row in rows) else 2
    assert first in (1, 2) and all(row[first] for row in rows)
    groups = defaultdict(list)
    for row in rows:
        w, L, R = row
        key = row[first][0]
        groups[key].append((w, L[1:], R) if first == 1 else (w, L, R[1:]))
    out = {}
    for key, sub in groups.items():
        out.update((w, key+t) for w,t in pack(sub).items())
    return out


def constructor(D, K, B, reverse_tags=False):
    """Return exact replacement or None if branch-stop condition is unavailable."""
    S = spine(K,B)
    H = B+1
    assert S <= D and all(len(w) <= K and 'b' in w for w in D)
    slices = defaultdict(list)
    for w in D-S:
        c,L,R = split(w,S,H)
        if reverse_tags:
            c = c[::-1]
        assert c.startswith('b'*H) and c.endswith('b'*H)
        assert 'b'*H not in ''.join(R)
        slices[c].append((w,L,R))
    for rows in slices.values():
        for (_,L,R), (_,L2,R2) in combinations(rows,2):
            assert not ((pre(L,L2) or pre(L2,L)) and (pre(R,R2) or pre(R2,R)))
    out = {s:s for s in S}
    for c,rows in slices.items():
        next_bits = {d[len(c)] for d in slices if len(d)>len(c) and d.startswith(c)}
        if len(next_bits) > 1:
            return None
        first = None
        if next_bits:
            stop = 'b' if 'a' in next_bits else 'a'
            first = next((j for j in (1,2) if all(row[j] and row[j][0][0] == stop for row in rows)),None)
            if first is None:
                return None
        out.update((w,c+t) for w,t in pack(rows,first).items())
    P = set(out.values())
    assert len(P) == len(D)
    assert prefix_free(P|{'a'*K})
    assert all(Counter(w) == Counter(p) for w,p in out.items())
    return out


def main():
    rng = random.Random(261218)
    stats = Counter()
    witness = {}
    for trial in range(3000):
        B = rng.choice([2,3,4]); H = B+1
        K = rng.randrange(2*H+3,4*H+11)
        S = spine(K,B)
        D = set(S)
        for _ in range(rng.randrange(1,9)):
            # generate both repeated-window cores and crossing-token windows
            tags = rng.choice([
                ['b'*H + 'a' + 'b'*H, 'b'*H+'a'+'b'*(H+1)],
                ['b'*(H+2), 'b'*H+'aa'+'b'*H],
                ['b'*H, 'b'*H+'ab'+'b'*H],
                ['b'*H+'aab'+'b'*H, 'b'*H+'aba'+'b'*H],
            ])
            c = rng.choice(tags)
            L = ''.join(rng.choices(sorted(S),k=rng.randrange(3)))
            R = rng.choice(['','a','ab','aa','aba','aab','abb','abba'])
            w = L+c+R
            if len(w)<=K and w not in D and ud(D|{w}):
                D.add(w)
        if D == S:
            continue
        stats['nontrivial_UD'] += 1
        parts = [split(w,S,H) for w in D-S]
        repeated = any(c.count('b')>H for c,_,_ in parts)
        beyond = any('b'*H in (c[H:]+''.join(R)) for c,_,R in parts)
        aruns = lambda c: sum(a=='a' and (i==0 or c[i-1]=='b') for i,a in enumerate(c))
        equal_runs = len({aruns(c) for c,_,_ in parts})==1
        equal_windows = len({sum(c[i:i+H]=='b'*H for i in range(len(c)-H+1)) for c,_,_ in parts})==1
        tags = {c for c,_,_ in parts}
        nested = not prefix_free(tags)
        p = constructor(D,K,B)
        rev = constructor(D,K,B,True)
        if equal_windows:
            assert p is not None
        if equal_runs and all(R for _,_,R in parts):
            assert p is not None
        if p is not None:
            stats['forward_success']+=1
            if beyond:
                stats['beyond_first_hole']+=1
            if nested:
                stats['nested_success']+=1
            if equal_windows and beyond:
                stats['equal_window_beyond']+=1
            if not prefix_free(D) and repeated and beyond and equal_windows and len(D-S)>=2:
                witness.setdefault('equal_window', (K,B,sorted(D-S),{w:p[w] for w in D-S}))
            if nested and equal_runs and all(R for _,_,R in parts) and not prefix_free(D):
                witness.setdefault('nested_runs', (K,B,sorted(D-S),{w:p[w] for w in D-S}))
        elif rev is not None:
            stats['reverse_only_success']+=1
        else:
            stats['neither_direction']+=1
    print(dict(stats)); print(witness)


if __name__ == '__main__':
    main()
