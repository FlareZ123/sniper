"""Exact finite checks for Agent60 ordered-cycle saturation."""
from functools import lru_cache
from itertools import combinations

def paley(q):
    R = {i*i % q for i in range(1, q)}
    A = [sum(1 << j for j in range(q) if (j-i) % q in R)
         for i in range(q)]
    assert all(not (A[i] >> i & 1) for i in range(q))
    assert all((A[i] >> j & 1) + (A[j] >> i & 1) == 1
               for i, j in combinations(range(q), 2))
    return A

def bits(s):
    while s:
        b = s & -s
        yield b.bit_length()-1
        s ^= b

def is_transitive_order(A, order):
    return len(set(order)) == len(order) and all(
        A[i] >> j & 1 for i, j in combinations(order, 2))

def transitive_number(A):
    @lru_cache(None)
    def t(s):
        return 0 if not s else 1 + max(t(s & A[v]) for v in bits(s))
    return t((1 << len(A))-1)

def seed():
    A = paley(23)
    table = {5:[9,13], 7:[9,13,2], 10:[13,3], 14:[3,9,4],
             17:[2,3], 19:[9,2,4]}
    assert set(table) == {z for z in range(23)
                          if A[1] >> z & 1 and A[z] & 1}
    for z, order in table.items():
        assert set(order) == set(bits(A[0] & A[1] & A[z]))
        assert is_transitive_order(A, order)
    assert all(A[i] >> j & 1 for i,j in [(2,3),(3,9),(9,2)])
    assert all(A[i] >> j & 1 for i in (0,1) for j in (2,3,9,4))
    assert all(A[i] >> 4 & 1 for i in (2,3,9))
    print("P23 finite seed PASS")

def main():
    seed()
    for q,r in [(3,2),(7,3),(11,4),(19,5)]:
        assert transitive_number(paley(q)) == r
        print("P",q,"transitive number",r,"PASS")
    cases = [
      (43,7,[1,7,5,2,18,0,16,11]),
      (47,7,[1,19,26,43,33,0,4,28]),
      (67,8,[1,27,66,0,15,36,24,16,25]),
      (79,9,[1,27,37,53,47,63,0,73,10,20]),
    ]
    for q,r,order in cases:
        A = paley(q)
        assert transitive_number(A) == r
        assert A[0] & 2 and not A[1] & 1
        A[0] ^= 2
        A[1] ^= 1
        assert len(order) == r+1 and is_transitive_order(A, order)
        print("P",q,"T",r+1,"saturation PASS")

if __name__ == "__main__":
    main()
