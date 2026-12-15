#!/usr/bin/env python3
"""Independent exact regression for Agent 138's width-eight odd-cycle algebra."""
from random import Random
import subprocess

EXPECTED_LEAN_BLOB = "3d7fcc1063e9445eca99212e93f02519e75d9b22"
rng = Random(138)


def git_blob(path):
    return subprocess.check_output(["git", "hash-object", path], text=True).strip()


def resultant_left(r, d, g, m, U, s, t, v):
    return d*d*(r+d)*(U*(s-m*g)**2-v) - (r+g)*(U*(s-m*d)-t)*g*(2*s*d-(s+m*d)*g)


def resultant_right(r, d, g, m, U, s, t, v):
    return (U*(d-g)*(d*d*g*g*m*m-2*s*d*d*g*m+d*d+d*g-g*g+r*(d-g))
            + t*(r+g)*g*(2*s*d-(s+m*d)*g)-v*d*d*(r+d))


def main():
    source = "problems/consecutive-prime-block-determinants/sims/WidthEightOdd138.lean"
    assert git_blob(source) == EXPECTED_LEAN_BLOB, "Lean source differs from reviewed revision 2aa46affa2f3973e7d54fb3cbf9102298acc3d5b"

    for _ in range(100_000):
        r = rng.randint(-30, 30)
        d = rng.randint(-12, 12)
        g = rng.randint(-12, 12)
        m = rng.randint(-8, 8)
        U = rng.randint(-5, 5)
        s = rng.choice((-1, 1))
        t = rng.choice((-1, 1))
        v = rng.choice((-1, 1))
        assert resultant_left(r,d,g,m,U,s,t,v) == resultant_right(r,d,g,m,U,s,t,v)

    for r in range(-4, 5):
      for x in range(-4, 5):
       for m in range(-3, 4):
        for B in range(-3, 4):
         for s in (-1, 1):
          for t in (-1, 1):
           for D in range(-2, 3):
            numerator = B*(s-m*x)**2-t*D
            den = r+x
            if den and numerator % den == 0:
                j = numerator//den
                assert 2*B*s*m*x == B*m*m*x*x-j*(r+x)+B-t*D

    for _ in range(20_000):
        d = rng.choice([i for i in range(-15,16) if i])
        g = rng.randint(-15,15)
        m = rng.randint(-8,8)
        k = rng.randint(-8,8)
        s = rng.choice((-1,1))
        j = k*(s-m*d)
        numerator = g*g*(j-2*s*k)+2*s*k*g*d
        if numerator % (d*d) == 0:
            J = numerator//(d*d)
            assert d*d*J == k*g*(2*s*d-(s+m*d)*g)

    print("PASS: reviewed source blob, 100000 resultant substitutions, exhaustive square-transfer divisions, 20000 rounded-relation trials")


if __name__ == "__main__":
    main()
