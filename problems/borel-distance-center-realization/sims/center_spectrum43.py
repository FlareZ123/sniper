"""Exact missing-distance spectrum of a finite union of bounded real intervals.

All coordinates are rational, endpoint flags are exact.  The analytic formula
also works over any effectively ordered field.  No sampling is used by spectrum.
Run `python center_spectrum43.py` for deterministic self-tests.
"""
from dataclasses import dataclass
from fractions import Fraction as Q
from itertools import product


@dataclass(frozen=True)
class Interval:
    a: Q
    b: Q
    left: bool = True
    right: bool = True

    def __post_init__(self):
        object.__setattr__(self, "a", Q(self.a))
        object.__setattr__(self, "b", Q(self.b))
        if self.a > self.b or (self.a == self.b and not (self.left and self.right)):
            raise ValueError("empty interval")

    def has(self, x):
        return (self.a < x or self.a == x and self.left) and (
            x < self.b or x == self.b and self.right)


def union(intervals):
    out = []
    for i in sorted(intervals, key=lambda x: (x.a, not x.left, x.b, not x.right)):
        if not out:
            out.append(i)
            continue
        j = out[-1]
        if i.a < j.b or i.a == j.b and (i.left or j.right):
            b = max(i.b, j.b)
            right = (i.b == b and i.right) or (j.b == b and j.right)
            left = j.left or (i.a == j.a and i.left)
            out[-1] = Interval(j.a, b, left, right)
        else:
            out.append(i)
    return out


def bounds(lower, upper):
    """Intersect scalar half-lines; flag True means equality allowed."""
    a = max(x for x, _ in lower)
    b = min(x for x, _ in upper)
    left = all(flag for x, flag in lower if x == a)
    right = all(flag for x, flag in upper if x == b)
    if a < b or a == b and left and right:
        return Interval(a, b, left, right)
    return None


def triple(i, j, l):
    """Projection onto t>0 of x-t in i, x+t in j, x in l."""
    return bounds([
        (Q(0), False),
        (l.a - i.b, l.left and i.right),
        (j.a - l.b, j.left and l.right),
        ((j.a - i.b) / 2, j.left and i.right),
    ], [
        (l.b - i.a, l.right and i.left),
        (j.b - l.a, j.right and l.left),
        ((j.b - i.a) / 2, j.right and i.left),
    ])


def spectrum(holes):
    """Return the normalized interval union D(H) exactly."""
    h = union(holes)
    gaps = [Interval(i.b, j.a, not i.right, not j.left)
            for i, j in zip(h, h[1:])]
    pieces = []
    for k, l in enumerate(gaps):
        for i in h[:k+1]:
            for j in h[k+1:]:
                d = triple(i, j, l)
                if d is not None:
                    pieces.append(d)
    return union(pieces)


def direct_membership(holes, t):
    """Independent exact one-dimensional cell test at one fixed t."""
    if t <= 0 or not holes:
        return False
    ends = sorted({z + shift for h in holes for z in (h.a, h.b)
                   for shift in (-t, Q(0), t)})
    probes = ends + [(a+b)/2 for a, b in zip(ends, ends[1:])]
    def H(x):
        return any(h.has(x) for h in holes)
    return any(H(x-t) and H(x+t) and not H(x) for x in probes)


def self_test():
    pt = lambda x: Interval(x, x)
    assert spectrum([pt(0), pt(2), pt(4)]) == [pt(1)]
    assert spectrum([pt(0), pt(2), pt(4), pt(6)]) == [pt(1), pt(3)]
    assert spectrum([pt(0), pt(2), pt(6)]) == [pt(1), pt(2), pt(3)]
    # Any single missing interval, with arbitrary endpoint flags.
    for l, r in product([False, True], repeat=2):
        for a,b in [(1,2),(1,10),(Q(3,2),Q(7,3))]:
            d = Interval(a,b,l,r)
            assert spectrum([Interval(-b,-a,r,l), d]) == [d]
    # Direct cell-test comparison for all 16 endpoint choices of two intervals,
    # and all 64 choices for three intervals, including touching open gaps.
    cases = 0
    for coords in [((0,1),(3,4)),((0,1),(1,3)),((0,2),(4,5),(7,8)),
                   ((0,1),(1,2),(3,4)),((0,2),(3,8),(10,11))]:
        for flags in product([False,True],repeat=2*len(coords)):
            h = [Interval(a,b,flags[2*i],flags[2*i+1])
                 for i,(a,b) in enumerate(coords)]
            s = spectrum(h)
            for t in (Q(n,4) for n in range(1,49)):
                assert any(j.has(t) for j in s) == direct_membership(h,t), (h,t,s)
                cases += 1
    print(f"PASS: exact interval projection, {cases} independent fixed-distance checks")


if __name__ == '__main__':
    self_test()
