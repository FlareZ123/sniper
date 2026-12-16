#!/usr/bin/env python3
"""Independent exact canonical-form and model checks for the Q17 sliding chain.

No imported author checker. A clause (S,T) means S subset word => T meets word.
The structural list is checked for semantic validity and deletion-minimality
against the literal code. A separate DPLL enumerator proves its complete set of
models equals the code for each requested d. The all-d argument is in the review.
"""
from collections import Counter
import json


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit
        mask ^= bit


def chain(d):
    a = [1 << j for j in range(2*d)]
    al = [1 << (2*d+j) for j in range(d)]
    de = [1 << (3*d+j) for j in range(d)]
    words = {0, sum(al)+sum(de), sum(de)}
    words.update(a[j] | a[j+1] for j in range(2*d-1))
    words.update(a[j] | a[j+1] | a[j+2] for j in range(2*d-2))
    for i in range(d):
        words.add(al[i] | de[i])
        words.add(a[2*i] | a[2*i+1] | al[i] | de[i])
    return a, al, de, words


def structural_cf(d):
    a, al, de, words = chain(d)
    result = set()
    n = 4*d
    # All and only absent pairs. This independent literal-code step can also
    # be replaced by distance >2 for chain pairs and mismatched mixed indices.
    for i in range(n):
        for j in range(i+1, n):
            s = (1 << i) | (1 << j)
            if not any(w & s == s for w in words):
                result.add((s, 0))
    result.update((al[i], de[i]) for i in range(d))
    result.add((a[0], a[1]))
    result.add((a[-1], a[-2]))
    for j in range(1, 2*d-1):
        result.add((a[j], a[j-1] | a[j+1]))
    for i in range(d):
        for j in range(d):
            if i != j:
                result.add((de[i], al[i] | de[j]))
    # Exclude pairs involving a global endpoint: its singleton already
    # forces the middle index.
    for j in range(1, 2*d-3):
        result.add((a[j] | a[j+2], a[j+1]))
    for i in range(d):
        for j in (2*i, 2*i+1):
            result.add((a[j] | de[i], al[i]))
            if j not in (0, 2*d-1):
                result.add((a[j] | al[i], a[j ^ 1]))
                result.add((a[j] | de[i], a[j ^ 1]))
    for i in range(d):
        for j in range(i+1, d):
            for k in range(d):
                if k not in (i, j):
                    result.add((al[i] | al[j], al[k]))
                    result.add((al[i] | al[j], de[k]))
                    result.add((de[i] | de[j], de[k]))
    for i in range(d):
        for j in range(d):
            if i == j:
                continue
            result.add((al[i] | de[j], al[j]))
            for k in range(d):
                if k not in (i, j):
                    result.add((al[i] | de[j], al[k]))
                    result.add((al[i] | de[j], de[k]))
    return sorted(result, key=lambda st: ((st[0] | st[1]).bit_count(), st))


def all_models(n, cf):
    """Exhaustive DPLL, no cutoffs, with unit propagation and branch partition."""
    universe = (1 << n)-1
    models = []
    nodes = 0
    def visit(yes, no):
        nonlocal nodes
        nodes += 1
        while True:
            changed = False
            for s, t in cf:
                if s & no or t & yes:
                    continue
                undecided = (s | t) & ~(yes | no)
                if not undecided:
                    return
                if undecided & (undecided-1) == 0:
                    if undecided & t:
                        yes |= undecided
                    else:
                        no |= undecided
                    changed = True
            if not changed:
                break
        unassigned = universe & ~(yes | no)
        if not unassigned:
            models.append(yes)
            return
        v = unassigned & -unassigned
        visit(yes | v, no)
        visit(yes, no | v)
    visit(0, 0)
    return set(models), nodes


def literal_cf(n, words):
    """Independent ternary exhaustive search for the two fixed small sources."""
    def rf(s, t):
        return all(w & s != s or bool(w & t) for w in words)
    result = set()
    for ternary in range(3**n):
        s = t = 0
        for j in range(n):
            ternary, state = divmod(ternary, 3)
            if state == 1:
                s |= 1 << j
            elif state == 2:
                t |= 1 << j
        if rf(s, t) and all(not rf(s ^ b, t) for b in bits(s)) and all(not rf(s, t ^ b) for b in bits(t)):
            result.add((s, t))
    return result


def main():
    records = []
    for d in range(2, 17):
        a, al, de, words = chain(d)
        cf = structural_cf(d)
        def rf(s, t):
            return all(w & s != s or bool(w & t) for w in words)
        for s, t in cf:
            assert s & t == 0 and rf(s, t)
            assert all(not rf(s ^ b, t) for b in bits(s))
            assert all(not rf(s, t ^ b) for b in bits(t))
        counts = dict(sorted(Counter((s | t).bit_count() for s, t in cf).items()))
        assert counts == {2: 6*d*d-8*d+5, 3: (d-1)*(7*d*d-10*d+20)//2}
        models, nodes = all_models(4*d, cf)
        assert models == words, (d, models ^ words)
        if d == 2:
            assert set(cf) == literal_cf(4*d, words)
        records.append(dict(name=f'D{d}', n=4*d, words=len(words), counts=counts, nodes=nodes))
    for name, n, data, expected in (
        ('L', 5, '2345 123 134 145 13 14 23 34 45 3 4', {2: 2, 3: 6}),
        ('R', 6, '123 126 156 234 345 456 12 16 23 34 45 56', {2: 3, 3: 14}),
    ):
        words = {0} | {sum(1 << (int(c)-1) for c in word) for word in data.split()}
        cf = literal_cf(n, words)
        counts = dict(sorted(Counter((s | t).bit_count() for s, t in cf).items()))
        assert counts == expected
        models, nodes = all_models(n, cf)
        assert models == words
        records.append(dict(name=name, n=n, words=len(words), counts=counts, nodes=nodes))
    print(json.dumps({'status': 'PASS', 'cases': records}, indent=2))


if __name__ == '__main__':
    main()
