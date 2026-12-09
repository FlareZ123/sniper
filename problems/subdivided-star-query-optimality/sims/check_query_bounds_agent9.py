from collections import defaultdict
from itertools import product
import random


def spectrum(c, a, b):
    """Direct interval/prefix enumeration; accepts signed indicators."""
    m = len(b)
    p = [0]
    for z in b:
        p.append(p[-1] + z)
    f = [0] * (m + 4)
    f[1] = a
    for i in range(m):
        for j in range(i + 1, m + 1):
            f[j - i] += p[j] - p[i]
    for j in range(m + 1):
        for l, w in enumerate((1, 2, 1)):
            f[1 + j + l] += w * (c + p[j]) + (a if l else 0)
    return f


def decode(m, f, mode):
    """Unknown entries in f replaced by zero. Independently implement inverses."""
    f = list(f)
    M = m + 1
    f[M+2] = T = f[1]
    L = 3*T - f[M+1]
    c = f[2] - 2*T + L
    gm = f[M+1] - 2*f[M] + f[M-1]
    gp = f[M+2] - 2*f[M+1] + f[M]
    d = -gp - T
    e = gm + c + d
    bm = (e+1)//2
    a = L - bm
    b0 = [T-c-a] + [0]*(m-1)
    f0 = spectrum(c, a, b0)
    R = defaultdict(int)
    def add(s, z):
        for j, k in ((s-2,1),(s-1,1),(s,-1),(M+1-s,-1)):
            R[j] += k*z
    for s in range(1, M+3):
        add(s, f[s]-f0[s])
    for i, z in enumerate(b0, 1):
        R[i] += z
        R[i+1] += 2*z
        R[i+2] += z
    B = defaultdict(int)
    hi = M+1
    lo = 1
    def high_until(j):
        nonlocal hi
        while hi >= j:
            B[hi-2] = R[hi]-B[hi]-2*B[hi-1]
            assert B[hi-2] in (0,1)
            hi -= 1
    def low_until(j):
        nonlocal lo
        while lo <= j:
            B[lo] = R[lo]-2*B[lo-1]-B[lo-2]
            assert B[lo] in (0,1)
            lo += 1
    def decode_single(s):
        j = M+1-s
        high_until(j+1)
        rho = R[j]-B[j]-2*B[j-1]
        sig = R[j-1]-B[j-1]-2*rho
        val = ((sig % 2)-sig)//2
        add(s,val)
        high_until(j-1)
    if mode == 'old':
        for s in range(3,m//2+1,2):
            decode_single(s)
    else:
        for i in range(3,(m-4)//2+1,3):
            decode_single(i)
            low_until(i)
            j = m-i
            assert hi == j
            rho = R[j]-B[j]-2*B[j-1]
            sig = R[j-1]-B[j-1]-2*rho
            tau = R[i+1]-2*B[i]-B[i-1]
            v = sig+tau
            val = ((v % 3)-v)//3
            add(j,val)
            high_until(j)
    # Full reconstruction; discard partial coordinates.
    B.clear(); hi = M+1
    high_until(2)
    return c,a,tuple(B[i] for i in range(1,m+1))


def check_decode(c,a,b):
    m = len(b)
    f = spectrum(c,a,b)
    for mode in ('old','new'):
        O = (set(range(3,m//2+1,2)) if mode == 'old' else
             {s for i in range(3,(m-4)//2+1,3) for s in (i,m-i)})
        masked = [0 if s in O else v for s,v in enumerate(f)]
        assert decode(m,masked,mode) == (c,a,tuple(b)), (m,mode,c,a,b)


def check_collisions(m):
    M = m+1
    k = m//2
    count = 0
    def test(terms, expected, adaptive=False):
        nonlocal count
        b = [0]*m
        for i,z in terms:
            assert 1 <= i <= m
            b[i-1] += z
        assert sum(b)==0 and any(b) and max(map(abs,b))<=1
        f = spectrum(0,0,b)
        assert {i:z for i,z in enumerate(f) if z} == expected
        if adaptive:
            base = [i%2 for i in range(1,m+1)]
            assert any(all(x+sign*y in (0,1) for x,y in zip(base,b)) for sign in (-1,1))
        count += 1
    for s in range(3,k+1):
        test([(s-2,1),(s-1,-1),(M-s-2,1),(M-s-1,-1)],{s:1,M-s:1},m%2==1)
        if m%2==0:
            test([(i,(-1)**(i-(s-2))) for i in range(s-2,M-s-1)],{s:1,M+1-s:-1},True)
    if m%2==0:
        for s in range(3,k):
            test([(s-2,1)]+[(i,-(-1)**(i-s)) for i in range(s,M-s)],{s:1,s+1:1})
        for t in range(k+1,m-2):
            test([(t-2,1),(t-1,1),(t,-1),(m-t,-1)],{t:1,t+1:2,t+2:1})
    return count


def main():
    n = 0
    for m in range(3,13):
        for c in (0,1):
            for a in range(3):
                for b in product((0,1),repeat=m):
                    check_decode(c,a,b); n += 1
    rng = random.Random(9)
    for m in [13,14,15,16,17,18,19,20,25,50,100,200]:
        for _ in range(16):
            check_decode(rng.randrange(2),rng.randrange(3),[rng.randrange(2) for _ in range(m)])
    w = sum(check_collisions(m) for m in range(6,101))
    print('PASS',n,'exhaustive and',12*16,'seeded labelings, both decoders;',w,'exact sparse-support witnesses')

if __name__ == '__main__':
    main()
