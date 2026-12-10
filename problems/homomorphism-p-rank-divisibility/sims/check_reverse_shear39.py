"""Exact integer diagnostics for the reverse-shear carry bound."""
from itertools import combinations_with_replacement


def valuation(n, p):
    v = 0
    while n % p == 0:
        v += 1
        n //= p
    return v


def check(p, b):
    c = p - 1
    P = 1
    S = 0
    C = len(b) + 4
    stopped = None
    for x in b:
        v = valuation(c+P,p)
        if stopped is not None:
            assert v == stopped
        elif x > v:
            stopped = v
        P *= 1+c*p**x
        w = valuation(c+P,p)
        assert w <= S+x+C
        if stopped is None and 2*x > S+C:
            assert w <= S+C
        S += x
    v = valuation(c+P,p)
    if stopped is not None:
        assert v == stopped
    assert v*v <= 4*C*C*3**len(b)
    if len(set(b)) == len(b):
        assert v <= 3
    return v


def main():
    total=0
    for p in (3,5,7,11):
        best=0
        for d in range(9):
            for b in combinations_with_replacement(range(1,11),d):
                best=max(best,check(p,b))
                total+=1
        print(f'p={p}: largest valuation {best}; PASS')
    print(f'{total} sorted length lists; PASS')

if __name__ == '__main__':
    main()
