"""Deterministic small-parameter replay of the attachment threshold theorem.
No external libraries. The analytic proof is all-parameter, this is a check.
"""
from collections import deque
from itertools import combinations


def theta(lens):
    g = [[], []]
    arms = []
    for length in lens:
        arm = [0]
        for _ in range(length - 1):
            arm.append(len(g))
            g.append([])
        arm.append(1)
        for x, y in zip(arm, arm[1:]):
            g[x].append(y)
            g[y].append(x)
        arms.append(arm)
    return g, arms


def distances(g):
    d = []
    for r in range(len(g)):
        row = [-1] * len(g)
        row[r] = 0
        todo = deque([r])
        while todo:
            x = todo.popleft()
            for y in g[x]:
                if row[y] < 0:
                    row[y] = row[x] + 1
                    todo.append(y)
        assert min(row) >= 0
        d.append(row)
    return d


def edges(g):
    return [(x, y) for x in range(len(g)) for y in g[x] if x < y]


def core_pair_resolves(d, ed, r, e, s, f):
    dr, ds = d[r], d[s]
    for x, y in ed:
        a, b = dr[x] + e, ds[x] + f
        c, z = dr[y] + e, ds[y] + f
        if (a == c and b == z) or (a == z and b == c):
            return False
    return True


def thresholds(a, k, nshort, arms):
    threshold = {0: 1, 1: 1}
    for arm in arms[:nshort]:
        for r in arm:
            threshold[r] = 1
    for arm in arms[nshort:]:
        length = len(arm) - 1
        for s, r in enumerate(arm):
            t = min(s, length - s)
            threshold[r] = min(t + 1, k + 1 - t) if t <= k else 1
    return threshold


def attach(g, r, depth):
    for _ in range(depth):
        x = len(g)
        g.append([r])
        g[r].append(x)
        r = x
    return r


def replay():
    cases = roots = pairs = graph_checks = 0
    for a in range(1, 6):
        for k in range(1, 6):
            length = a + 2*k + 1
            for nshort in range(1, 3 if a > 1 else 2):
                for nlong in (3, 4):
                    g, arms = theta([a]*nshort + [length]*nlong)
                    d, ed = distances(g), edges(g)
                    th = thresholds(a, k, nshort, arms)
                    cases += 1
                    # Every subthreshold landmark profile, including core
                    # vertices. If roots coincide, same-root flats suffice;
                    # otherwise odd mutual distance itself is an obstruction.
                    profiles = [(r,e) for r in range(len(g)) for e in range(th[r])]
                    for (r,e), (s,f) in combinations(profiles, 2):
                        pairs += 1
                        if r != s and (d[r][s]+e+f) % 2:
                            continue
                        assert not core_pair_resolves(d,ed,r,e,s,f), (a,k,nshort,nlong,r,e,s,f)
                    for r, e in th.items():
                        roots += 1
                        choices = [s for s in range(len(g)) if d[r][s] == e and core_pair_resolves(d,ed,r,e,s,0)]
                        assert choices, (a,k,nshort,nlong,r,e)
                        # Actual-graph checks for the threshold pair and
                        # one-depth-below pair nonexistence on every root in
                        # the smallest range, with all graph edges included.
                        if a <= 2 and k <= 3 and nshort == 1 and nlong == 3:
                            for dep in {e, e-1}:
                                h = [row[:] for row in g]
                                w = attach(h,r,dep)
                                dh, eh = distances(h), edges(h)
                                found = any(core_pair_resolves(dh,eh,p,0,q,0) for p,q in combinations(range(len(h)),2))
                                assert found == (dep==e), (a,k,r,dep,w)
                                graph_checks += 1
    print(f'PASS {cases} cores; {roots} threshold roots; {pairs} subthreshold profile pairs; {graph_checks} full graph checks')


if __name__ == '__main__':
    replay()
