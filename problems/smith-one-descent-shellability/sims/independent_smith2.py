#!/usr/bin/env python3
"""Independent solver-free replay of Smith's finite RCO and affine box certificate."""
import hashlib
import itertools as it
import json
import sys
from itertools import groupby

def plus(x, y):
    return (x[0] + y[0], tuple(a + b for a, b in zip(x[1], y[1])))

def ge(x, y):
    return x[0] >= y[0] and all(a >= b for a, b in zip(x[1], y[1]))

def zero(k):
    return (0, (0,) * k)

def runs(w):
    return [(a, len(list(g))) for a, g in groupby(w)]

def subseq(x, w):
    j = 0
    for a in w:
        if j < len(x) and x[j] == a:
            j += 1
    return j == len(x)

def all_types():
    out = []
    for k in range(2, 9):
        for first in ("1", "2"):
            for ls in it.product((1, 2, 3), repeat=k):
                w = "".join(("1" if (i % 2 == 0) == (first == "1") else "2") * n
                            for i, n in enumerate(ls))
                if "21" in w and not subseq("222111", w) and not subseq("221211", w):
                    out.append(w)
    return out

def canon(w):
    return w if "21" in w else "0" * len(w)

def clip(w):
    return "".join(a * min(n, 3) for a, n in runs(w)) if "21" in w else "0"

class Check:
    def __init__(self, w):
        self.w = w
        self.rs = runs(w)
        self.k = sum(n == 3 for _, n in self.rs)
        self.zero = zero(self.k)
        self.norm_cache = {}
        self.child_cache = {}
        self.box_cache = {}
        self.equalities = 0
        self.corners = 0

    def word(self, d, extras=()):
        out, q = [], 0
        for (a, n), deleted in zip(self.rs, d):
            extra = extras[q] if n == 3 and extras else 0
            if n == 3:
                q += 1
            length = n + extra - deleted
            if length > 0:
                out.append(a * length)
        return "".join(out)

    def affine_runs(self, d):
        d = tuple(d)
        if d in self.norm_cache:
            return self.norm_cache[d]
        out, q = [], 0
        for (a, n), deleted in zip(self.rs, d):
            coeff = [0] * self.k
            if n == 3:
                coeff[q] = 1
                q += 1
            if n == deleted:
                continue
            f = (n - deleted, tuple(coeff))
            if out and out[-1][0] == a:
                out[-1] = (a, plus(out[-1][1], f))
            else:
                out.append((a, f))
        self.norm_cache[d] = tuple(out)
        return self.norm_cache[d]

    def raw_children(self, d):
        out = []
        for i, ((_, n), deleted) in enumerate(zip(self.rs, d)):
            if deleted < n:
                e = list(d)
                e[i] += 1
                out.append(tuple(e))
        return out

    def children(self, d):
        d = tuple(d)
        if d not in self.child_cache:
            out, seen = [], set()
            for e in self.raw_children(d):
                key = canon(self.word(e))
                if key not in seen:
                    out.append(e)
                    seen.add(key)
            self.child_cache[d] = tuple(out)
        return self.child_cache[d]

    def boxes(self, d, shape):
        key = (tuple(d), shape)
        if key in self.box_cache:
            return self.box_cache[key]
        rr = self.affine_runs(d)
        n, out = len(rr), []
        if shape == "I":
            for cut in range(n + 1):
                cap = self.zero
                for j, (a, f) in enumerate(rr):
                    if (a == "1" and j < cut) or (a == "2" and j >= cut):
                        cap = plus(cap, f)
                if cap[0] > 0:
                    out.append((cap,))
        else:
            def extend(j, start, chosen):
                if j == len(shape):
                    out.append(tuple(chosen))
                    return
                letter = shape[j]
                for lo in range(start, n):
                    if rr[lo][0] != letter:
                        continue
                    cap = self.zero
                    for hi in range(lo, n):
                        if rr[hi][0] == letter:
                            cap = plus(cap, rr[hi][1])
                            extend(j + 1, hi + 1, chosen + [cap])
            extend(0, 0, [])
        unique = tuple(dict.fromkeys(out))
        def box_ge(x, y):
            return len(x) == len(y) and all(ge(a, b) for a, b in zip(x, y))
        reduced = tuple(x for x in unique
                        if not any(x != y and box_ge(y, x) for y in unique))
        self.box_cache[key] = reduced
        return reduced

    def shapes(self):
        out = ["I"]
        for m in range(2, len(self.rs) + 1):
            for first in ("1", "2"):
                s = "".join(("1" if (j % 2 == 0) == (first == "1") else "2")
                            for j in range(m))
                if "21" in s:
                    out.append(s)
        return out

    def equality_check(self):
        raw1 = [tuple(1 if j == i else 0 for j in range(len(self.rs)))
                for i in range(len(self.rs))]
        raw1 = [d for d in raw1 if canon(self.word(d))]
        raw2 = list(dict.fromkeys(e for d in raw1 for e in self.raw_children(d)))
        def signature(d):
            rr = self.affine_runs(d)
            return ("I",) if "21" not in "".join(a for a, _ in rr) else ("D", rr)
        for group in (raw1, raw2):
            for d, e in it.combinations(group, 2):
                self.equalities += 1
                same_at_base = canon(self.word(d)) == canon(self.word(e))
                assert (signature(d) == signature(e)) == same_at_base, (self.w, d, e)

    def edge_check(self, cs, child, i, earlier, cert):
        old = [j for j in range(len(cs)) if (earlier >> j) & 1]
        lower = {canon(self.word(z)) for j in old for z in child[j]}
        witnesses = [z for z in child[i] if canon(self.word(z)) in lower]
        req = sum(1 << j for j, z in enumerate(child[i]) if z in witnesses)
        for extra in it.product((0, 1), repeat=self.k):
            parent = self.word(cs[i], extra)
            t = clip(parent)
            if t != "0":
                assert t in cert and str(req) in cert[t], (self.w, i, earlier, t, req)
            lifted = [canon(self.word(z, extra)) for z in child[i]]
            literal = list(dict.fromkeys(canon(parent[:q] + parent[q+1:])
                                         for q in range(len(parent))))
            assert lifted == literal, (self.w, i, extra)
        if not old:
            return
        for shape in self.shapes():
            current = self.boxes(cs[i], shape)
            if not current:
                continue
            target = tuple(dict.fromkeys(b for z in witnesses for b in self.boxes(z, shape)))
            for j in old:
                for a in current:
                    for b in self.boxes(cs[j], shape):
                        self.corners += 1
                        assert any(all(ge(w[t], a[t]) or ge(w[t], b[t])
                                       for t in range(len(a))) for w in target), (
                            self.w, i, earlier, shape, a, b, target)

    def run(self, cert):
        self.equality_check()
        base = (0,) * len(self.rs)
        cs = self.children(base)
        child = [self.children(d) for d in cs]
        assert "0" in cert[self.w]
        edges = set()
        for mask, order in cert[self.w].items():
            required = int(mask)
            assert sorted(order) == list(range(len(cs)))
            earlier = 0
            for i in order:
                assert not (required & ~earlier) or ((required >> i) & 1)
                edges.add((i, earlier))
                earlier |= 1 << i
        for i, earlier in edges:
            self.edge_check(cs, child, i, earlier, cert)
        return len(cert[self.w]), len(edges), self.equalities, self.corners

def main():
    path = sys.argv[1] if len(sys.argv) > 1 else "smith-certificate.json"
    raw = open(path, "rb").read()
    cert = json.loads(raw)
    digest = hashlib.sha256(raw).hexdigest()
    print("certificate sha256", digest, flush=True)
    assert digest == "08a7b0dcf0f10ad6a065abeabf8be996676aa435207876ae45a955ab8080ce18", "unexpected certificate revision"
    types = all_types()
    assert len(types) == 1376 and set(types) == set(cert)
    totals = [0, 0, 0, 0]
    for i, w in enumerate(sorted(types, key=lambda x: (len(x), x)), 1):
        vals = Check(w).run(cert)
        totals = [a + b for a, b in zip(totals, vals)]
        if i % 100 == 0:
            print(i, totals, flush=True)
    print("PASS independent expansion, equality, RCO transitions, affine box corners")
    print("types", len(types), "states", totals[0], "edges_including_empty", totals[1],
          "equality_pairs", totals[2], "box_intersections", totals[3])

if __name__ == "__main__":
    main()
