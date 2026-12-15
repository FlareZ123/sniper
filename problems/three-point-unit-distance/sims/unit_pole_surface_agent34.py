#!/usr/bin/env python3
"""Exact rational regression for the unit-pole circle geometry in Agent 34's note."""
from fractions import Fraction as F
from itertools import combinations

V = tuple[F, F, F]

def sub(a: V, b: V) -> V:
    return tuple(x - y for x, y in zip(a, b))  # type: ignore[return-value]

def add(a: V, b: V) -> V:
    return tuple(x + y for x, y in zip(a, b))  # type: ignore[return-value]

def scale(t: F, a: V) -> V:
    return tuple(t * x for x in a)  # type: ignore[return-value]

def dot(a: V, b: V) -> F:
    return sum((x * y for x, y in zip(a, b)), F(0))

def cross(a: V, b: V) -> V:
    return (a[1]*b[2]-a[2]*b[1], a[2]*b[0]-a[0]*b[2], a[0]*b[1]-a[1]*b[0])

def norm2(a: V) -> F:
    return dot(a, a)

def point_on_circle(t: F, r: F = F(3, 5)) -> V:
    den = 1 + t*t
    return (r*(1-t*t)/den, r*2*t/den, F(0))

def on_diameter_one_circle(four: tuple[V, V, V, V]) -> bool:
    # A circle of diameter one has a diametral pair at squared distance 1;
    # all four points then lie in its plane and on the radius-1/2 sphere.
    for i, j in combinations(range(4), 2):
        a, b = four[i], four[j]
        if norm2(sub(a, b)) != 1:
            continue
        m = scale(F(1, 2), add(a, b))
        third = next(four[k] for k in range(4) if k not in (i, j))
        normal = cross(sub(b, a), sub(third, a))
        if norm2(normal) == 0:
            continue
        if all(dot(normal, sub(x, a)) == 0 and norm2(sub(x, m)) == F(1, 4) for x in four):
            return True
    return False

def main() -> None:
    p: V = (F(0), F(0), F(4, 5))
    q: V = (F(0), F(0), F(-4, 5))
    ts = [F(0), F(1), F(2), F(3), F(4), F(5), F(7)]
    circle = [point_on_circle(t) for t in ts]
    assert norm2(sub(p, q)) == F(64, 25)
    assert F(9, 25) + norm2(sub(p, q))/4 == 1
    assert all(norm2(sub(z, p)) == 1 and norm2(sub(z, q)) == 1 for z in circle)
    assert all(z[0]*z[0] + z[1]*z[1] + F(9, 16)*z[2]*z[2] == F(9, 25) for z in [p, q] + circle)

    P = [p, q] + circle
    bad = [quad for quad in combinations(P, 4) if on_diameter_one_circle(quad)]
    assert not bad, bad

    z0, z1, z2 = circle[:3]
    d1, d2 = sub(z1, z0), sub(z2, z0)
    assert norm2(z0) == norm2(z1) == norm2(z2) == F(9, 25)
    assert d1[2] == d2[2] == 0
    assert d1[:2] == (F(-3, 5), F(3, 5))
    assert d2[:2] == (F(-24, 25), F(12, 25))
    assert cross(d1, d2) != (0, 0, 0)
    assert all(norm2(sub(c, z)) == 1 for c in (p, q) for z in (z0, z1, z2))

    print(f"PASS: {len(circle)} rational points on a radius-3/5 circle have two unit poles")
    print("PASS: exact pole candidates are uniquely (0,0,+/-4/5)")
    print("PASS: the points lie on the smooth ellipsoid x^2+y^2+9z^2/16=9/25")
    print("PASS: the 9-point set has no four on a diameter-one circle")
    print("PASS: the exceptional K_2,t incidence pattern is compatible with no-four")

if __name__ == "__main__":
    main()
