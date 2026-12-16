"""Independent exact checks of Miotk P5.8 and sharp local leaf-drop bounds."""
from itertools import combinations
from functools import lru_cache


def bits(x):
    while x:
        b = x & -x
        yield b.bit_length() - 1
        x ^= b


def masks(x):
    y = x
    while True:
        yield y
        if y == 0:
            break
        y = (y - 1) & x


def direct(a, live):
    return min(d.bit_count() for d in masks(live)
               if all((a[u] & d) for u in bits(live ^ d))
               and all((a[u] & (live ^ d)).bit_count() != 1 for u in bits(d)))


def outside_profile(a):
    n = len(a)
    allv = (1 << n) - 1
    best = -1
    punct = [-1] * n
    for t in masks(allv):
        d = allv ^ t
        deg = [a[u] & d for u in bits(t)]
        if any(x == 0 for x in deg):
            continue
        bad = sum(1 << u for u in bits(d) if (a[u] & t).bit_count() == 1)
        if bad == 0:
            best = max(best, t.bit_count())
        if bad.bit_count() > 1:
            continue
        # No omitted vertex may rely solely on the punctured vertex.
        blocked = 0
        for x in deg:
            if x.bit_count() == 1:
                blocked |= x
        eligible = d & ~blocked if bad == 0 else bad & ~blocked
        for v in bits(eligible):
            punct[v] = max(punct[v], t.bit_count())
    assert best >= 0 and min(punct, default=0) >= 0
    return n - best, [n - 1 - x for x in punct]


def connected(a):
    if not a:
        return False
    seen = 1
    while True:
        s = seen
        for u in bits(s):
            seen |= a[u]
        if seen == s:
            return seen == (1 << len(a)) - 1


def residual_check(a, c, profile):
    n = len(a)
    allv = (1 << n) - 1
    l = sum(1 << u for u in range(n) if a[u].bit_count() == 1)
    s = sum(1 << u for u in range(n) if a[u] & l)
    w = sum(1 << u for u in bits(s) if (a[u] & l).bit_count() == 1)
    r = allv & ~(l | s)
    u = sum(1 << x for x in bits(r) if not a[x] & s)
    F = {x: a[x] & r for x in bits(w)}

    def marks(x, v):
        return int(F[v] & ~x == 0)

    def cover(x, domain):
        return all(((a[y] | (1 << y)) & x) != 0 for y in bits(domain))

    T = [x for x in masks(r) if cover(x, u)]
    f = {x: x.bit_count() + sum(marks(x, z) for z in bits(w)) for x in T}
    m = min(f.values())
    opt = [x for x in T if f[x] == m]
    assert c == s.bit_count() + m
    for v in range(n):
        b = 1 << v
        d = c - profile[v]
        if s & b:
            crit = bool(w & b) and any(marks(x, v) for x in opt)
            assert (d > 0) == crit and d <= 1
        elif r & b:
            crit = bool(u & b) and any(x & b and not a[v] & x
                   and all(a[y] & (s | (x ^ b)) for y in bits(a[v])) for x in opt)
            assert (d > 0) == crit and d <= 1
        else:
            z = next(bits(a[v]))
            q = (a[z] & w).bit_count()
            if not (w >> z) & 1:
                if (a[z] & l).bit_count() >= 3:
                    pred = 0
                elif n == 3:
                    pred = -1
                else:
                    pred = m - min(f[x] + int(a[z] & r & ~x == 0) for x in T)
                assert -1 <= d <= 0
            elif a[z].bit_count() >= 3:
                s0 = s ^ (1 << z)
                u0 = sum(1 << y for y in bits(r) if not a[y] & s0)
                A = max(m - f[x] + marks(x, z) for x in T)
                B = [1 + m - f[x] + marks(x, z) + sum(marks(x, y) for y in bits(a[z] & w))
                     for x in T if cover(x, u0) and a[z] & (s0 | x)]
                pred = max([A] + B)
                assert 0 <= d <= 2 + q
                assert (d == 2 + q) == any(marks(x, z) and all(marks(x, y) for y in bits(a[z] & w)) for x in opt)
            else:
                t = next(bits(a[z] ^ b))
                if (s >> t) & 1:
                    pred = 2 + max(m - f[x] + (marks(x, t) if t in F else 0) for x in T)
                    assert 2 <= d <= 2 + q
                else:
                    pred = max(2 + m - f[x] - int(a[t] & r & ~x == 0) for x in T if (x >> t) & 1)
                    qt = (a[t] & w).bit_count() - 1
                    assert -qt - 1 <= d <= 2
                    assert (d == 2) == any((x >> t) & 1 and a[t] & r & ~x != 0 for x in opt)
            assert pred == d, (a, v, pred, d)


def tree_cost(a, skip=-1):
    # Independent rooted tree DP. None/inf is not a finite certificate.
    inf = len(a) + 1
    @lru_cache(None)
    def go(u, p, selected, pstate):
        vals = [0, inf, inf]  # saturated 0/1/2+ number of outside (if selected) or selected children
        for v in bits(a[u]):
            if v == p or v == skip:
                continue
            nxt = [inf] * 3
            for i in range(3):
                for b in (0, 1):
                    j = min(2, i + int(b != selected))
                    nxt[j] = min(nxt[j], vals[i] + go(v, u, b, selected))
            vals = nxt
        par = int(p != -1 and pstate != selected)
        return selected + min((val for i, val in enumerate(vals)
                                if ((i + par != 1) if selected else (i + par >= 1))), default=inf)
    root = next((u for u in range(len(a)) if u != skip), -1)
    return 0 if root == -1 else min(go(root, -1, b, 0) for b in (0, 1))


class Tree:
    def __init__(self):
        self.a = []
    def add(self, parent=-1):
        k = len(self.a)
        self.a.append(0)
        if parent >= 0:
            self.a[k] |= 1 << parent
            self.a[parent] |= 1 << k
        return k
    def weak(self, parent):
        u = self.add(parent)
        return u, self.add(u)
    def strong(self, parent):
        u = self.add(parent)
        self.add(u); self.add(u)
        return u
    def arms(self, t, count):
        for _ in range(count):
            y = self.add(t)
            z = self.add(y)
            self.strong(z)


def sharp():
    cases = 0
    # Every weak-support degree d>=2 and q in [0,d-1] admits exact 2+q.
    for d in range(2, 10):
        for q in range(d):
            tr = Tree(); s = tr.add(); l = tr.add(s)
            for _ in range(q):
                tr.weak(s)
            for _ in range(d - 1 - q):
                tr.arms(tr.add(s), 3)
            assert tree_cost(tr.a) - tree_cost(tr.a, l) == 2 + q
            cases += 1
    # Degree-two weak support with residual other neighbor: both bounds sharp.
    for q in range(9):
        tr = Tree(); t = tr.add(); s, l = tr.weak(t)
        for _ in range(q):
            tr.weak(t)
        if q == 0:
            tr.strong(t)
        assert tree_cost(tr.a) - tree_cost(tr.a, l) == -q - 1
        cases += 1
        tr = Tree(); t = tr.add(); s, l = tr.weak(t)
        for _ in range(q):
            tr.weak(t)
        tr.arms(t, q + 3)
        assert tree_cost(tr.a) - tree_cost(tr.a, l) == 2
        cases += 1
    return cases


def main():
    graphs = conn = marks = 0
    for n in range(1, 7):
        edges = list(combinations(range(n), 2))
        for code in range(1 << len(edges)):
            a = [0] * n
            for e in bits(code):
                u, v = edges[e]
                a[u] |= 1 << v; a[v] |= 1 << u
            allv = (1 << n) - 1
            c = direct(a, allv)
            profile = [direct(a, allv ^ (1 << v)) for v in range(n)]
            assert (c, profile) == outside_profile(a)
            if n >= 3 and connected(a):
                residual_check(a, c, profile)
                conn += 1
            graphs += 1; marks += n
    print(f'PASS {graphs} labelled graphs; {marks} marked deletion profiles; {conn} connected residual checks; {sharp()} sharp tree constructions')


if __name__ == '__main__':
    main()
