"""Deterministic exact verification of the nonlinear matching and its products."""
from collections import Counter
from itertools import combinations

T0 = (12,22,6,19,27,11,30,1,3,20,9,17,25,4,28,14,
      26,5,29,8,10,16,7,23,31,0,24,13,15,21,2,18)

def check_complete(T):
    K = len(T)
    assert sorted(T) == list(range(K))
    assert sorted(x ^ T[x] for x in range(K)) == list(range(K))

def pair_hist(T):
    check_complete(T)
    n = Counter()
    for x,y in combinations(range(len(T)),2):
        u,v = x^y, T[x]^T[y]
        assert u and v and u != v
        r = 2 + (T[x^v] == (T[y]^u)) + (T[y^v] == (T[x]^u))
        n[r] += 1
    assert n[3] % 3 == 0 and n[4] % 6 == 0
    return n[2], n[3]//3, n[4]//6

def affine_flats6():
    dirs = set()
    for a,b,c in combinations(range(1,64),3):
        if a ^ b == c:
            continue
        d = frozenset((0,a,b,c,a^b,a^c,b^c,a^b^c))
        assert len(d) == 8
        dirs.add(d)
    assert len(dirs) == 1395
    for d in dirs:
        left = set(range(64))
        while left:
            a = min(left)
            F = frozenset(a^v for v in d)
            assert F <= left
            left -= F
            yield F

def literal_histogram():
    h = Counter()
    for F in affine_flats6():
        r = sum(x in F and 32+T0[x] in F for x in range(32))
        h[r] += 1
    return tuple(h[i] for i in range(5))

def omega_mul(x):
    # Multiplication by omega in F4, omega^2+omega+1=0, digitwise.
    v = 0
    for j in range(0,x.bit_length(),2):
        v |= (0,2,3,1)[(x>>j)&3]<<j
    return v

def product(k):
    L = 4**k
    return tuple(T0[x>> (2*k)]*L + omega_mul(x & (L-1))
                 for x in range(32*L))

def main():
    check_complete(T0)
    h = literal_histogram()
    assert h == (6616,4200,280,56,8), h
    assert pair_hist(T0) == h[2:]
    print('PASS exact 11160-flat census:',h)
    for k in range(4):
        T = product(k)
        n2,n3,n4 = pair_hist(T)
        scale=4**k
        assert (n2,n3)==(280*scale**2,56*scale**2)
        K=len(T)
        assert (n2+n3)//2 == 21*K*K//128
        print('PASS product quotient size',K,'hist r>=2',n2,n3,n4,'excess',(n2+n3)//2)

if __name__ == '__main__':
    main()
