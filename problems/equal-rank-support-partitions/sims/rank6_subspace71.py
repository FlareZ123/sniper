#!/usr/bin/env python3
"""Independent ambient-subspace incidence certificate for A42's rank-six witness.

Unlike the author DFS, enumerate ALL rank-cap ambient subspaces and test a
pair by intersecting bitsets of possible second spaces. Uses Python integers.
"""
from itertools import combinations
from fractions import Fraction

M = (
    '0000001111', '0010001010', '1111001110', '0011010000',
    '0101000111', '0111000010', '1010111000', '1100100000',
    '0000110001', '0100100011',
)

def encode(bits):
    return sum(int(x) << j for j, x in enumerate(bits))

def basis(vectors):
    b = {}
    for x in vectors:
        while x:
            j = x.bit_length() - 1
            if j in b:
                x ^= b[j]
            else:
                b[j] = x
                break
    return tuple(b[j] for j in sorted(b))

def coord_table(b):
    out = [0]
    for x in b:
        out += [x ^ y for y in out]
    assert len(out) == len(set(out))
    return out

def det(a):
    a = [list(map(Fraction, r)) for r in a]
    out = Fraction(1)
    for j in range(len(a)):
        i = next((i for i in range(j, len(a)) if a[i][j]), None)
        if i is None:
            return 0
        if i != j:
            a[i], a[j] = a[j], a[i]
            out = -out
        p = a[j][j]
        out *= p
        for i in range(j + 1, len(a)):
            q = a[i][j] / p
            for k in range(j + 1, len(a)):
                a[i][k] -= q * a[j][k]
            a[i][j] = 0
    return out

def gaussian_binomial(d, k):
    num = den = 1
    for i in range(k):
        num *= (1 << d) - (1 << i)
        den *= (1 << k) - (1 << i)
    assert num % den == 0
    return num // den

def spaces(d, k):
    """All k-subspaces in F2^d as bitsets over the 2^d coordinate vectors.

    Unique RREF with leading pivots at increasing least-significant indices;
    arbitrary entries strictly to right of that row's pivot in nonpivot cols.
    """
    ans = []
    for piv in combinations(range(d), k):
        slots = [(i,j) for i,p in enumerate(piv) for j in range(p+1,d)
                 if j not in piv]
        for a in range(1 << len(slots)):
            b = [1 << p for p in piv]
            for v,(i,j) in enumerate(slots):
                if a >> v & 1:
                    b[i] |= 1 << j
            s = coord_table(b)
            ans.append(sum(1 << x for x in s))
    assert len(ans) == len(set(ans)) == gaussian_binomial(d,k)
    return ans

def iterbits(x):
    while x:
        y = x & -x
        yield y.bit_length()-1
        x ^= y

def incidence(spaces, d):
    # Build vector-to-subspace incidence as bytearrays, convert once to integers.
    width = (len(spaces)+7)//8
    inc = [bytearray(width) for _ in range(1 << d)]
    for i,s in enumerate(spaces):
        j,b = divmod(i,8)
        for x in iterbits(s):
            inc[x][j] |= 1 << b
    return [int.from_bytes(a,'little') for a in inc]

def check_orientation(vectors, n, r, cap, cache):
    b = basis(vectors)
    assert len(b) == r
    w = set(coord_table(b))
    # Representatives of every quotient line (F2), including zero.
    reps = []
    seen = set()
    for x in range(1 << n):
        if x not in seen:
            reps.append(x)
            seen.update(x ^ y for y in w)
    assert len(reps) == 1 << (n-r)
    counts = []
    for x in reps:
        h = b if x == 0 else b+(x,)
        d = len(h)
        coords = {v:i for i,v in enumerate(coord_table(h))}
        if d not in cache:
            sp = spaces(d,cap)
            cache[d] = sp,incidence(sp,d)
        sp,inc = cache[d]
        options = []
        for c in vectors:
            choices = [(1 << a, inc[coords[c ^ v]])
                       for v,a in coords.items() if v & c == v]
            options.append(choices)
        options.sort(key=len)
        every = (1 << len(sp))-1
        for u in sp:
            feasible = every
            for choices in options:
                allowed = 0
                for bit, second in choices:
                    if u & bit:
                        allowed |= second
                feasible &= allowed
                if not feasible:
                    break
            if feasible:
                return False, counts
        counts.append(len(sp))
    return True, counts

def main():
    rows = list(map(encode,M))
    cols = list(map(encode,zip(*M)))
    assert len(basis(rows)) == len(basis(cols)) == 6
    b = [tuple(map(int,M[i])) for i in (0,1,2,3,4,6)]
    a = [[r[j] for j in (0,1,2,3,4,6)] for r in b]
    assert det(a) == 1
    for i,c in ((5,(-1,1,0,0,1,0)),(7,(-1,0,0,-1,1,1)),
                (8,(0,0,-1,0,1,1)),(9,(-1,1,-1,-1,2,1))):
        assert tuple(sum(x*y for x,y in zip(c,t)) for t in zip(*b)) == tuple(map(int,M[i]))
    cache = {}
    # Sylvester: at least one of the joint spaces has dimension <=7.
    # Any smaller rank <=4 subspace extends to a 4-space inside the chosen H.
    for name,v in (('columns',cols),('rows',rows)):
        no,counts=check_orientation(v,10,6,4,cache)
        assert no and len(counts)==16
        assert counts[0]==651 and counts[1:]==[11811]*15
        print(f'{name}: all {len(counts)} ambient extensions; {sum(counts)} first 4-spaces; every second 4-space excluded')
    print('PASS: independent RREF incidence certificate, real rank six and no cap-four support partition')

if __name__ == '__main__':
    main()
