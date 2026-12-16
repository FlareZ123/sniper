"""Independent exact gate, graph reduction, and residue-reservoir diagnostics."""
from collections import defaultdict
from itertools import combinations, product
from functools import reduce
from operator import xor
import random


def xsum(xs):
    return reduce(xor, xs, 0)


def reservoir(p, a, r, phase=False):
    """Column masks of an r-row binary matrix with XOR p and sums a mod4.
    r=3 permits simultaneous +2 shift; r=5 has prescribed sums.
    """
    assert len(a) >= 3 and p.bit_count() % 2 == sum(a) % 2
    if r == 3:
        assert phase
        if sum(v in (1, 2) for v in a) < 2:
            a = [(v + 2) % 4 for v in a]
        i, j = [k for k, v in enumerate(a) if v in (1, 2)][:2]
    else:
        assert r == 5
        # A=(0,4) and B=(2) after complementing odd columns.
        types = [[k for k, v in enumerate(a) if (v >= 2) == b]
                 for b in (False, True)]
        i, j = next(t[:2] for t in types if len(t) >= 2)
    opts = [[x for x in range(1 << r) if x.bit_count() % 4 == v] for v in a]
    ans = [o[0] for o in opts]
    q = p ^ xsum(ans[k] for k in range(len(a)) if k not in (i, j))
    for x in opts[i]:
        y = x ^ q
        if y in opts[j]:
            ans[i], ans[j] = x, y
            assert xsum(ans) == p
            assert [x.bit_count() % 4 for x in ans] == a
            return ans, a
    raise AssertionError((p, a, r))


def adjacency(n, edges):
    adj = [[] for _ in range(n)]
    for v, w in edges:
        adj[v].append(w)
        adj[w].append(v)
    return adj


def connected(adj):
    seen, todo = {0}, [0]
    for v in todo:
        for w in adj[v]:
            if w not in seen:
                seen.add(w)
                todo.append(w)
    return len(seen) == len(adj)


def matching_cut(adj, x):
    return all(sum(x[v] != x[w] for w in ns) <= 1 for v, ns in enumerate(adj))


def build(n, edges, gap=6, target=None, universal=False):
    """All-copy OR reduction; target specifies a single designated copy.
    Each returned vertex stores its owning rigid-path key.
    """
    adj = adjacency(n, edges)
    assert connected(adj) and n >= 2 and max(map(len, adj)) <= 4
    ts = [target] if target is not None else list(range(1, n))
    keys = [(i, v) for i in range(len(ts)) for v in range(n)]
    parity = {(i, v): int(v in (0, t)) for i, t in enumerate(ts) for v in range(n)}
    gates = []
    def gate(anchor, ports, charge=True):
        gates.append((anchor, ports))
        if charge:
            parity[anchor] ^= 1
    for i, t in enumerate(ts):
        for v in range(n):
            for u, w in combinations(adj[v], 2):
                gate((i, v), [(i, v), (i, v), (i, u), (i, w)])
        for v, w in edges:
            gate((i, v), [(i, v)] * 3 + [(i, w)])
    for i in range(len(ts) - 1):
        gate((i, 0), [(i, 0)] * 2 + [(i + 1, 0)] * 2)
    if universal:
        # Two odd auxiliary paths. Three degree-four flexible clones share
        # their four endpoints; the equality gate ties the paths to root 0.
        # 2 odd paths + 4 extra gates have even total contribution.
        ka, kb = (-1, 0), (-1, 1)
        keys += [ka, kb]
        parity[ka] = parity[kb] = 1
        gate(ka, [(0, 0), (0, 0), ka, ka], charge=False)
    occ = defaultdict(list)
    for h, (_, ports) in enumerate(gates):
        for j, k in enumerate(ports):
            occ[k].append((h, j))
    owner, color, je, ends, portid = [], [], [], {}, {}
    step = 2 * ((max(gap, 2) + 1) // 2)
    for k in keys:
        base = len(owner)
        length = step * (len(occ[k]) + 1) + 1
        if length % 2 != parity[k]:
            length += 1
        for i in range(length):
            owner.append(k)
            color.append(i % 2)
            if i:
                je.append((base + i - 1, base + i))
        ends[k] = (base, base + length - 1)
        for j, hj in enumerate(occ[k], 1):
            portid[hj] = base + step * j
    flex = set()
    for h, (anchor, ports) in enumerate(gates):
        f = len(owner)
        owner.append(anchor)
        color.append(1)
        flex.add(f)
        je += [(f, portid[h, j]) for j in range(4)]
    center = None
    if universal:
        for _ in range(3):
            f = len(owner)
            center = f if center is None else center
            owner.append(ka)
            color.append(1)
            flex.add(f)
            je += [(f, v) for v in ends[ka] + ends[kb]]
    assert len(owner) % 2 == 0
    assert all(color[v] != color[w] for v, w in je)
    ja = adjacency(len(owner), je)
    assert connected(ja) and max(map(len, ja)) <= 4
    assert all(len(ja[v]) == 4 for v in flex)
    assert all(sum(w not in flex for w in ja[v]) <= 2 for v in range(len(ja)) if v not in flex)
    return owner, color, je, flex, center, ts


def check_cut(built, rows):
    owner, _, je, flex, center, ts = built
    x = [rows[0][0] if i == -1 else rows[i][v] for i, v in owner]
    cross = [0] * len(owner)
    for v, w in je:
        if x[v] != x[w]:
            assert (v in flex) != (w in flex)
            cross[v] += 1
            cross[w] += 1
    # Rigid paths force equality; independent F is good iff each F
    # has at most one crossing edge (then defects are rigid-centered stars).
    good = all(cross[v] <= 1 for v in flex)
    assert sum(x) % 2 == xsum(rows[i][0] ^ rows[i][t] for i, t in enumerate(ts))
    return good, sum(x) % 2


def construct_label(n, color, je, flex, center, rng, pi, rows):
    """Literal signed incidence bits and loop labels; no parity oracle."""
    ja = adjacency(n, je)
    mismatch = [v for v in range(n) if len(ja[v]) % 2 != pi]
    assert len(mismatch) % 2 == 0
    rng.shuffle(mismatch)
    match = list(zip(mismatch[::2], mismatch[1::2]))
    base = je + match
    deg = [len(ns) for ns in adjacency(n, base)]
    B0 = sum((d - pi) // 2 for d in deg) % 2
    C = sum(color) % 2
    needS = (1 + B0 + C + len(flex)) % 2
    if not match and needS:
        return False
    sign = [0] * len(je) + [rng.randrange(2) for _ in match]
    if match:
        sign[-1] ^= xsum(sign) ^ needS
    neg = {v for v in range(n) if v not in flex and rng.randrange(2)}
    extra = (C ^ needS ^ (len(neg) % 2))
    if extra and not flex:
        v = next(iter(neg), 0)
        neg.symmetric_difference_update({v})
        extra = 0
    # U={center}; base middle parity after undoing flexible loop.
    half = [(d - pi) // 2 for d in deg]
    b = [color[v] ^ int(v == center) ^ int(v in flex) for v in range(n)]
    want = [b[v] ^ (half[v] % 2) for v in range(n)]
    bit = [0] * len(base)
    inc = [[] for _ in range(n)]
    for e, (v, w) in enumerate(base):
        inc[v].append((e, 0))
        inc[w].append((e, sign[e]))
        want[w] ^= sign[e]
    assert xsum(want) == 0
    parent = {0: (-1, -1)}
    todo = [0]
    for v in todo:
        for e, _ in inc[v]:
            if e >= len(je):
                continue
            u, w = je[e]
            w = u if w == v else w
            if w not in parent:
                parent[w] = (v, e)
                todo.append(w)
    assert len(todo) == n
    for v in reversed(todo[1:]):
        w, e = parent[v]
        bit[e] = want[v]
        want[w] ^= want[v]
    assert want[0] == 0
    def red(v):
        return sum(bit[e] ^ s for e, s in inc[v])
    assert all((half[v] + red(v)) % 2 == b[v] for v in range(n))
    # Fix all other incidences. Use the complete genuine rectangle only.
    cols = ja[center]
    emap = {tuple(sorted(vw)): e for e, vw in enumerate(je)}
    matrix = [[emap[tuple(sorted((v, w)))] for w in cols] for v in rows]
    p = sum((sum(bit[e] for e in rr) % 2) << j for j, rr in enumerate(matrix))
    m = color[center] ^ 1
    desired = m
    if center not in flex:
        cr = (half[center] + red(center) + 2 * int(center in neg)) % 4
        desired = cr ^ 2
    fixed = [red(w) - sum(bit[rr[j]] for rr in matrix) + half[w] for j, w in enumerate(cols)]
    a = [(desired - fixed[j] - (1 if w in flex else 2 * int(w in neg))) % 4
         for j, w in enumerate(cols)]
    masks, aa = reservoir(p, a, len(rows), center in flex)
    if aa != a:
        desired ^= 2
    for j, mask in enumerate(masks):
        for i, rr in enumerate(matrix):
            bit[rr[j]] = (mask >> i) & 1
    # Flexible loops contribute 1 or 3 modulo four, even with extra negative.
    r0 = [(half[v] + red(v)) % 4 for v in range(n)]
    extra_at = next(iter(flex)) if extra else -1
    loopbits = {}
    for v in flex:
        target = desired ^ 2 if v == center else (desired if v in cols else (r0[v] + 1) % 4)
        delta = (target - r0[v] - 2 * int(v == extra_at)) % 4
        assert delta in (1, 3)
        loopbits[v] = (delta - 1) // 2
    weight = [sum(1 + 2 * (bit[e] ^ s) for e, s in inc[v])
              + 4 * int(v in neg or v == extra_at)
              + (2 + 4 * loopbits[v] if v in flex else 0) for v in range(n)]
    assert all(weight[v] % 2 == pi for v in range(n))
    assert all(((weight[v] - pi) // 2) % 2 == (color[v] ^ int(v == center)) for v in range(n))
    assert all(weight[v] % 8 != weight[w] % 8 for v, w in je)
    assert (xsum(sign) + len(neg) + extra) % 2 == C
    assert (B0 + len(neg) + len(flex) + extra) % 2 == 1
    return True


def main():
    rng = random.Random(106)
    count = 0
    for r in (3, 5):
        for d in range(3, 6):
            for a in product(range(4), repeat=d):
                for p in range(1 << r):
                    if p.bit_count() % 2 == sum(a) % 2:
                        reservoir(p, list(a), r, r == 3)
                        count += 1
    print('exhaustive compatible rectangle targets:', count)
    checked = 0
    graphs = 0
    labels = 0
    for n in range(2, 6):
        ee = list(combinations(range(n), 2))
        for mask in range(1 << len(ee)):
            es = [e for j, e in enumerate(ee) if mask >> j & 1]
            adj = adjacency(n, es)
            if not connected(adj):
                continue
            graphs += 1
            # Every source assignment in designated copy; compare literal
            # defect graph criterion and parity to independent matching cut.
            built = build(n, es, gap=4, target=n-1)
            for x in product(range(2), repeat=n):
                good, odd = check_cut(built, [x])
                assert good == matching_cut(adj, x)
                assert odd == (x[0] ^ x[-1])
                checked += 1
            if graphs % 7 == 0:
                built = build(n, es, gap=4, universal=True)
                owner, color, je, flex, f, ts = built
                x = next((x for x in product(range(2), repeat=n) if x[0] == 0 and any(x) and matching_cut(adj,x)), None)
                if x is not None:
                    rr = [[0] * n for _ in ts]
                    rr[ts.index(next(t for t in ts if x[t]))] = x
                    assert check_cut(built, rr) == (True, 1)
                ns = set(adjacency(len(owner), je)[f])
                rows = [v for v in flex if set(adjacency(len(owner), je)[v]) == ns]
                assert len(rows) == 3
                for pi in (0, 1):
                    labels += construct_label(len(owner), color, je, flex, f, rng, pi, rows)
    print('connected source graphs:', graphs, 'literal designated assignments:', checked, 'universal reduction labels:', labels)
    # Independent random literal complete rectangles with additional edges,
    # arbitrary flexible status, signs and negative loops; both ambient parities.
    random_labels = 0
    for _ in range(500):
        d = rng.randrange(3, 15)
        fr = bool(rng.randrange(2))
        s = 3 if fr else 6
        a, b = s + rng.randrange(3), d + rng.randrange(3)
        b += (a + b) % 2
        n = a + b
        color = [0] * a + [1] * b
        je = [(v, w) for v in range(s) for w in range(a, a+d)]
        # Complete rectangle + random other genuine edges, never add to center.
        for v in range(1,a):
            for w in range(a,n):
                if (v,w) not in je and rng.randrange(4)==0:
                    je.append((v,w))
        adj = adjacency(n,je)
        for v in range(1,n):
            if not adj[v]:
                w = a if v<a else 1
                je.append((v,w))
        # Attach any separate extra component to an existing row/column.
        if not connected(adjacency(n,je)):
            for v in range(s,a):
                if (v,a) not in je: je.append((v,a))
            for w in range(a+d,n):
                if (1,w) not in je: je.append((1,w))
        flex = {v for v in range(1,n) if rng.randrange(3)==0}
        if fr: flex.add(0)
        rows = list(range(3)) if fr else list(range(1,6))
        for pi in (0,1):
            random_labels += construct_label(n,color,je,flex,0,rng,pi,rows)
    print('random literal normalized reservoir labels:', random_labels)

if __name__ == '__main__':
    main()
