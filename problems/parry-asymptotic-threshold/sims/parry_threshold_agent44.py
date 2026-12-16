"""Finite diagnostics for the analytic proof of Parry Conjecture 29.
No external libraries. Root intervals and inequalities are exact rational.
The exhaustive all-m theorem does not depend on these finite diagnostics.
"""
from fractions import Fraction
from itertools import product


def valid(t):
    return all(t[i:] + (0,) * i < t for i in range(1, len(t)))


def root_interval(t, bits=48):
    B = 1 << bits
    lo, hi = B, 2 * B
    def sign(A):
        acc, power = 1, 1
        for digit in t:
            power *= B
            acc = acc * A - digit * power
        return acc
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if sign(mid) <= 0:
            lo = mid
        else:
            hi = mid
    assert sign(lo) <= 0 <= sign(hi)
    return Fraction(lo, B), Fraction(hi, B)


def orbit(t):
    D = t[:-1] + (2,)
    p, seen, rewards = (0, 1), {}, []
    while p not in seen:
        seen[p] = len(rewards)
        i, j = p
        a, b = D[i], D[j]
        rewards.append(min(a, b))
        if a == b:
            p = (i + 1, j + 1)
        elif a < b:
            p = (0, i + 1)
        else:
            p = (0, j + 1)
        p = tuple(sorted(p))
    k = seen[p]
    return rewards[:k], rewards[k:]


def discounted(o, z):
    u, v = o
    return sum(c / z**i for i, c in enumerate(u, 1)) + sum(c / z**i for i, c in enumerate(v, len(u)+1)) / (1 - z**(-len(v)))


def digit_checks(max_m=18):
    count, nonsparse = 0, 0
    for m in range(3, max_m+1):
        sparse = (1,) + (0,) * (m-2) + (1,)
        a_lo, a_hi = root_interval(sparse)
        target_hi = (a_hi-1)/(2-a_hi)
        found = 0
        for x in product((0,1), repeat=m-2):
            t = (1,) + x + (1,)
            if not valid(t):
                continue
            found += 1
            lo, hi = root_interval(t)
            o = orbit(t)
            assert discounted(o,hi) > hi-1, (m,t,o)
            if t == sparse:
                assert o == ([], [0]*(m-2)+[1])
            else:
                nonsparse += 1
                j = t.index(1,1)
                assert 2*j <= m-1
                assert discounted(o,hi) > target_hi, (m,t,o)
                if m >= 4:
                    assert lo-1 > target_hi, (m,t,lo,target_hi)
        count += found
        print('m',m,'admissible',found,flush=True)
    print('PASS exact digit-orbit checks',count,'non-sparse',nonsparse)


def phi(w,m):
    out = []
    for c in w:
        if c == 0: out.extend((0,1))
        elif c == m-1: out.append(0)
        else: out.append(c+1)
    return bytes(out)


def sparse_checks(max_m=12, length=20000, max_factor=64):
    pairs = 0
    for m in range(2,max_m+1):
        u = b'\x00'
        while len(u) < length:
            u = phi(u,m)
        u = u[:length]
        w, r, level = b'\x00', b'\x00', 0
        expected = {}
        while len(w) <= max_factor:
            expected[w] = len(r)
            level += 1
            w = phi(w,m) + (b'\x00' if level % (m-1) == 0 else b'')
            r = phi(r,m)
        actual = set()
        for k in range(1,max_factor+1):
            ext = {}
            for i in range(1,len(u)-k):
                v = u[i:i+k]
                L,R = ext.get(v,(0,0))
                ext[v] = L | (1 << u[i-1]), R | (1 << u[i+k])
            actual.update(v for v,(L,R) in ext.items() if L.bit_count()>1 and R.bit_count()>1)
        assert actual == set(expected), (m, actual-set(expected),set(expected)-actual)
        for w,minimum in expected.items():
            pos=[]; i=u.find(w)
            while i >= 0:
                pos.append(i);i=u.find(w,i+1)
            assert len(pos)>1 and min(b-a for a,b in zip(pos,pos[1:])) == minimum, (m,w,minimum)
        pairs += len(expected)
        print('m',m,'bispecial factors',len(expected),'PASS',flush=True)
    print('PASS exact prefix diagnostics',pairs,'bispecial factors')


if __name__ == '__main__':
    digit_checks()
    sparse_checks()
