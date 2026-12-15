"""Exact replay of Critic's literal rank-two trimmed-core obstruction.
No external packages. The analytic proof needs only >=6; finite relaxation
independently strengthens this to >=24 for the specified saturated head.
"""
from collections import Counter
from itertools import product

N = 11
CORES = {
    s: {"a" * s}
    | {"a" * i + "b" * g + "a" * (s-i)
       for i in range(1, s) for g in (1, 2)}
    | {"a" * i + "b" + "a" * j + "b" + "a" * (s-i-j)
       for i in range(1, s) for j in range(1, s-i)}
    for s in range(1, N+1)
}
OPTIONS = {
    c: tuple("b" * i + c + "b" * (2-c.count("b")-i)
             for i in range(3-c.count("b")))
    for cs in CORES.values() for c in cs
}
assert all(len(CORES[s]) == s*(s+1)//2 for s in CORES)

def realizations(head, s):
    """Literal list enumeration with multiplicity; None means UD impossible."""
    seen = set()
    for i in range(1, s):
        for w in head.get(i, ()):
            for u in head.get(s-i, ()):
                b = (w+u).strip("b").count("b")
                for g in range(3-b):
                    c = (w+"b"*g+u).strip("b")
                    if c in seen:
                        return None
                    seen.add(c)
    for i in range(1, s-1):
        for j in range(1, s-i):
            for w in head.get(i, ()):
                if not w.startswith("bb"):
                    continue
                for u in head.get(s-i-j, ()):
                    if not u.endswith("bb"):
                        continue
                    for v in head.get(j, ()):
                        c = (w+v+u).strip("b")
                        assert c.count("b") == 2
                        if c in seen:
                            return None
                        seen.add(c)
    assert seen <= CORES[s]
    return seen

def mul(a, b):
    out = Counter()
    for i, x in a.items():
        for j, y in b.items():
            if i+j <= N:
                out[i+j] += x*y
    return out

def convolution(head):
    v = Counter({s: len(ws) for s, ws in head.items()})
    l2, r2, x, y, m = (Counter() for _ in range(5))
    for s, ws in head.items():
        for w in ws:
            l = len(w)-len(w.lstrip("b"))
            r = len(w)-len(w.rstrip("b"))
            l2[s] += l == 2
            r2[s] += r == 2
            x[s] += l >= 1
            y[s] += r >= 1
            m[s] += l == 1 and r == 1
    f = l2+r2+mul(l2, r2)
    assert all(f[s]+m[s] == 1 for s in range(1, 9))
    return (mul(v, f)+mul(x, y))[N]

visits = Counter()
hist = Counter()

def dfs(head, s):
    visits[s] += 1
    prior = realizations(head, s)
    if prior is None:
        return
    if s == 9:
        # Even though degree-9 words are not selected, any duplicated
        # realization from the head at this degree already contradicts UD.
        final = realizations(head, N)
        if final is None:
            return
        assert len(final) == convolution(head)
        assert len(final) >= 6
        hist[len(final)] += 1
        return
    missing = CORES[s]-prior
    if len(missing) != s:
        return
    for chosen in product(*(OPTIONS[c] for c in sorted(missing))):
        head[s] = chosen
        dfs(head, s+1)
    head.pop(s, None)

if __name__ == "__main__":
    dfs({}, 1)
    assert visits == Counter({1:1, 2:3, 3:18, 4:84, 5:264, 6:1072,
                              7:3216, 8:9144, 9:32204}), visits
    assert sum(hist.values()) == 10070, hist
    assert min(hist) == 24, hist
    assert len(CORES[N])-min(hist) == 42 < 61
    print("PASS: 32204 saturated-head branches; 10070 relaxed survivors; "
          "minimum 24 used low-b cores; v_11 <= 42 (analytic <= 60).")
