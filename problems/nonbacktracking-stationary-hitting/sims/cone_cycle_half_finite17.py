"""Exhaust the remaining half-density class sizes, with no bound on a or g."""
from math import gcd, isqrt

def main():
    tests = 0
    roots = []
    for h in range(36, 3750):
        g0 = gcd(2*h-3, h+1)
        d0 = (2*h-3)//g0
        e0 = (h+1)//g0
        A = 2*d0*e0
        B = -(2*h-3)*e0 - 2*d0
        C = 2*(h-2)
        cap = 64*(h-2)*(h+1)*(h*h-4*h+5)*(2*h*h-5*h-2)
        for m in range(1, 7200):
            if cap % m:
                continue
            tests += 1
            J = cap//m
            if J <= C:
                # The actual Fourier lower bound implies J > C.
                continue
            disc = B*B - 4*A*(C-J)
            assert disc > B*B
            t = isqrt(disc)
            if t*t == disc and (t-B) % (2*A) == 0:
                n = (t-B)//(2*A)
                assert n > 0 and A*n*n+B*n+C == J
                roots.append((h,m,n))
    print("divisor tests:", tests)
    print("positive integer roots:", roots)
    assert tests == 534542
    assert not roots

if __name__ == "__main__":
    main()
