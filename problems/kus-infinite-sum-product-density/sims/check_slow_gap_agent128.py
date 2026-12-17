"""Finite exact replay of the block-transversal construction, not an asymptotic proof."""
from fractions import Fraction
from itertools import product

MAPS = [(Fraction(2), Fraction(0)), (Fraction(3, 2), Fraction(1, 2)),
        (Fraction(5, 3), Fraction(-2, 3)), (Fraction(3), Fraction(1)),
        (Fraction(4, 3), Fraction(2, 3)), (Fraction(7, 4), Fraction(-3, 4)),
        (Fraction(6, 5), Fraction(4)), (Fraction(11, 7), Fraction(-3))]
M = 18
E0 = set().union(*(set(range(2**m, 2**m + j + 2))
                  for j, m in enumerate((4, 10, 17))))

def neighbors(x, affine):
    r, s = affine
    for y in (r*x+s, (x-s)/r):
        if y.denominator == 1 and y > 0:
            yield int(y)

def band_width(m):
    return 2**(m//2)

def active(m):
    return min(len(MAPS), band_width(m)//16)

F, history, block_count, max_forbidden = set(), [], 0, 0
for m in range(M+1):
    w = band_width(m)
    assert 2**m % w == 0
    for s in range(2**m, 2**(m+1), w):
        bad = {x for x in range(s, s+w)
               if any(y in F or y in E0
                      for t in MAPS[:active(m)] for y in neighbors(x,t))}
        max_forbidden = max(max_forbidden, len(bad))
        assert len(bad) < w, (m,s,w,len(bad))
        x = next(x for x in range(s,s+w) if x not in bad)
        F.add(x)
        history.append((s,w,x,m))
        block_count += 1
assert len(F) == block_count
# Check that the selected representatives give the claimed forward gap bound.
for (s,w,x,m),(s2,w2,y,m2) in zip(history,history[1:]):
    assert s2 == s+w and w+w2 <= 3*w
    assert s <= x < s+w and s2 <= y < s2+w2
    for n in (s,x,min(s+w-1,x+1),s+w-1):
        z = x if n <= x else y
        assert n <= z <= n+3*w
# Check all exact affine neighbors of every selected point against its active prefix.
# For a distinct pair, only the later block must activate the map.
for x in F:
    m = x.bit_length()-1
    for t in MAPS[:active(m)]:
        for y in neighbors(x,t):
            assert y not in E0
            assert not (y in F and y < x)
# The explicit sparse intervals are thick on the simulated scale and have no
# cross-interval collision under these eight affine relations.
for x in E0:
    for t in MAPS:
        for y in neighbors(x,t):
            if y in E0:
                assert x.bit_length() == y.bit_length()
# Bilinear factorization across signs of the linear coefficients.
count = 0
for a,b,c,d,x,y in product(range(1,5),range(-3,4),range(-3,4),
                            range(-3,4),range(1,6),range(1,6)):
    assert a*(a*x*y+b*x+c*y+d)+b*c-a*d == (a*x+c)*(a*y+b)
    count += 1
print(f"blocks={block_count} selected={len(F)} thick_points={len(E0)} "
      f"max_forbidden={max_forbidden} exact_bilinear_checks={count}")
