#!/usr/bin/env python3
"""Independent exact A84 review and sharp caps for profile (1,1,0,1,1).
Only the Python standard library is needed. All certificates are finite integer
identities; no optimization solver is invoked or trusted.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb, factorial, prod

A = (1,1,0,1,1)
Q = [
 [576,3408,7680,7896,3120],
 [1200,10892,30118,34312,14198],
 [840,12146,43075,55882,24137],
 [240,5548,26306,40472,18154],
 [24,886,5669,11006,5095],
]
D = [576,4608,19412,50400,86079,97272,70278,29160,5095]
G = [72,312,24,-1320,-1104]

# Original A84 rows; digit strings are the literal sorted shift words.
OLD = """
11 00000001
1 00000003
5 00000004
183 00000014
3 00000022
2 00000033
2 00000044
3390 00000112
1 00000123
982 00000134
1 00000222
281 00000444
7 00001113
36 00001122
1 00002344
138 00004444
1 00011134
1 00011222
1 00011333
1 00013333
1 00033344
26 00034444
1 00111223
1 00223333
10 00233344
1 01111123
1 01112223
1 01122224
1 02222333
1 02333333
1 11222222
2 11222244
"""
# New cap-two diagonal certificate: multiplicity, number of 0,1,2 shifts.
SMALL = [
 (937,6,1,1),(269,5,1,2),(8,5,0,3),(3501,3,4,1),
 (1,3,3,2),(238,2,2,4),(8,2,0,6),(4,1,6,1),
 (2,1,5,2),(121,1,3,4),(2,0,3,5),(4,0,1,7)
]
# New separated integer certificate. Each row additionally has a common
# factor (x+1); the X word has length three and the Y word length four.
BIV = """
366 000 0001
1 001 0001
1551 001 0002
1 001 0011
47 001 0012
24 001 0122
1 002 0011
1 002 0012
484 003 0000
59 004 0002
397 004 0012
9 004 0222
3 011 0000
1243 011 0012
2 014 0111
1 024 0001
1 033 0001
585 033 0011
1 033 0111
39 033 0222
32 044 0001
7 111 0000
4 111 0001
1 111 0002
17 111 0012
1 113 0022
77 113 0122
15 114 0111
24 123 0022
42 133 0000
7 134 0001
2 144 0002
2 222 0001
1 222 0012
1 224 0011
1 233 0001
1 233 0011
2 234 0001
1 234 1222
1 234 2222
1 333 0222
6 334 0000
13 344 0012
10 344 0112
10 444 0002
"""

def cut_groups():
    for k in range(5):
        for cuts in combinations(range(1,5),k):
            yield cuts, [A[i:j] for i,j in zip((0,)+cuts,cuts+(5,))]

def cut_eval(x,y):
    total=0
    for cuts,groups in cut_groups():
        denominator=prod(factorial(len(g)+sum(g)) for g in groups)
        assert factorial(9)%denominator==0
        total+=(factorial(9)//denominator)*y**len(cuts)*prod(
            prod(x+j for j in range(1,sum(g)+1))*
            prod(j-y for j in range(1,len(g))) for g in groups)
    return total

def matrix_eval(x,y):
    return sum(Q[i][j]*x**i*y**j for i in range(5) for j in range(5))

def eval_word(t,w):
    return prod(t+int(s) for s in w)

def eval_poly(t,p):
    return sum(a*t**i for i,a in enumerate(p))

def literal_weak_maps(t):
    # Independent dynamic count of weak order-preserving maps on +-+--+-+.
    z=[1]*t
    for sign in '+-+--+-+':
        z=[sum(z[:i+1]) if sign=='+' else sum(z[i:]) for i in range(t)]
    return sum(z)

def endpoint(i,j):
    # coefficients in c of H_ij(c), where
    # H=(1-u)^4(1-v)^4 Q(4u/(1-u),cv/(1-v)).
    return [sum(Q[k][l]*4**k*comb(4-k,i-k)*(-1)**(i-k)
                *comb(4-l,j-l)*(-1)**(j-l) for k in range(i+1))
            for l in range(j+1)]

def shifted(p,a):
    return [sum(p[l]*comb(l,m)*a**(l-m) for l in range(m,len(p)))
            for m in range(len(p))]

def main():
    # Degree <=4 separately: 5x5 distinct evaluation points prove identity.
    assert sum(1 for _ in cut_groups())==16
    for x in range(5):
        for y in range(5):
            assert cut_eval(x,y)==matrix_eval(x,y)
    # Independent top coordinate evaluation: Q(x,-1)=G_4(x).
    for x in range(5):
        assert cut_eval(x,-1)==eval_poly(x,G)
    assert G[-1]==-1104
    # All-cut parity load. Each odd coarsening has contribution
    # M_C/M_D times product (m_G! k_G!), since all a_i are 0 or 1.
    md=factorial(9)//prod(factorial(1+a) for a in A)
    loads=[]
    for cuts,groups in cut_groups():
        if (4-len(cuts))%2:
            mc=factorial(9)//prod(factorial(len(g)+sum(g)) for g in groups)
            loads.append(F(mc*prod(factorial(sum(g))*factorial(len(g))
                                   for g in groups),md))
    assert sorted(loads)==sorted([F(8,35)]*2+[F(4,15)]*2+[F(2,3)]*4)
    assert sum(loads)==F(128,35)
    old=[(int(m),w) for m,w in map(str.split,OLD.strip().splitlines())]
    assert len(old)==32 and all(m>0 and len(w)==8 and max(w)<='4' for m,w in old)
    assert sum(m for m,_ in old)==5095
    assert len(SMALL)==12 and all(m>0 and z+o+d==8 and min(z,o,d)>=0
                                 for m,z,o,d in SMALL)
    assert sum(m for m,*_ in SMALL)==5095
    for t in range(9): # degree <=8, nine evaluations prove identity
        assert cut_eval(t,t)==eval_poly(t,D)
        assert sum(m*eval_word(t,w) for m,w in old)==eval_poly(t,D)
        assert sum(m*t**z*(t+1)**o*(t+2)**d for m,z,o,d in SMALL)==eval_poly(t,D)
    for t in range(1,12):
        assert t*eval_poly(t,D)==factorial(9)*literal_weak_maps(t)
    assert eval_poly(-2,D)==0 and D[-1]>0
    # Exact unscaled bivariate integer certificate.
    biv=[(int(m),a,b) for m,a,b in map(str.split,BIV.strip().splitlines())]
    assert len(biv)==45 and all(m>0 and len(a)==3 and len(b)==4 and
                                max(a)<='4' and max(b)<='2' for m,a,b in biv)
    assert sum(m for m,*_ in biv)==5095
    for x in range(5):
        for y in range(5):
            assert sum(m*(x+1)*eval_word(x,a)*eval_word(y,b)
                       for m,a,b in biv)==matrix_eval(x,y)
    assert matrix_eval(-4,0)==0 and matrix_eval(0,0)>0
    # Exact real minority threshold with majority cap 4.
    for i in range(5):
        for j in range(5):
            h=endpoint(i,j)
            coeffs=shifted(h,F(3,2))
            if (i,j)!=(4,4):
                assert min(coeffs)>=0
            else:
                assert h==[0,-25920,344088,-992088,474984]
                assert coeffs[0]==-F(416745,2)
                assert min(coeffs[1:])>0
                assert eval_poly(2,h)>0
    print('PASS: 16 cuts, 25 grid points, 32 original rows, 11 literal-map counts, parity load')
    print('PASS: sharp diagonal cap 2 (12 rows), sharp separated integer caps (4,2) (45 rows)')
    print('PASS: exact real minority-cap cubic threshold at majority cap 4')

if __name__=='__main__':
    main()
