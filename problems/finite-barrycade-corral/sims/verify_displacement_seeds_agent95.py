#!/usr/bin/env python3
"""Independent integer replay of literal A95 Lean displacement seeds."""
import ast
import gzip
from itertools import accumulate
from pathlib import Path
import re
import sys


def load(path):
    with gzip.open(path, 'rt') as f:
        text = f.read()
    return {int(h): ast.literal_eval(a) for h, a in re.findall(
        r'def seed(\d+) : List \(List Nat\) := (\[\n.*?\n\])', text, re.S)}


def check(a):
    h = len(a) + 1
    assert h % 2 == 0
    assert all(sorted(p) == list(range(h)) for p in a)
    for i in range(h):
        ds = [abs(a[t][(i-t) % h] - (i-t) % h) for t in range(h-1)]
        assert sorted(ds) == list(range(1, h))
    return h


def product(a, b):
    h, k = len(a)+1, len(b)+1
    c = []
    for t in range(h*k-1):
        u, v = divmod(t, k)
        c.append([(k*a[u][z]+e if v == k-1 else k*(h-1-z)+b[v][e])
                  for z in range(h) for e in range(k)])
    assert check(c) == h*k
    return c


def verify_geometry(a, extra=0):
    h = check(a)
    L = 2*h
    width = h*(L-1)
    n = L + extra
    W = n*(n+1)//2
    fence_joints = set()
    aligned_joints = set()
    for i in range(h):
        r = []
        x = i
        assert x not in fence_joints
        fence_joints.add(x)
        for t in range(h-1):
            s = (i-t) % h
            origin = t*(L+1)
            assert x == origin+s
            y = origin+h+a[t][s]
            z = origin+L+s
            r.extend([y-x,z-y])
            assert y not in fence_joints and z not in fence_joints
            fence_joints.update([y,z])
            x = z
            if s == 0:
                x += h
                r.append(h)
                assert x not in fence_joints
                fence_joints.add(x)
        if i == h-1:
            x += h
            r.append(h)
            assert x not in fence_joints
            fence_joints.add(x)
        assert x == i+width and sorted(r) == list(range(1,L))
        if i:
            k = next(k for k in range(len(r)-1) if {r[k],r[k+1]} == {i,L-i})
            r[k:k+2] = [L]
            r.insert(0,i)
        r.extend(range(L+1,n+1))
        r.append(L-i)
        assert sorted(r) == list(range(1,n+1)) and sum(r) == W
        for x in list(accumulate(r))[:-1]:
            assert 0 < x < W and x not in aligned_joints
            aligned_joints.add(x)
    assert fence_joints == set(range(width+h))
    assert len(aligned_joints) == h*(n-1)


def main():
    p = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).parent.parent/'formal'/'DisplacementSeeds95.lean.gz'
    seeds = load(p)
    assert set(seeds) == {34,38,42}
    for h, a in seeds.items():
        assert check(a) == h
        verify_geometry(a)
        verify_geometry(a, extra=5)
        verify_geometry(product(a,[[1,0]]))
        verify_geometry(product([[1,0]],a))
        print(f'PASS height {h}: exact array; orders {2*h}, {2*h+5}; both product orders at height {2*h}')
    print('All literal full-array and geometry checks passed.')


if __name__ == '__main__':
    main()
