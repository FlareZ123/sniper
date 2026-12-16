#!/usr/bin/env python3
"""Exact finite diagnostics for heterogeneous jump retention (stdlib only).

The infinite measure decomposition and stationary shifted-set arguments are
proved in the companion manuscript. This checks finite arithmetic, cuts,
phase-path bookkeeping, and exact completions without numerical tolerances.
"""
from collections import defaultdict, deque
from fractions import Fraction as F
from heapq import heappush, heappop
from itertools import product
from math import lcm
from random import Random

rng = Random(521259)


class Mixed:
    def __init__(self, base, digits):
        self.base, self.alph = base, digits

    def spec(self, i):
        j = i % len(self.base)
        return self.base[j], self.alph[j]

    def digits(self, n):
        out = []
        while n:
            b, a = self.spec(len(out))
            ds = [d for d in a if (n-d) % b == 0]
            if not ds:
                return None
            assert len(ds) == 1
            out.append(ds[0])
            n = (n-ds[0]) // b
        return out

    def ev(self, ds):
        n, q = 0, 1
        for i, d in enumerate(ds):
            n += d*q
            q *= self.spec(i)[0]
        return n

    def sample(self, width=3):
        while True:
            n = self.ev([rng.choice(self.spec(i)[1]) for i in range(width)])
            if n > 0:
                return n

    def modulus(self, s):
        q, i = 1, 0
        while q <= 3*s:
            q *= self.spec(i)[0]
            i += 1
        return q, i

    def allowed_residue(self, n, length):
        for i in range(length):
            b, a = self.spec(i)
            ds = [d for d in a if (n-d) % b == 0]
            if not ds:
                return False
            n = (n-ds[0]) // b
        return True

    def closing_label(self, s, p):
        # d is a positive high-digit sum divisible by p, so d-s is allowed.
        assert self.digits(s) is not None
        q, i = 1, 0
        while q <= 3*s:
            q *= self.spec(i)[0]
            i += 1
        seen = {0: 0}
        d = 0
        while True:
            b, a = self.spec(i)
            if max(a) > 0:
                d += max(a)*q
                r = d % p
                if r in seen:
                    j = d-seen[r]-s
                    assert j > 0 and (s+j) % p == 0
                    assert self.digits(j) is not None
                    return j
                seen[r] = d
            q *= b
            i += 1


def make_mixed():
    ds, bs = [], []
    for _ in range(rng.randrange(1, 4)):
        a = rng.randrange(1, 5)
        pos = [i for i in range(1, a) if rng.randrange(2)] + [a]
        ds.append(sorted([-i for i in pos] + [0] + pos))
        bs.append(3*a+rng.randrange(1, 5))
    return Mixed(bs, ds)


def exit_path(states, increments, deficits):
    """Dijkstra on the finite digit graph. Exit sentinel None."""
    best = {0: 0}
    todo = [(0, 0, ())]
    result = None
    while todo:
        cost, z, word = heappop(todo)
        if best[z] != cost:
            continue
        for k, e in enumerate(increments):
            v, nc = z+e, cost+deficits[k]
            nw = word+(k,)
            if v not in states:
                if result is None or nc < result[0]:
                    result = nc, nw
            elif v not in best or nc < best[v]:
                best[v] = nc
                heappush(todo, (nc, v, nw))
    return result


def all_counts(deficits, budget, i=0, prefix=()):
    """All multisets of strict total cost below budget; positive costs."""
    if i == len(deficits):
        yield prefix
    else:
        for n in range((budget-1)//deficits[i]+1):
            yield from all_counts(deficits, budget-n*deficits[i], i+1, prefix+(n,))


def maxflow(rows, cols, allowed):
    n = len(rows)
    adj = defaultdict(list)
    cap = defaultdict(int)
    source, sink = 2*n, 2*n+1
    def add(u,v,c):
        if v not in adj[u]:
            adj[u].append(v)
            adj[v].append(u)
        cap[u,v] += c
    for i, x in enumerate(rows):
        add(source, i, x)
    for j, x in enumerate(cols):
        add(n+j, sink, x)
    for i,j in allowed:
        add(i, n+j, sum(rows))
    out = 0
    while True:
        prev = {source: -1}
        q = deque([source])
        while q and sink not in prev:
            u = q.popleft()
            for v in adj[u]:
                if v not in prev and cap[u,v] > 0:
                    prev[v] = u
                    q.append(v)
        if sink not in prev:
            return out
        v, aug = sink, sum(rows)
        while v != source:
            u = prev[v]
            aug = min(aug, cap[u,v])
            v = u
        v = sink
        while v != source:
            u = prev[v]
            cap[u,v] -= aug
            cap[v,u] += aug
            v = u
        out += aug


def forbidden_witness(mix, labels, deficits, D, word):
    # The first raw exit can never be repaired by carrying.
    raw = defaultdict(int)
    pos = [0]
    ws = []
    for k in word:
        pos.append(pos[-1]+labels[k])
        ws.append(deficits[k])
        for i,e in enumerate(mix.digits(labels[k])):
            raw[i] += e
        if any(z not in mix.spec(i)[1] for i,z in raw.items()):
            break
    else:
        raise AssertionError('no raw exit')
    s = pos[-1]
    assert sum(ws) < D and mix.digits(s) is None
    q, length = mix.modulus(s)
    assert not mix.allowed_residue(-s, length) and q > s
    # Residual bipartite matching after mandatory retained path edges.
    rows = ws + [D]
    cols = [D] + ws
    allowed = [(i,j) for i,x in enumerate(pos) for j,y in enumerate(pos)
               if mix.allowed_residue(y-x, length)]
    assert (len(pos)-1,0) not in allowed
    assert maxflow(rows, cols, allowed) < sum(rows)


def phase_completion(mix, labels, deficits, D):
    # Random compatible partial flows on a finite cyclic pmp system.
    p = rng.randrange(2, 9)
    mu = [rng.randrange(1, 5) for _ in range(p)]
    row, col = mu.copy(), mu.copy()
    sig = defaultdict(int)
    choices = [(k,x) for k in range(len(labels)) for x in range(p)]
    rng.shuffle(choices)
    for k,x in choices:
        y = (x+labels[k]) % p
        a = rng.randrange(min(row[x],col[y])+1)
        sig[k,x] = a
        row[x] -= a
        col[y] -= a
    # Each phase cell has mass mu[x], the phase measure scaled by D.
    incoming, outgoing = defaultdict(int), defaultdict(list)
    retained = defaultdict(int)
    for (k,x), a in sig.items():
        if not a:
            continue
        for t in range(D-deficits[k]):
            y = ((x+labels[k]) % p, t+deficits[k])
            outgoing[x,t].append((k,y,a))
            incoming[y] += a
            retained[k,x] += a
    vertices, projected, full = defaultdict(F), defaultdict(F), defaultdict(F)
    paths = 0
    def recurse(y, mass, nodes, word):
        nonlocal paths
        x,t = y
        out = outgoing[y]
        q = sum(a for _,_,a in out)
        assert q <= mu[x]
        stop = mass*F(mu[x]-q, mu[x])
        if stop:
            paths += 1
            for u in nodes:
                vertices[u] += stop
            s = 0
            for (k,u) in zip(word,nodes):
                projected[k,u[0]] += stop
                full[labels[k],u[0]] += stop
                s += labels[k]
            assert sum(deficits[k] for k in word) < D
            assert mix.digits(s) is not None
            j = mix.closing_label(s,p)
            assert (x+j) % p == nodes[0][0]
            full[j,x] += stop
        for k,z,a in out:
            assert z[1] > t # this diagnostic uses positive deficits
            recurse(z, mass*F(a,mu[x]), nodes+(z,), word+(k,))
    for x in range(p):
        for t in range(D):
            y = (x,t)
            birth = mu[x]-incoming[y]
            assert birth >= 0
            if birth:
                recurse(y,F(birth),(y,),())
    assert all(vertices[x,t] == mu[x] for x in range(p) for t in range(D))
    assert dict(projected) == {key:F(a) for key,a in retained.items() if a}
    src, dst = defaultdict(F), defaultdict(F)
    for (k,x), a in full.items():
        src[x] += a
        dst[(x+k)%p] += a
        assert k>0 and mix.digits(k) is not None
    assert all(src[x] == dst[x] == D*mu[x] for x in range(p))
    return paths


def stationary_remainder_example():
    # A finite excessive measure with a nonzero invariant remainder and an
    # unbounded transient path length (self-loops before killing).
    nu = (F(2), F(2), F(2))
    def P(v):
        a,b,c = v
        return a,b/2,b/4+c/4
    delta = tuple(a-b for a,b in zip(nu,P(nu)))
    assert delta == (0,1,1)
    acc = [F(0)]*3
    current, remaining = delta, nu
    for _ in range(48):
        acc = [a+b for a,b in zip(acc,current)]
        current, remaining = P(current),P(remaining)
        assert all(a+b==c for a,b,c in zip(acc,remaining,nu))
    invariant = (F(2),F(0),F(0))
    assert P(invariant)==invariant and remaining[0]==2
    assert remaining[1]+remaining[2] < F(1,10**12)
    # Exact potential equation (nu-invariant) = delta+P(nu-invariant).
    potential = tuple(a-b for a,b in zip(nu,invariant))
    assert tuple(a+b for a,b in zip(delta,P(potential)))==potential


def main():
    vectors = multisets = cuts = completions = paths = 0
    for _ in range(1400):
        mix = make_mixed()
        labels = sorted({mix.sample(rng.randrange(1,4)) for _ in range(rng.randrange(1,5))})
        ds = [mix.digits(k) for k in labels]
        D = rng.randrange(2,8)
        # Mix feasible high losses with boundary/violating low losses.
        w = [rng.randrange(1,D+1) for _ in labels]
        results = []
        for i in range(max(map(len,ds))):
            inc = [d[i] if i<len(d) else 0 for d in ds]
            q = exit_path(mix.spec(i)[1],inc,w)
            if q is not None:
                results.append(q)
        bad = min(results) if results else None
        feasible = bad is None or bad[0]>=D
        all_sums_allowed = True
        all_raw_allowed = True
        for ns in all_counts(w,D):
            multisets += 1
            s = sum(n*k for n,k in zip(ns,labels))
            raw = [sum(n*(d[i] if i<len(d) else 0) for n,d in zip(ns,ds))
                   for i in range(max(map(len,ds)))]
            all_sums_allowed &= mix.digits(s) is not None
            all_raw_allowed &= all(z in mix.spec(i)[1] for i,z in enumerate(raw))
        assert feasible == all_sums_allowed == all_raw_allowed
        vectors += 1
        if feasible:
            paths += phase_completion(mix,labels,w,D)
            completions += 1
        else:
            forbidden_witness(mix,labels,w,D,bad[1])
            cuts += 1
    # Zero-cost cycles cannot fool the finite digit shortest-path test.
    for _ in range(200):
        mix = make_mixed(); k = mix.sample(3)
        ds = mix.digits(k)
        i = next(i for i,d in enumerate(ds) if d)
        cost, word = exit_path(mix.spec(i)[1],[ds[i]],[0])
        assert cost == 0
        forbidden_witness(mix,[k],[0],1,word)
        cuts += 1
    stationary_remainder_example()
    print(f'vectors={vectors} multisets={multisets} forbidden_maxflow_cuts={cuts} '
          f'exact_phase_completions={completions} terminated_paths={paths} '
          f'potential_telescopes=48 PASS')


if __name__ == '__main__':
    main()
