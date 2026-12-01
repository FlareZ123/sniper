from itertools import combinations
from random import Random

def words(n):
    return [x for x in range(1 << (n - 1)) if x.bit_count() % 2 == 0]

def Q(x): return (x.bit_count() // 2) % 2
def dot(x,y): return (x & y).bit_count() % 2

def rank_consistency(B):
    basis = {}
    for x in B:
        v, rhs = x, Q(x)
        while v:
            j = v.bit_length() - 1
            if j not in basis:
                basis[j] = v, rhs
                break
            w,t = basis[j]
            v ^= w; rhs ^= t
        else:
            if rhs: return None
    return len(basis)

def check(n,B,V):
    assert B[0] == 0 and len(B) <= n//2-1
    r = rank_consistency(B)
    q = n//4
    actual = [x for x in V if all((q - (x^b).bit_count()//2) % 2 for b in B)]
    predicted = [x for x in V if Q(x) == (q+1)%2 and all(dot(x,b)==Q(b) for b in B)]
    assert actual == predicted
    if r is None:
        assert not actual
    else:
        assert len(actual) >= (1 << (n-3-r)) - (1 << (n//2-2))
        assert all(all((x^b).bit_count()!=n//2 for b in B) for x in actual)
    return r is not None, len(actual)

rng=Random(30122026)
for n in (4,8,12,16,20):
    V=words(n)
    if n==4: samples=[(0,)]
    elif n==8: samples=[(0,)+s for k in (0,1,2) for s in combinations(V[1:],k)]
    else: samples=[(0,)+tuple(rng.sample(V[1:],rng.randint(0,n//2-2))) for _ in range(100 if n<=16 else 12)]
    results=[check(n,B,V) for B in samples]
    print(n,len(results),sum(x[0] for x in results),min(x[1] for x in results if x[0]),flush=True)
assert rank_consistency((0,3,6,5)) is None
print('all checks passed')
