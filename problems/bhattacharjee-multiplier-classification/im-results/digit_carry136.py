"""Exact companion checks for the h=2 digit-carry obstruction (stdlib only).

These tests support, but do not replace, the all-exponent proof in the note.
Run: python3 digit_carry136.py
"""
from itertools import product
from math import gcd


def vp(n, p):
    assert n > 0
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


def count_ap(A, j, p):
    """Independent exact valuation of B_j via counting multiples in APs."""
    N = A*j - 1
    ans, P = 0, p
    while P <= 4*N+j:
        h = (-j * pow(4, -1, P)) % P
        first = h if h else P
        num = 0 if first > N else 1 + (N-first)//P
        ans += num - N//P
        P *= p
    return ans


def numerator(j, parity):
    assert j in (1, 3)
    return (3 if parity else 1) if j == 1 else (1 if parity else 3)


def excess_formula(r, p, L, j):
    """Exact finite residue comparison, from the theorem."""
    assert gcd(r*j, p) == 1
    x, P, i, E = j*r, p, 1, 0
    while P <= 4*x:
        E += 4*(x % P) > numerator(j, (L+i)%2)*P
        P *= p
        i += 1
    return E


def excess_digit(r, p, L, j):
    """Two-state automaton, low-to-high digits including terminal zero padding."""
    assert gcd(r*j, p) == 1 and p % 4 == 3
    x, i, carry, E = j*r, 1, False, 0
    t = (p-3)//4
    while x or carry:
        x, d = divmod(x, p)
        c = numerator(j, (L+i)%2)
        M = t if c == 1 else 3*t+2
        carry = d > M or (d == M and carry)
        E += carry
        i += 1
    return E


def possible_weights(p, E1, E3=None):
    """All positive integer W at which the p-free minimum can tie."""
    if p == 3 or E1 <= 3*E3:
        return {E1//3} if E1 and E1%3 == 0 else set()
    return ({E3} if E3 else set()) | (
        {(E1-E3)//2} if (E1-E3)%2 == 0 else set())


def tied(p, W, E1, E3=None):
    weights = [W+E1, 4*W]
    if p != 3:
        weights += [3*W+E3]
    return weights.count(min(weights)) > 1


def main():
    arithmetic = 0
    for p in (3,7,11,19,23,31,43):
        js = (1,) if p == 3 else (1,3)
        for r in range(1, 401):
            if r%p == 0:
                continue
            for L in range(7):
                A = p**L*r
                for j in js:
                    v = count_ap(A,j,p)
                    e = excess_formula(r,p,L,j)
                    assert v == L+e == L+excess_digit(r,p,L,j)
                    assert e == excess_digit(r,p,L%2,j)
                    assert count_ap(A,p*j,p) == v
                    arithmetic += 1
        for N in range(1,20):
            if p==3:
                assert excess_digit(2+2*9**N,p,0,1)==0
                assert excess_digit(2+6*9**N,p,1,1)==1
            else:
                r=1+p**N+p**(2*N)+p**(3*N)
                assert all(excess_digit(r,p,L,1)==0 for L in range(2))
    ties = 0
    for p in (3,7):
        for e1,e3 in product(range(41), repeat=2):
            Wset=possible_weights(p,e1,e3)
            assert Wset == {W for W in range(1,42) if tied(p,W,e1,e3)}
            assert len(Wset) <= (1 if p==3 else 2)
            ties += 1
    print(f'PASS: {arithmetic} exact AP/automaton/Frobenius valuations; '
          f'{ties} abstract tie patterns; all infinite-family examples.')

if __name__ == '__main__':
    main()
