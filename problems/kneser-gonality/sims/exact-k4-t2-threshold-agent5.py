from itertools import combinations
from functools import lru_cache
from math import comb


def mask(xs):
    return sum(1 << x for x in xs)


def certify(q):
    A = mask(range(4))
    B = mask(list(range(q)) + list(range(4,8-q)))
    V = [mask(x) for x in combinations(range(9),4)]
    V = [x for x in V if (x&A).bit_count() >= 2 and (x&B).bit_count() >= 2]
    m = len(V)
    adj = [mask(j for j,y in enumerate(V) if i != j and (x&y).bit_count() < 2) for i,x in enumerate(V)]
    def pivot(R):
        return max((i for i in range(m) if R >> i & 1), key=lambda i:(adj[i]&R).bit_count())
    @lru_cache(None)
    def feasible(R,z):
        if z <= 0:
            return True
        if R.bit_count() < z:
            return False
        W,U = R,R.bit_count()
        while W:
            v = pivot(W)
            nb = adj[v]&W
            if nb.bit_count() < 2:
                break
            b = nb&-nb
            nb ^= b
            c = nb&-nb
            W &= ~((1<<v)|b|c)
            U -= 1
            if U < z:
                return False
        v = pivot(R)
        nb = adj[v]&R
        if nb.bit_count() < 2:
            return True
        rv = R&~(1<<v)
        if feasible(rv,z):
            return True
        base = rv&~nb
        if feasible(base,z-1):
            return True
        while nb:
            b = nb&-nb
            nb ^= b
            j = b.bit_length()-1
            if feasible(base&~adj[j],z-2):
                return True
        return False
    assert not feasible((1<<m)-1,20)
    return m,feasible.cache_info().misses

assert certify(0)==(36,181)
assert certify(1)==(45,544)
print("Both exact residual certificates passed: 181 and 544 states.")


def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

for n,expected in [(9,[45,-18,3,3,-3]),(10,[95,-30,2,5,-3])]:
    d=C(n-4,4)+4*C(n-4,3)
    vals=[d]+[(-1)**j*(C(n-4-j,4-j)+4*C(n-4-j,3-j)-j*C(n-3-j,4-j)) for j in range(1,5)]
    assert vals==expected
assert 42*3*(126-3)>=126*105
assert 2*95-2>=182 and 90*3*(210-3)>=210*182
assert 2*(C(7,4)+4*C(7,3))>C(11,4)
print("All exact spectral and degree checks passed.")
