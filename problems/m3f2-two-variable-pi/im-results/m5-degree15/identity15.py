"""Exact upper-bound certificate for M5(F2); no input data needed."""
from itertools import combinations, permutations, product
T = [(1,2,5),(1,2,6),(1,2,8),(1,2,9),(1,3,6),(1,3,8),
     (1,4,7),(1,5,6),(2,3,5),(2,3,6),(2,4,5)]

def expand(t):
    result = set()
    for a in permutations(t):
        for bits in product((0,1), repeat=3):
            w = ''.join(('X'*i+'Y') if b==0 else ('Y'+'X'*i)
                        for i,b in zip(a,bits))
            result.symmetric_difference_update([w])
    return result

def wedge(a,b,c):
    # Coordinates of wedge^3 F2^4 in increasing subset order.
    z = 0
    for j,ijk in enumerate(combinations(range(4),3)):
        d = 0
        for i,k,l in permutations(ijk):
            d ^= ((a>>i)&(b>>k)&(c>>l)&1)
        z |= d<<j
    return z

def ch_vectors(coeff):
    # A^5 = c4*A^4 + ... + c1*A + c0*I; reduce powers modulo
    # the characteristic polynomial, dropping the I coordinate.
    p = [1<<j for j in range(5)]
    for j in range(5,10):
        q = p[-1]<<1
        if q&32: q ^= 32|coeff
        p.append(q)
    return [q>>1 for q in p]

if __name__ == '__main__':
    poly = set()
    for t in T: poly ^= expand(t)
    assert len(poly)==264 and max(map(len,poly))==15
    assert 'X'*9+'YXXYXY' in poly
    print('264 nonzero words, total degree 15')
    columns = [[0]*4 for _ in T]
    for coeff in range(32):
        cs=ch_vectors(coeff); z=0
        for j,(a,b,c) in enumerate(T):
            v=wedge(cs[a],cs[b],cs[c]); z^=v
            for k in range(4): columns[j][k] |= ((v>>k)&1)<<coeff
        assert z==0, (coeff,z)
    print('All 32 characteristic coefficient cases vanish')
    for t,row in zip(T,columns): print(t,*(f'{m:08x}' for m in row))
