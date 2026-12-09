"""Independent exact group-order and projective-generator check (SymPy 1.14.0)."""
from itertools import product
from math import factorial
from sympy.combinatorics import Permutation, PermutationGroup


def cyc(n, a, b):
    return Permutation([a if x == b else x+1 if a <= x < b else x for x in range(n)])


exceptions = {(4,4,2), (4,5,3), (5,4,3)}
cases = 0
for a,b in product(range(2,8), repeat=2):
    for t in range(1,min(a,b)):
        n = a+b-t
        p,q = cyc(n,0,a-1),cyc(n,a-t,n-1)
        got = PermutationGroup([p,q]).order()
        expected = 120 if (a,b,t) in exceptions else factorial(n)//(2 if a%2 and b%2 else 1)
        assert got == expected, (a,b,t,got,expected)
        cases += 1
assert cases == 91
print('PASS: 91 crossing pairs, 88 full alternating/symmetric and 3 order 120')


def action(mat, x):
    u,v,w,z = mat
    num,den = (u,w) if x == 5 else ((u*x+v)%5,(w*x+z)%5)
    return 5 if den == 0 else num*pow(den,-1,5)%5


for a,b,t,labels,M,N in [
    (4,4,2,[0,1,2,5,4,3],(0,1,2,1),(1,0,4,2)),
    (4,5,3,[0,1,2,5,3,4],(0,1,2,1),(1,0,2,1)),
    (5,4,3,[0,1,2,3,4,5],(1,1,0,1),(1,0,3,3)),
]:
    p,q = cyc(6,0,a-1),cyc(6,a-t,5)
    for g,mat in [(p,M),(q,N)]:
        assert (mat[0]*mat[3]-mat[1]*mat[2])%5 != 0
        assert [labels[g(i)] for i in range(6)] == [action(mat,x) for x in labels]
    assert (p*q**-1).order() == 5 if a == b == 4 else (p.order() == 5 or q.order() == 5)
    print('PASS: exact matrices and order-five generator', (a,b,t))
