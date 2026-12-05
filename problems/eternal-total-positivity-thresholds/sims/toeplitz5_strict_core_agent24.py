"""Exact rational certificate; Python standard library only."""
from fractions import Fraction as Q
from itertools import permutations, combinations
from collections import Counter
from math import factorial

r = [Q(0), Q(1,2), Q(19,10), Q(41,10), Q(7011,1000)]

def parity(p):
    return (-1)**sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))

def det(M):
    from math import prod
    return sum(parity(p)*prod(M[i][p[i]] for i in range(len(M))) for p in permutations(range(len(M))))

def intervals_exp_minus(x):
    assert 0 <= x <= 8
    # For even n=80, the alternating remainder after term n is negative
    # and bounded by the first omitted term. Terms decrease from n onward.
    term = Q(1); s = term
    for k in range(1,81):
        term *= -x/k; s += term
    return s-x**81/factorial(81),s

def certified_det(X):
    # X is nonnegative decay exponents. Every entry lies in [lo,hi].
    bounds=[[intervals_exp_minus(x) for x in row] for row in X]
    from math import prod
    lo=hi=Q(0)
    for p in permutations(range(len(X))):
        a=prod(bounds[i][p[i]][0] for i in range(len(X)))
        b=prod(bounds[i][p[i]][1] for i in range(len(X)))
        assert 0<a<=b
        if parity(p)>0: lo+=a;hi+=b
        else:lo-=b;hi-=a
    return lo,hi

D=[[r[abs(i+1-j)]+r[abs(i-j-1)]-2*r[abs(i-j)] for j in range(4)] for i in range(4)]
assert D[0]==[1,Q(9,10),Q(4,5),Q(711,1000)]
count=0
for k in range(1,5):
    for I in combinations(range(4),k):
        for J in combinations(range(4),k):
            assert det([[D[i][j] for j in J] for i in I])>0
            count+=1
assert count==69
print('PASS: all 69 minors of D strictly positive')
count=0
for k in range(1,6):
    for i in range(6-k):
        for j in range(6-k):
            lo,hi=certified_det([[r[abs(i+a-j-b)] for b in range(k)] for a in range(k)])
            assert lo>Q(1,10000)
            count+=1
assert count==55
print('PASS: all 55 solid minors of T(1) exceed 1/10000')
B=[[r[abs(i-j-1)] for j in range(4)] for i in range(4)]
lo,hi=certified_det([[x/10 for x in row]for row in B])
assert Q(-307,10**8)<lo<=hi<Q(-306,10**8)
print('PASS: -3.07e-6 < shifted determinant at t=1/10 < -3.06e-6')
terms=Counter()
for p in permutations(range(4)):
    terms[sum(B[i][p[i]] for i in range(4))]+=parity(p)
coeff=[v for _,v in sorted(terms.items())if v]
assert coeff==[1,-3,1,2,2,-2,-2,-1,-1,2,2,1,-2,-1,1]
assert sum(a*b<0 for a,b in zip(coeff,coeff[1:]))==6
print('PASS: exact 15 terms, 6 sign changes')
