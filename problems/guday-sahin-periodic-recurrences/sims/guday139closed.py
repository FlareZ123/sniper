"""Exact r=3 monomial counts; fixed-size inclusion-exclusion (integer arithmetic)."""
from itertools import product
from random import Random

def choose2_nonnegative_degree(n):
    """Number of unbounded ordered nonnegative triples of sum n."""
    return (n + 1) * (n + 2) // 2 if n >= 0 else 0

def bounded3(d, caps):
    """Count triples of sum d, each coordinate in [0, caps[i]]."""
    if min(caps) < 0:
        return 0
    widths = tuple(c + 1 for c in caps)
    return sum((-1)**mask.bit_count() * choose2_nonnegative_degree(
        d - sum(widths[i] for i in range(3) if mask >> i & 1))
        for mask in range(8))

def counts(m, d):
    """Return (all, distinct-integer, distinct-residue, actual, printed, gap).

    m >= 0, d >= 0, 3 divides d. All operations are exact; constant arithmetic
    operation count (bit complexity depends on the sizes of m and d).
    """
    if m < 0 or d < 0 or d % 3:
        raise ValueError('require m,d nonnegative and 3 divides d')
    w = bounded3(d, (m, m, m))
    b = bounded3(d // 3 - 1, tuple((m-i)//3 for i in range(3)))
    lo = max(0, (d-m+1)//2)
    hi = min(m, d//2)
    h = max(0, hi-lo+1)
    j = int(d//3 <= m)
    t = w - 3*h + 2*j
    r = 6*b
    assert t % 2 == 0
    actual = w - 3*b
    printed = w - t//2
    gap = actual - printed
    assert 0 <= printed <= actual <= w
    assert (gap > 0) == (9 <= d and d+9 <= 3*m)
    assert gap == 0 or gap >= 3
    return w, t, r, actual, printed, gap

def brute(m):
    """One direct enumeration across all admissible degrees."""
    rows = {d: [0]*4 for d in range(0, 3*m+1, 3)}
    for a,b,c in product(range(m+1), repeat=3):
        d=a+b+c
        if d%3:
            continue
        row=rows[d]
        row[0]+=1
        row[1]+=len({a,b,c})==3
        row[2]+=len({a%3,b%3,c%3})==3
        row[3]+=((b-a-1)%3 != 0 and (c-a-2)%3 != 0)
    return rows

def main():
    checks=0
    for m in range(61):
        for d,(w,t,r,a) in brute(m).items():
            p=w-t//2
            assert counts(m,d)==(w,t,r,a,p,a-p),(m,d)
            assert counts(m,d)==counts(m,3*m-d),(m,d)
            checks+=1
        assert counts(m,3*m+3)==(0,0,0,0,0,0)
    rng=Random(139)
    for _ in range(1000):
        m=rng.randrange(10**99,10**100)
        d=3*rng.randrange(m+1)
        assert counts(m,d)==counts(m,3*m-d)
        assert counts(m,0)==(1,0,0,1,1,0)
        assert counts(m,9)[-1]==3
    assert counts(6,9)==(37,30,24,25,22,3)
    print(f'PASS {checks} exact direct parameter comparisons, 1000 100-digit checks')

if __name__=='__main__':
    main()
