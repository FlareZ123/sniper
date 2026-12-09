"""Finite diagnostics for the independent review and new quenched count law.
The asymptotic proof does not depend on these tests. Run with python -O.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import comb, factorial


def require(value, message):
    if not value:
        raise AssertionError(message)


def powerset(seq):
    seq = tuple(seq)
    for mask in range(1 << len(seq)):
        yield frozenset(seq[i] for i in range(len(seq)) if mask >> i & 1)


def constants():
    v = Q(3, 19)
    E = 1 + v + v*v/2 + v**3/(6*(1-v/4))
    require(sum(Q(3)**k/factorial(k) for k in range(9)) > 20, 'exp(3)')
    require(E < Q(703, 600), 'exp(3/19)')
    require(Q(60, 19)*E < Q(37, 10), 'gamma')
    require((8*Q(37, 10)**2/3)**5 < 2**26, 'ordinary bound')
    require((4*Q(37, 10)**2/3)**5 < 2**21, 'total bound')
    # Subsequence constants divide the corresponding ratios by two.
    require((4*Q(37, 10)**2/3)**5 < 2**21, 'ordinary subsequence')
    require((2*Q(37, 10)**2/3)**5 < 2**16, 'total subsequence')


def fixed_rank():
    tested = paths = 0
    for n in range(1, 4):
        vertices = frozenset(range(n))
        sets = list(powerset(vertices))
        for family in powerset([s for s in sets if s]):
            ordered = sorted(family, key=lambda e: (len(e), tuple(sorted(e))))
            for K in range(1, n+1):
                for l in range(n+1):
                    good = [s for s in sets if len(s)==l and all(s & e for e in family)]
                    images = [set() for _ in range(l+1)]
                    lhs = [0]*(l+1)
                    for S in good:
                        X = {v for v in S if any(S & e == {v} and len(e)<=K for e in family)}
                        for T in powerset(X):
                            R = S-T
                            cur = set(R)
                            path = []
                            while cur != set(S):
                                e = next(e for e in ordered if not cur & e)
                                require(len(e)<=K, 'branch bound')
                                v = min(e & (S-cur))
                                path.append(v)
                                cur.add(v)
                            image = (R, tuple(path))
                            require(image not in images[len(T)], 'injectivity')
                            images[len(T)].add(image)
                            lhs[len(T)] += 1
                            paths += 1
                    for j in range(l+1):
                        require(lhs[j]<=K**j*comb(n,l-j), 'rank moment')
                        tested += 1
    return tested, paths


def overlap():
    cases = 0
    for s,j in [(1,2),(2,2),(2,3)]:
        pairs = [(u,v) for u in range(s) for v in range(j)]
        graphs = list(powerset(pairs))
        for p in (Q(1,7),Q(2,5)):
            gp = [(G,p**len(G)*(1-p)**(len(pairs)-len(G))) for G in graphs]
            for lam in (Q(0), Q(1,2)):
                for k in range(s+1):
                    for l in range(j+1):
                        patterns = [frozenset((u,v) for u in S for v in T)
                                    for S in combinations(range(s),k)
                                    for T in combinations(range(j),l)]
                        W1 = W2 = Q(0)
                        for G,prob in gp:
                            w = sum(lam**len(G & A) for A in patterns)
                            W1 += prob*w
                            W2 += prob*w*w
                        q = 1-p*(1-lam)
                        require(W1 == len(patterns)*q**(k*l), 'first moment')
                        r = (1-p*(1-lam*lam))/q**2
                        expected = sum(r**len(A & B) for A in patterns for B in patterns)/len(patterns)**2
                        require(W2 == W1**2*expected, 'overlap second moment')
                        cases += 1
    return cases


if __name__ == '__main__':
    constants()
    r,p = fixed_rank()
    o = overlap()
    print(f'PASS rational constants; {r} rank moment inequalities; {p} deletion paths; {o} exact overlap identities')
