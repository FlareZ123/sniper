"""Exact pointwise matching / maximum-degree checks; diagnostics, not a census."""
from collections import Counter
from fractions import Fraction as F
import nb_universal_tree82 as base

_original = base.pointwise
visits = contracted = 0


def checked(n, pairs, loops, xs, ids, cond=None):
    global visits, contracted
    out = _original(n, pairs, loops, xs, ids, cond)
    beta, d, _ = base.degrees(n, pairs, loops, xs)
    delta = beta.copy()
    for i in ids:
        u, v = pairs[i]
        delta[u] += 1
        delta[v] += 1
    S, used = set(), set()
    for i, u, v, s, w, z, a, b, c, A, B in out[-1]:
        if min(delta[u], delta[v]) < 3 or not (a + b):
            continue
        ou, ov = d[u] - delta[u], d[v] - delta[v]
        hu = F(a, delta[u]*d[u]) if not loops[u] else F(0)
        hv = F(b, delta[v]*d[v]) if not loops[v] else F(0)
        if hu + hv < c*(1-w):
            continue
        assert 2*a > ou and 2*b > ov and min(delta[u], delta[v]) == 3
        assert a >= 1 and b >= 1 and not ({u,v} & used)
        assert delta[u]+delta[v]-2 <= max(d[u], d[v])
        used.update((u,v)); S.add(i)
    assert len(S) == out[9] and out[10] <= 2
    nn, E, XX = base.contract_tree(n, pairs, ids, S, xs)
    actual = list(map(len, XX))
    for u,v in E:
        actual[u] += 1; actual[v] += 1
    assert max(actual) <= max(d)
    visits += 1; contracted += len(S)
    return out


def two_contractions():
    # Four successive centers and six long branches. Two cuts have half the
    # port mass on each side, with many omitted incidences at both endpoints.
    E = [(0,1),(1,2),(2,3)]; branches = []; n = 4
    for v in (0,0,1,2,3,3):
        chain = list(range(n,n+15)); n += 15
        E.append((v,chain[0])); E += list(zip(chain,chain[1:]))
        branches.append(chain)
    pairs = E.copy()
    for u, targets in ((0,branches[2]),(1,branches[0]+branches[1]),
                       (2,branches[4]+branches[5]),(3,branches[3])):
        pairs += [(u,v) for v in targets]
    pairs.append((branches[2][-1],branches[3][-1]))
    deg = Counter(v for e in pairs for v in e)
    xs = [[F(0)]*max(0,3-deg[v]) for v in range(n)]
    for j in (0,1,4,5): xs[branches[j][-1]].append(F(1,4))
    # A direct simple bridgeless kernel: every tree edge is crossed by a chord.
    assert len(set(tuple(sorted(e)) for e in pairs)) == len(pairs)
    for i in range(len(pairs)):
        assert len(base.components(n,pairs[:i]+pairs[i+1:])) == 1
    out = checked(n,pairs,[0]*n,xs,tuple(range(len(E))))
    assert out[9] == 2 and out[10] == 2
    print('PASS simultaneous disjoint contractions:',out[9], 'on',n,'retained vertices')


if __name__ == '__main__':
    base.pointwise = checked
    base.main()
    two_contractions()
    print('PASS matching and cap:',visits,'trees;',contracted,'contracted-edge visits')
