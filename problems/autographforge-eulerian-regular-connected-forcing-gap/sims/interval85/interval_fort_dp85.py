"""Exact bounded-width fort DP for proper interval graphs (Python 3, stdlib)."""
from collections import defaultdict
from functools import lru_cache


def graph_steps(right, D):
    n = len(right)
    assert n > 0 and list(right) == sorted(right)
    by = defaultdict(list)
    left = 0
    for v, r in enumerate(right):
        assert v <= r < n
        while right[left] < v:
            left += 1
        assert 0 <= r-left <= D
        by[r].append((1 << (D+v-r), ((1 << (r-left+1))-1) << (D+left-r)))
    return [(tuple(by[i]), right[i]-i) for i in range(n)]


@lru_cache(maxsize=None)
def local_transitions(rules, D):
    tables = []
    for b in (0, 1):
        row = []
        for q in range(1 << D):
            w = q | (b << D)
            if any(not (w & v) and (w & nb).bit_count() == 1 for v, nb in rules):
                row.append(0)
            elif w and not w >> 1:
                row.append(-1)  # nonempty fort whose final bit just left the window
            else:
                row.append(1 << (w >> 1))
        tables.append(tuple(row))
    return tuple(tables)


@lru_cache(maxsize=500000)
def extend(rules, D, fort_states, seed):
    tables = local_transitions(rules, D)
    out = 0
    todo = fort_states
    while todo:
        bit = todo & -todo
        todo -= bit
        q = bit.bit_length()-1
        for row in tables[:1 if seed else 2]:
            nxt = row[q]
            if nxt < 0:
                return 0
            out |= nxt
    return out


def transfer(dp, steps, D):
    for rules, d in steps:
        nex = {}
        for (f, reach), c in dp.items():
            g = extend(rules, D, f, False)
            if g:
                key = (g, -2 if reach == -2 else max(-1, reach-1))
                nex[key] = min(c, nex.get(key, c))
            if reach == -2 or reach > 0:
                g = extend(rules, D, f, True)
                if g:
                    key = (g, d)
                    nex[key] = min(c+1, nex.get(key, c+1))
        dp = nex
    return dp


def answer(dp):
    return min(c for (f, reach), c in dp.items() if f == 1 and reach != -2)


def minimum_connected_forcing(right, D):
    return answer(transfer({(1, -2): 0}, graph_steps(right, D), D))


def normalize(dp):
    m = min(dp.values())
    return m, {k: v-m for k, v in dp.items()}


def periodic_endpoints(m):
    assert m >= 1
    right = [2, 4, 6, 7, 9]
    for i in range(m):
        b = 5+12*i
        R = ([5,5,6,7,7,8,8,9,11,13,14,16] if i < m-1 else
             [5,5,6,7,7,8,8,9,9,9])
        right.extend(b+x for x in R)
    return right


def certificate():
    D = 8
    steps = graph_steps(periodic_endpoints(3), D)
    pref, block, suffix = steps[:17], steps[17:29], steps[29:]
    single = graph_steps(periodic_endpoints(1), D)
    assert single == pref[:13]+suffix[8:]
    assert graph_steps(periodic_endpoints(2), D) == pref+suffix
    init = {(1, -2): 0}
    d0 = transfer(init, pref, D)
    d1 = transfer(d0, block, D)
    d2 = transfer(d1, block, D)
    assert answer(transfer(init, single, D)) == 5
    assert answer(transfer(d0, suffix, D)) == 10
    assert answer(transfer(d1, suffix, D)) == 15
    assert d2 == {k: v+5 for k,v in d1.items()}
    print('single cost: 5; prefix states:', len(d0), '; two-period cost: 10')
    print('D1:', len(d1), 'states, min', min(d1.values()), '; three-period cost: 15')
    print('D2:', len(d2), 'states, min', min(d2.values()), '; D2 = D1 + 5')
    # For all m>=3, exact DP costs increase by 5 when another block is inserted.


if __name__ == '__main__':
    certificate()
