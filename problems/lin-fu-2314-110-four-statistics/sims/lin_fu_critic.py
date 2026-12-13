from collections import Counter
from itertools import permutations, product


def records(xs, low=True):
    n = 0
    b = None
    for x in reversed(xs):
        if b is None or (x < b if low else x > b):
            b = x
            n += 1
    return n


def istats(e):
    z = e.count(0)
    saturated = [i for i, x in enumerate(e, 1) if x == i-1]
    m = next(i for i in range(1, len(e)+1) if i not in e)
    return z, len(saturated), records(e), len(e)-len(set(e)), saturated[-1], m


def pstats(p):
    tops = [y for x, y in zip(p, p[1:]) if x < y]
    return records(p), records(p[::-1]), records(p, False), len(tops), p[0], min(tops)-1 if tops else len(p)


def avoids_perm(p):
    for i in range(len(p)-3):
        if p[i] < p[i+1]:
            for j in range(i+2, len(p)-1):
                if p[j] < p[i] and max(p[j+1:]) > p[i+1]:
                    return False
    return True


def avoids_inv(e):
    return all(not (e[i] == e[j] > e[k]) for i in range(len(e)) for j in range(i+1, len(e)) for k in range(j+1, len(e)))


def shift(t):
    x, ch = t
    return x+1, tuple(map(shift, ch))


def children(e, t):
    _, ch = t
    ch = tuple(map(shift, ch))
    k = len(ch)
    zeros = [i for i, x in enumerate(e) if x == 0]
    assert len(zeros) == k
    def lift(keep):
        return (0,) + tuple(x+1 if x else int(i not in keep) for i, x in enumerate(e))
    yield lift(set(zeros)), (0, ((1, ()),) + ch)
    for j in range(1, k+1):
        b = k-j+1
        for i in range(1, j+1):
            if i == 1:
                keep = set(zeros[:j-1])
            else:
                h = j-i+1
                keep = set(zeros[:j]) - {zeros[h-1]}
            yield lift(keep), (0, ch[:i-1] + ((1, ch[i-1:i-1+b]),) + ch[i-1+b:])


def tstats(t):
    leaves = []
    marked = 0
    p = dep = None
    first_path_unary = []
    def visit(t, parent, depth, is_first):
        nonlocal marked, p, dep
        x, ch = t
        if not ch:
            leaves.append(x)
            if p is None or x > p[0]:
                p = (x, parent+1)
                dep = depth
            return
        if x and (len(ch) >= 2 or not leaves or leaves[-1] < x):
            marked += 1
        if len(ch) == 1 and is_first:
            first_path_unary.append(x)
        for i, child in enumerate(ch):
            visit(child, x, depth+1, is_first and i == 0)
    visit(t, -1, 0, True)
    assert leaves == sorted(leaves)
    return (len(t[1]), dep, 1+marked, len(leaves)-1, p[1], leaves[0]), first_path_unary


def singleton_record_values(e):
    return {x for i, x in enumerate(e) if x > 0 and e.count(x) == 1 and all(y > x for y in e[i+1:])}


def truncation(e, d):
    k, _, _, _, _, f = istats(e)
    return int(d > 0 and k == 1) + sum(a < min(d, f) for a in singleton_record_values(e))


def main(limit=8):
    pair = {(0,): (0, ((1, ()),))}
    for n in range(1, limit+1):
        ep = [e for e in product(*(range(i) for i in range(1, n+1))) if avoids_inv(e)]
        pp = [p for p in permutations(range(1, n+1)) if avoids_perm(p)]
        assert set(pair) == set(ep)
        assert len(set(pair.values())) == len(pair)
        assert Counter(map(pstats, pp)) == Counter(map(istats, ep))
        for e, t in pair.items():
            s, unary = tstats(t)
            assert s == istats(e), (n,e,t,s,istats(e))
            for d in range(n+1):
                assert truncation(e,d) == sum(a<d for a in unary)
                assert sum(0 < a <= d for a in unary) == sum(a <= min(d,s[-1]-1) for a in singleton_record_values(e))
        for d in range(n+1):
            pcut = Counter((s[1],s[3],s[4],sum(x>d for i,x in enumerate(p) if all(y<x for y in p[i+1:]))) for p in pp if (s:=pstats(p))[-1]>=d)
            ecut = Counter((s[1],s[3],s[4],s[2]-truncation(e,d)) for e in ep if (s:=istats(e))[-1]>=d)
            assert pcut == ecut, (n,d,pcut-ecut,ecut-pcut)
        print(n, len(pair), len(Counter(map(istats, ep))), 'PASS', flush=True)
        if n<limit:
            nxt = {}
            for e,t in pair.items():
                for E,T in children(e,t):
                    assert E not in nxt
                    nxt[E] = T
            pair=nxt

if __name__ == '__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 8)
