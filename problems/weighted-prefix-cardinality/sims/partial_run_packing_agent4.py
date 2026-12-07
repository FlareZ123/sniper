"""Literal block-transposition constructor and deterministic stress test.

The theorem assumes unique decipherability and a one-long-run code over a,b.
The constructor is exact; the randomized test is only supplementary evidence.
"""
from collections import Counter, defaultdict
from itertools import product
import random


def ud(code):
    seen = set()
    todo = [y[len(x):] for x in code for y in code if x != y and y.startswith(x)]
    while todo:
        u = todo.pop()
        if not u:
            return False
        if u in seen:
            continue
        seen.add(u)
        for c in code:
            if u.startswith(c):
                todo.append(u[len(c):])
            if c.startswith(u):
                todo.append(c[len(u):])
    return True


def comparable(x, y):
    return x.startswith(y) or y.startswith(x)


def rectangles(rows):
    """Rows are (identity, left, right); return identity -> packed word."""
    if not rows:
        return {}
    if len(rows) == 1:
        k, l, r = rows[0]
        return {k: l + r}
    use_left = all(l for _, l, r in rows)
    assert use_left or all(r for _, l, r in rows)
    buckets = defaultdict(list)
    for k, l, r in rows:
        if use_left:
            buckets[l[0]].append((k, l[1:], r))
        else:
            buckets[r[0]].append((k, l, r[1:]))
    return {k: c + w for c, group in buckets.items() for k, w in rectangles(group).items()}


def parse(w, r):
    """Return left free-token indices, long run, right suffix or None."""
    runs = w.split('b')
    assert all(set(s) <= {'a'} for s in runs)
    long = [i for i, s in enumerate(runs) if len(s) >= r]
    assert len(long) == 1
    j = long[0]
    u = [len(s) for s in runs[:j]]
    h = len(runs[j])
    tail = 'b'.join(runs[j+1:]) if j+1 < len(runs) else None
    assert tail is not None or u
    return u, h, tail


def pack(code, r, marker=None):
    assert r >= 1
    f = lambda i: 'a'*i + 'b'
    fixed = {f(i) for i in range(r)}
    if marker is not None:
        fixed.add('a'*marker)
    assert fixed <= set(code) and len(code) == len(set(code))
    assert ud(code)
    rows = {w: parse(w, r) for w in code if w not in fixed}
    if marker is not None:
        assert all(h < marker for u, h, t in rows.values())
    covered = {h+j for u,h,t in rows.values() if t is None for j in range(r)}
    if marker is not None:
        assert all(h < marker for h in covered)
    slots = {}
    h = r
    top = max(covered, default=r-1)
    while h <= top:
        if all(h+j in covered for j in range(r)):
            slots.update({h+j: h for j in range(r)})
            h += r
        else:
            h += 1
    groups = defaultdict(list)
    for w, (u,h,t) in rows.items():
        l = ''.join(f(i) for i in reversed(u))
        if h in slots:
            assert u
            start = slots[h]
            j = h-start
            i = u[-1]
            h2 = start+i
            l = l[len(f(i)):]
            q = 'a'*j if t is None else f(j)+t
        else:
            assert t is not None
            h2, q = h, t
        groups[h2].append((w,l,q))
    result = {w: w for w in fixed}
    for h, group in groups.items():
        assert all(not (comparable(l,ll) and comparable(t,tt))
                   for i,(w,l,t) in enumerate(group) for _,ll,tt in group[i+1:])
        result.update({k: f(h)+v for k,v in rectangles(group).items()})
    assert set(result) == set(code)
    assert all(Counter(w) == Counter(v) for w,v in result.items())
    values = list(result.values())
    assert all(not comparable(x,y) for i,x in enumerate(values) for y in values[i+1:])
    return result


def test():
    rng = random.Random(4127202612071201)
    tested = mixed = marked = transposed = 0
    for r in range(1,7):
        F = ['a'*i+'b' for i in range(r)]
        pool = [''.join(t) for n in range(r+1,13) for t in product('ab',repeat=n)
                if sum(len(s)>=r for s in ''.join(t).split('b'))==1 and 'b' in t]
        for marker in (None, r+2, r+5):
            available = [w for w in pool if marker is None or max(map(len,w.split('b')))<marker]
            for k in range(1500):
                C = F + ([] if marker is None else ['a'*marker])
                batch = rng.sample(available,min(90,len(available)))
                batch.sort(key=lambda w: len(w)+rng.randrange(5))
                for w in batch[:rng.randrange(8,31)]:
                    if ud(C+[w]):
                        C.append(w)
                result = pack(C,r,marker)
                high = [w for w in C if w not in F and w!='a'*(marker or 0)]
                tested += 1
                marked += marker is not None
                mixed += bool(any(w.endswith('a'*r) for w in high) and any(not w.endswith('a'*r) for w in high))
                transposed += any(w != result[w] for w in high)
        print('r',r,'cumulative',tested,'mixed',mixed,'marked',marked,'changed',transposed,flush=True)
    print('PASS',tested,mixed,marked,transposed)


if __name__ == '__main__':
    test()
