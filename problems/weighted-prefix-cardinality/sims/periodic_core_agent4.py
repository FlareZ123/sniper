#!/usr/bin/env python3
"""Exact constructor and deterministic diagnostics for periodic-core packing.
Pure stdlib. Every test uses literal Sardinas-Patterson on the original code.
Sampling is diagnostic only; the mathematical proof is in the manuscript.
"""
from collections import Counter, defaultdict
from itertools import combinations
import random


def ud(code):
    code = tuple(code)
    if len(set(code)) != len(code) or any(not w for w in code):
        return False
    residual = {v[len(u):] for u in code for v in code if u != v and v.startswith(u)}
    seen = set()
    while residual:
        t = residual.pop()
        if not t:
            return False
        if t in seen:
            continue
        seen.add(t)
        for w in code:
            if w.startswith(t):
                residual.add(w[len(t):])
            if t.startswith(w):
                residual.add(t[len(w):])
    return True


def comparable(u, v):
    return u.startswith(v) or v.startswith(u)


def prefix_free(code):
    return len(code) == len(set(code)) and not any(comparable(u, v) for u, v in combinations(code, 2))


def rect_pack(rows, first=None):
    """rows: (unique identity, reversed left free tokens, right free tokens).
    Force the first output token from 'L' or 'R' when requested.
    """
    if not rows:
        return {}
    if any(not l and not r for _, l, r in rows):
        assert len(rows) == 1 and first is None
        return {rows[0][0]: ''}
    if first is None:
        first = 'L' if all(l for _, l, _ in rows) else 'R'
    left = first == 'L'
    groups = defaultdict(list)
    for i, l, r in rows:
        if left:
            assert l
            groups[l[0]].append((i, l[1:], r))
        else:
            assert r
            groups[r[0]].append((i, l, r[1:]))
    return {i: x + t for x, g in groups.items() for i, t in rect_pack(g).items()}


def replacement(code, free, bases):
    """The complete constructor at the macro-token level.
    Assumes the source is UD and every nonfree word uses a single nonempty
    consecutive run of one base token between free-token contexts.
    Returns a word-indexed exact permutation replacement.
    """
    result = {x: x for x in free}
    groups = defaultdict(list)
    markers = {}
    for w in code:
        if w in free:
            continue
        x = next(c for c in w if c in bases)
        i = w.index(x)
        j = i
        while j < len(w) and w[j] == x:
            j += 1
        u, n, v = w[:i], j-i, w[j:]
        assert all(c in free for c in u+v)
        if not (u or v):
            assert x not in markers
            markers[x] = n
            result[w] = w
        else:
            groups[x].append((w, u[::-1], n, v))
    for x, records in groups.items():
        r = markers.get(x)
        by_rank = defaultdict(list)
        orientation = {}
        for w, l, n, v in records:
            by_rank[n].append((w, l, v))
            if r is not None:
                h = n % r
                assert h
                side = 'L' if len(l) == 1 and not v else 'R' if len(v) == 1 and not l else None
                if side:
                    assert orientation.get(h, side) == side
                    orientation[h] = side
        for n, rows in by_rank.items():
            assert not any(comparable(l, l2) and comparable(v, v2)
                           for (_, l, v), (_, l2, v2) in combinations(rows, 2))
            h = n if r is None else n % r
            ts = rect_pack(rows, orientation.get(h))
            for w, t in ts.items():
                assert t
                result[w] = x*h + t[0] + x*(n-h) + t[1:]
    assert set(result) == set(code)
    assert all(Counter(w) == Counter(p) for w, p in result.items())
    assert prefix_free(list(result.values()))
    return result


def random_dictionary(rng, letters):
    words = ['']
    while len(words) < len(letters):
        i = rng.randrange(len(words))
        w = words.pop(i)
        words += [w+'a', w+'b']
    rng.shuffle(words)
    return dict(zip(letters, words))


def literal(word, dictionary):
    return ''.join(dictionary[c] for c in word)


def random_source(rng, free, bases, use_marker):
    code = list(free)
    markers = {}
    if use_marker:
        for x in bases:
            if rng.randrange(4):
                markers[x] = rng.randrange(2, 10)
                code.append(x*markers[x])
    attempts = rng.randint(12, 42)
    for _ in range(attempts):
        x = rng.choice(bases)
        n = rng.randint(1, 16)
        if x in markers and n % markers[x] == 0:
            continue
        total = rng.randint(1, 6)
        i = rng.randint(0, total)
        u = ''.join(rng.choices(free, k=i))
        v = ''.join(rng.choices(free, k=total-i))
        w = u+x*n+v
        if w not in code and ud(code+[w]):
            code.append(w)
    return code


def main():
    rng = random.Random(41272026120710)
    stats = Counter()
    example = None
    for s in range(2500):
        f = 'bcd'[:1+s%3]
        ks = 'XYZ'[:1+(s//3)%3]
        code = random_source(rng, f, ks, s%2==0)
        assert ud(code)
        out = replacement(code, f, ks)
        dic = random_dictionary(rng, f+ks)
        C = [literal(w,dic) for w in code]
        P = [literal(out[w],dic) for w in code]
        assert ud(C) and prefix_free(P)
        assert all(Counter(w)==Counter(p) for w,p in zip(C,P))
        stats['cases'] += 1
        stats['words'] += len(C)
        ranks = defaultdict(set)
        residues = defaultdict(set)
        marker = {x:len(w) for x in ks for w in code if w==x*len(w)}
        for w in code:
            for x in ks:
                if x in w and w != x*len(w):
                    ranks[x].add(w.count(x))
                    if x in marker:
                        residues[(x,w.count(x)%marker[x])].add(w.count(x))
        mixed = any(len(a)>1 for a in ranks.values())
        cross_residue = any(len(a)>1 for a in residues.values())
        stats['mixed_rank'] += mixed
        stats['same_residue_distinct_ranks'] += cross_residue
        stats['multiple_bases'] += len(ranks)>1
        nonbifix = not prefix_free(C) and not prefix_free([w[::-1] for w in C])
        stats['nonprefix_nonsuffix'] += nonbifix
        if mixed and cross_residue and nonbifix and example is None:
            example = (f,ks,code,out,dic)
    print(dict(stats))
    if example:
        f,ks,code,out,dic = example
        print('mixed same-residue non-bifix example (token dictionary):',dic)
        print('source:',code)
        print('target:',[out[w] for w in code])
    print('PASS: all literal UD, prefix, token and letter Parikh checks')


if __name__ == '__main__':
    main()
