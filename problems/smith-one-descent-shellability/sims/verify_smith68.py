#!/usr/bin/env python3
"""Independent direct-embedding DP verifier for Smith Conjecture 4.4."""
from itertools import product, groupby
from pathlib import Path
import collections, json, sys, time

CAP = 3

def canon(w):
    return w if "21" in w else "0" * len(w)

def runs(w):
    return tuple((s, len(list(g))) for s, g in groupby(w))

def subseq(p, w):
    it = iter(w)
    return all(c in it for c in p)

def safe(w):
    return not subseq("222111", w) and not subseq("221211", w)

def all_types():
    out = []
    for k in range(2, 9):
        for start in ("1", "2"):
            for ns in product((1, 2, 3), repeat=k):
                syms = tuple(start if i % 2 == 0 else ("2" if start == "1" else "1") for i in range(k))
                w = "".join(s * n for s, n in zip(syms, ns))
                if "21" in w and safe(w):
                    out.append(w)
    return tuple(sorted(out, key=lambda x: (len(x), x)))

def add(a, b):
    ma, ca = a
    mb, cb = b
    assert not ma & mb
    return ma | mb, ca + cb

def ge(a, b):
    ma, ca = a
    mb, cb = b
    return not (mb & ~ma) and ca >= cb

def strict_gt(a, b):
    ma, ca = a
    mb, cb = b
    return not (mb & ~ma) and ca > cb

def box_ge(a, b):
    return len(a) == len(b) and all(ge(x, y) for x, y in zip(a, b))

def maximal(boxes):
    xs = tuple(set(boxes))
    return tuple(a for a in xs if not any(a != b and box_ge(b, a) for b in xs))

class T:
    def __init__(self, w):
        self.w = w
        self.rs = runs(w)
        self.k = len(self.rs)
        self.zero = (0,) * self.k
        self.cache = {}
        self.cs = self.children(self.zero)
        self.cc = tuple(self.children(d) for d in self.cs)
        self.shapes = [("inc",)] + [
            tuple("1" if (s+j) % 2 == 0 else "2" for j in range(m))
            for m in range(2, self.k+1) for s in (0, 1)
            if "21" in "".join("1" if (s+j) % 2 == 0 else "2" for j in range(m))
        ]
        self.raw1 = self.raw_children(self.zero)
        self.raw2 = tuple(dict.fromkeys(z for d in self.raw1 for z in self.raw_children(d)))

    def build(self, d, x=None):
        if x is None:
            x = (0,) * self.k
        return "".join(s * (n + x[j] - d[j]) for j, (s, n) in enumerate(self.rs)
                       if n + x[j] - d[j] > 0)

    def norm(self, d):
        out = []
        for j, (s, n) in enumerate(self.rs):
            c = n - d[j]
            if c <= 0:
                continue
            f = ((1 << j) if n == CAP else 0, c)
            if out and out[-1][0] == s:
                old = out.pop()
                out.append((s, add(old[1], f), old[2] + (j,)))
            else:
                out.append((s, f, (j,)))
        return tuple(out)

    def word(self, d):
        return canon(self.build(d))

    def raw_children(self, d):
        out = []
        for j, (_, n) in enumerate(self.rs):
            if n - d[j] > 0:
                e = list(d)
                e[j] += 1
                out.append(tuple(e))
        return tuple(out)

    def children(self, d):
        seen, out = set(), []
        for e in self.raw_children(d):
            q = self.word(e)
            if q not in seen:
                seen.add(q)
                out.append(e)
        return tuple(out)

    def equality_stable(self, d, e):
        if sum(d) != sum(e):
            return False
        wd, we = self.word(d), self.word(e)
        pd, pe = self.norm(d), self.norm(e)
        idesc = "21" not in self.build(d)
        edesc = "21" not in self.build(e)
        if wd == we:
            if idesc and edesc:
                return len(self.build(d)) == len(self.build(e))
            if idesc or edesc:
                return False
            return (tuple(x[0] for x in pd) == tuple(x[0] for x in pe)
                    and tuple(x[1] for x in pd) == tuple(x[1] for x in pe))
        if idesc or edesc:
            return True
        if tuple(x[0] for x in pd) != tuple(x[0] for x in pe):
            return True
        return any(strict_gt(x[1], y[1]) or strict_gt(y[1], x[1])
                   for x, y in zip(pd, pe))

    def check_equalities(self):
        for ds in (tuple(dict.fromkeys(self.raw1)), self.raw2):
            for i, d in enumerate(ds):
                for e in ds[i+1:]:
                    assert self.equality_stable(d, e), (self.w, d, e, self.word(d), self.word(e))

    @staticmethod
    def partition(w):
        rr = runs(w)
        groups, seen = [], {}
        for j, _ in enumerate(rr):
            p = sum(n for _, n in rr[:j])
            q = canon(w[:p] + w[p+1:])
            if q not in seen:
                seen[q] = len(groups)
                groups.append([j])
            else:
                groups[seen[q]].append(j)
        return tuple(tuple(g) for g in groups)

    @staticmethod
    def deletion_words(w):
        rr = runs(w)
        out, seen = [], set()
        for j, _ in enumerate(rr):
            p = sum(n for _, n in rr[:j])
            q = canon(w[:p] + w[p+1:])
            if q not in seen:
                seen.add(q)
                out.append(q)
        return tuple(out)

    @staticmethod
    def delete_run(w, j):
        rr = runs(w)
        p = sum(n for _, n in rr[:j])
        return w[:p] + w[p+1:]

    @staticmethod
    def clipped(w):
        if "21" not in w:
            return "inc"
        return "".join(s * min(n, CAP) for s, n in runs(w))

    def shared_relation(self):
        keys = [tuple(self.word(z) for z in ds) for ds in self.cc]
        return tuple(tuple(sum(1 << h for h, other in enumerate(keys) if h != i and z in other)
                           for z in row) for i, row in enumerate(keys))

    def child_types(self):
        cap = [j for j, (_, n) in enumerate(self.rs) if n == CAP]
        rel0 = self.shared_relation()
        part0 = self.partition(self.w)
        reps = tuple(g[0] for g in part0)
        out = [set() for _ in self.cs]
        for bits in product((0, 1), repeat=len(cap)):
            x = [0] * self.k
            for j, b in zip(cap, bits):
                x[j] = b
            top = "".join(s * (n+x[j]) for j, (s, n) in enumerate(self.rs))
            assert self.partition(top) == part0, (self.w, bits, "top partition")
            children = [self.delete_run(top, r) for r in reps]
            rel = []
            for i, cw in enumerate(children):
                typ = self.clipped(cw)
                out[i].add(typ)
                if typ != "inc":
                    assert self.partition(cw) == self.partition(typ), (self.w, i, bits, cw, typ)
                zw = self.deletion_words(cw)
                row = []
                for z in zw:
                    row.append(sum(1 << h for h, hw in enumerate(children)
                                   if h != i and z in self.deletion_words(hw)))
                rel.append(tuple(row))
            assert tuple(rel) == rel0, (self.w, bits, "shared relation")
        return tuple(frozenset(x) for x in out)

    def common(self, i, earlier):
        keys = {self.word(z) for h, ds in enumerate(self.cc) if earlier >> h & 1 for z in ds}
        return tuple(j for j, z in enumerate(self.cc[i]) if self.word(z) in keys)

    def boxes(self, d, shape):
        key = (d, shape)
        if key in self.cache:
            return self.cache[key]
        u = self.norm(d)
        if shape == ("inc",):
            out = []
            for cut in range(len(u)+1):
                f = (0, 0)
                for s, a, _ in u[:cut]:
                    if s == "1":
                        f = add(f, a)
                for s, a, _ in u[cut:]:
                    if s == "2":
                        f = add(f, a)
                out.append((f,))
            ans = maximal(out)
        else:
            m, k = len(shape), len(u)
            dp = [[set() for _ in range(k+1)] for _ in range(m+1)]
            dp[0][0].add(())
            for j in range(m):
                for start in range(k+1):
                    if not dp[j][start]:
                        continue
                    latest = k - (m-j-1)
                    for end in range(start+1, latest+1):
                        f = (0, 0)
                        for s, a, _ in u[start:end]:
                            if s == shape[j]:
                                f = add(f, a)
                        if f == (0, 0):
                            continue
                        for prefix in dp[j][start]:
                            dp[j+1][end].add(prefix + (f,))
            ans = maximal(dp[m][k])
        self.cache[key] = ans
        return ans

    def r2(self, i, earlier):
        common = self.common(i, earlier)
        zs = tuple(self.cc[i][j] for j in common)
        count = 0
        for shape in self.shapes:
            A = self.boxes(self.cs[i], shape)
            if not A:
                continue
            W = maximal(tuple(b for z in zs for b in self.boxes(z, shape)))
            for h, d in enumerate(self.cs):
                if not (earlier >> h & 1):
                    continue
                B = self.boxes(d, shape)
                for a in A:
                    for b in B:
                        count += 1
                        assert any(all(ge(w, x) or ge(w, y) for w, x, y in zip(c, a, b))
                                   for c in W), (self.w, i, earlier, shape, a, b)
        return count

    def verify(self, cert):
        self.check_equalities()
        c_types = self.child_types()
        n = len(self.cs)
        assert "0" in cert[self.w]
        edges = set()
        states = 0
        for key, order in cert[self.w].items():
            states += 1
            r = int(key)
            assert 0 <= r < (1 << n) and sorted(order) == list(range(n))
            earlier = 0
            for i in order:
                assert not (r & ~earlier) or (r >> i & 1), (self.w, r, order, i, earlier)
                required = self.common(i, earlier)
                mask = sum(1 << j for j in required)
                for typ in c_types[i]:
                    if typ != "inc":
                        assert str(mask) in cert.get(typ, {}), (self.w, r, i, typ, mask)
                if earlier:
                    edges.add((i, earlier))
                earlier |= 1 << i
        corners = sum(self.r2(i, e) for i, e in sorted(edges))
        return states, len(edges), corners

def main():
    cert = json.loads(Path(sys.argv[1]).read_text())
    words = all_types()
    assert set(cert) == set(words) and len(words) == 1376
    totals = collections.Counter()
    start = time.time()
    for ix, w in enumerate(words, 1):
        s, e, c = T(w).verify(cert)
        totals["states"] += s
        totals["edges"] += e
        totals["corners"] += c
        if ix % 50 == 0 or ix == len(words):
            print(f"{ix}/{len(words)} {dict(totals)} elapsed={time.time()-start:.1f}s", flush=True)
    assert totals["states"] == 7801
    assert totals["edges"] == 10631
    assert totals["corners"] == 2116095
    print("PASS independent direct-embedding DP:", dict(totals), flush=True)

if __name__ == "__main__":
    main()
