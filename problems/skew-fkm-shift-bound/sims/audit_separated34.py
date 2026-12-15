#!/usr/bin/env python3
"""Independent exact reconstruction of the five-block FMP companion."""
from fractions import Fraction as F
from itertools import combinations
from math import comb, factorial, prod

PROFILE = (1, 1, 0, 1, 1)
EXPECTED_Q = [
    [576, 3408, 7680, 7896, 3120],
    [1200, 10892, 30118, 34312, 14198],
    [840, 12146, 43075, 55882, 24137],
    [240, 5548, 26306, 40472, 18154],
    [24, 886, 5669, 11006, 5095],
]
EXPECTED_D = [576, 4608, 19412, 50400, 86079, 97272, 70278, 29160, 5095]
SMALL = [
    (937,6,1,1),(269,5,1,2),(8,5,0,3),(3501,3,4,1),
    (1,3,3,2),(238,2,2,4),(8,2,0,6),(4,1,6,1),
    (2,1,5,2),(121,1,3,4),(2,0,3,5),(4,0,1,7),
]
BIV = [
 (366,"000","0001"),(1,"001","0001"),(1551,"001","0002"),
 (1,"001","0011"),(47,"001","0012"),(24,"001","0122"),
 (1,"002","0011"),(1,"002","0012"),(484,"003","0000"),
 (59,"004","0002"),(397,"004","0012"),(9,"004","0222"),
 (3,"011","0000"),(1243,"011","0012"),(2,"014","0111"),
 (1,"024","0001"),(1,"033","0001"),(585,"033","0011"),
 (1,"033","0111"),(39,"033","0222"),(32,"044","0001"),
 (7,"111","0000"),(4,"111","0001"),(1,"111","0002"),
 (17,"111","0012"),(1,"113","0022"),(77,"113","0122"),
 (15,"114","0111"),(24,"123","0022"),(42,"133","0000"),
 (7,"134","0001"),(2,"144","0002"),(2,"222","0001"),
 (1,"222","0012"),(1,"224","0011"),(1,"233","0001"),
 (1,"233","0011"),(2,"234","0001"),(1,"234","1222"),
 (1,"234","2222"),(1,"333","0222"),(6,"334","0000"),
 (13,"344","0012"),(10,"344","0112"),(10,"444","0002"),
]

def mul1(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return out

def rising(m):
    p = [1]
    for j in range(1, m+1):
        p = mul1(p, [j, 1])
    return p

def falling_shift(k):
    p = [1]
    for j in range(1, k):
        p = mul1(p, [j, -1])
    return p

def mul2(a, b):
    out = [[0] * 5 for _ in range(5)]
    for i in range(5):
        for j in range(5):
            if not a[i][j]:
                continue
            for r in range(5-i):
                for s in range(5-j):
                    if b[r][s]:
                        out[i+r][j+s] += a[i][j] * b[r][s]
    return out

def group_poly(group):
    m, k = sum(group), len(group)
    u, v = rising(m), falling_shift(k)
    return [[(u[i] if i < len(u) else 0) * (v[j] if j < len(v) else 0)
             for j in range(5)] for i in range(5)]

def cut_matrix():
    out = [[0] * 5 for _ in range(5)]
    for count in range(5):
        for cuts in combinations(range(1,5), count):
            ends = (0,) + cuts + (5,)
            groups = [PROFILE[ends[k]:ends[k+1]] for k in range(len(ends)-1)]
            denom = prod(factorial(len(g) + sum(g)) for g in groups)
            scalar = factorial(9) // denom
            term = [[1 if i == 0 and j == count else 0 for j in range(5)]
                    for i in range(5)]
            for g in groups:
                term = mul2(term, group_poly(g))
            for i in range(5):
                for j in range(5):
                    out[i][j] += scalar * term[i][j]
    return out

def shift_product(shifts):
    p = [1]
    for s in shifts:
        p = mul1(p, [s, 1])
    return p

def add_poly(dst, src, scale=1):
    if len(dst) < len(src):
        dst.extend([0] * (len(src)-len(dst)))
    for i, v in enumerate(src):
        dst[i] += scale*v

def diagonal(q):
    return [sum(q[i][n-i] for i in range(5) if 0 <= n-i < 5)
            for n in range(9)]

def verify_diagonal(q):
    d = diagonal(q)
    assert d == EXPECTED_D
    acc = [0] * 9
    for mult,z,o,t in SMALL:
        assert mult > 0 and z+o+t == 8 and min(z,o,t) >= 0
        p = [1]
        for s in [0]*z + [1]*o + [2]*t:
            p = mul1(p,[s,1])
        add_poly(acc,p,mult)
    assert acc == d
    assert sum(row[0] for row in SMALL) == d[-1]
    assert sum(EXPECTED_D[i] * (-2)**i for i in range(9)) == 0

def verify_bivariate(q):
    acc = [[0]*5 for _ in range(5)]
    assert len(BIV) == 45
    for mult, xs, ys in BIV:
        assert mult > 0 and len(xs) == 3 and len(ys) == 4
        assert max(map(int,xs)) <= 4 and max(map(int,ys)) <= 2
        px = shift_product([1] + list(map(int,xs)))
        py = shift_product(list(map(int,ys)))
        for i in range(5):
            for j in range(5):
                if i < len(px) and j < len(py):
                    acc[i][j] += mult*px[i]*py[j]
    assert acc == q
    assert sum(m for m,_,_ in BIV) == q[4][4]

def H_coeff(q,i,j):
    # Coefficients of c^ell in [u^i v^j] (1-u)^4(1-v)^4 Q(4u/(1-u),cv/(1-v)).
    out=[]
    for ell in range(j+1):
        z=0
        for k in range(i+1):
            z += q[k][ell] * 4**k * (-1)**(i-k) * comb(4-k,i-k) \
                 * (-1)**(j-ell) * comb(4-ell,j-ell)
        out.append(z)
    return out

def translate(p,a):
    # p(c) = sum_m translated[m] (c-a)^m.
    return [sum(p[l]*comb(l,m)*a**(l-m) for l in range(m,len(p)))
            for m in range(len(p))]

def eval_poly(p,x):
    return sum(a*x**i for i,a in enumerate(p))

def main():
    q = cut_matrix()
    assert q == EXPECTED_Q
    assert diagonal(q) == EXPECTED_D
    verify_diagonal(q)
    verify_bivariate(q)
    g4 = [sum(q[k][ell] * (-1)**ell * comb(4-ell,4-ell)
              for k in range(5)) for ell in range(5)]
    # More directly Q(x,-1), with x^4 coefficient used for the cap-one obstruction.
    top = [sum(q[4][ell] * (-1)**ell for ell in range(5))]
    assert top == [-1104]
    assert eval_poly(EXPECTED_D,F(-2)) == 0
    assert eval_poly([q[i][0] for i in range(5)],-4) == 0
    assert q[0][0] == 576
    # Every transformed coefficient except H_44 has nonnegative Taylor coefficients at c=3/2.
    for i in range(5):
        for j in range(5):
            h = H_coeff(q,i,j)
            t = translate(h,F(3,2))
            if (i,j) != (4,4):
                assert min(t) >= 0, (i,j,t)
            else:
                assert h == [0,-25920,344088,-992088,474984]
                assert t == [F(-416745,2),722034,2291976,1857816,474984]
    P = lambda x: 733*x**3-1531*x**2+531*x-40
    Pp = lambda x: 2199*x**2-3062*x+531
    assert P(F(3,2)) == F(-1715,8) and P(2) == 762
    assert Pp(F(3,2)) == F(3543,4)
    assert 4398*F(3,2)-3062 == 3535
    lo,hi = F(16758329393,10**10),F(16758329394,10**10)
    assert P(lo) < 0 < P(hi)
    print("PASS: exact 16-cut bivariate coefficient reconstruction")
    print("PASS: 12-row diagonal cap-2 certificate; D(-2)=0 proves sharpness")
    print("PASS: 45-row separated integer certificate at caps (4,2)")
    print("PASS: A>=4 and integer C>=2 lower-bound witnesses")
    print("PASS: 25 transformed coefficient polynomials; unique cubic root bracket")
    print("root bracket:", lo, hi)

if __name__ == "__main__":
    main()
