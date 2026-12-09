"""Independent exact walk-enumeration diagnostic; not the all-degree proof."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product


def walks(B, k):
    n = len(B)
    def extend(path, weight):
        if len(path) == k:
            yield path, weight
        else:
            for j in range(n):
                b = B[path[-1]][j]
                if b:
                    yield from extend(path + (j,), weight*b)
    for i in range(n):
        yield from extend((i,), 1)


def coeff(B, occ):
    """Return central and symmetric quadratic source occupation coefficients."""
    k = sum(occ)
    c = F(0)
    q = defaultdict(int)
    for w, p in walks(B, k):
        if tuple(w.count(i) for i in range(len(B))) != occ:
            continue
        c += F(p*B[w[-1]][w[0]], k)
        q[tuple(sorted((w[0], w[-1])))] += p
    return c, {a:b for a,b in q.items() if b}


def cycle(n, weights):
    B = [[0]*n for _ in range(n)]
    for i, b in enumerate(weights):
        j = (i+1)%n
        B[i][j] = B[j][i] = b
    return B


def main():
    B = cycle(3, [-1]*3)
    expected = [(-2, {(0,1):2,(0,2):2,(1,2):2}),
                (1, {(0,2):-2,(1,2):-2,(2,2):-2}),
                (0, {(2,2):2})]
    for k in range(1,7):
        c,q = coeff(B,(1,1,k))
        assert (c,q) == (expected[k-1] if k<=3 else (0,{})), (k,c,q)
    cases = 0
    for beta in (F(1,2), F(1), F(3)):
        for h in product(range(-4,5), repeat=3):
            hs = tuple(F(x,2) for x in h)
            s = sum(hs[i]*hs[j] for i,j in ((0,1),(0,2),(1,2)))
            p0 = -2*beta+2*s
            p2 = []
            for k in range(3):
                u,v = [hs[j] for j in range(3) if j!=k]
                w = hs[k]
                p2.append(2*(u*v-w*(u+v)))
            assert sum(p2) == -2*s
            assert p0<0 or min(p2)<0
            cases += 1
    cycle_cases=0
    for n in range(3,9):
        for signs in product((-1,1), repeat=n):
            weights = [s*(i%3+1) for i,s in enumerate(signs)]
            B=cycle(n,weights)
            prod=1
            for b in weights: prod*=b
            c,q=coeff(B,(1,)*n)
            assert c==2*prod
            assert q == {tuple(sorted((i,(i+1)%n))):2*prod//weights[i] for i in range(n)}
            cycle_cases+=1
    print(f'PASS: 6 triangle occupation coefficients; {cases} rational source/exponent tests; {cycle_cases} weighted signed cycles (n=3..8)')


if __name__ == '__main__':
    main()
