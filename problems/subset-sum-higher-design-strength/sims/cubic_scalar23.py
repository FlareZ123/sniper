"""Finite arithmetic remainder for the order-p^2 scalar quotient lemma.
No external libraries. The analytic bound is valid for p>=245.
"""
from math import isqrt


def prime(p):
    return p >= 2 and all(p % q for q in range(2, isqrt(p) + 1))


def main():
    profiles = 0
    survivors = []
    for p in range(5, 245, 2):
        if not prime(p):
            continue
        for a in range(2, p - 1):
            for j in range(14):
                if (a - 1 + p*j) % 2:
                    continue
                ell = (a - 1 + p*j)//2
                if not 0 < ell < 7*p:
                    continue
                profiles += 1
                F = 3*a*a - (4*j+2)*a - 1
                if F % p or (48*p*p - 2)*a*(a-1) >= 2*p*(p-1)*ell:
                    continue
                H = a*(p-a)
                survivors.append((p, a, j, ell, H))
                assert not any(H % (q*q) == 0 for q in range(3, isqrt(H)+1, 2)), (p,a,j)
    expected = [(13,2,9,59,22), (31,3,12,187,84), (97,2,13,631,190),
                (137,4,11,755,532), (241,8,13,1570,1864)]
    assert profiles == 39704 and survivors == expected
    print('finite profiles', profiles, 'necessary survivors', len(survivors), 'odd square divisors 0')
    for row in survivors:
        print(*row)


if __name__ == '__main__':
    main()
