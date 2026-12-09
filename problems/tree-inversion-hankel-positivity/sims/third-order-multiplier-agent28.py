from fractions import Fraction as F
from itertools import combinations, permutations
from math import prod
import random


def sign(p):
    return (-1)**sum(p[i] > p[j] for i in range(len(p)) for j in range(i+1, len(p)))


def det(a):
    n = len(a)
    return sum(sign(p)*prod(a[i][p[i]] for i in range(n)) for p in permutations(range(n)))


def w_from_curvatures(t):
    w = [F(1), F(1)]
    for z in t:
        w.append(z*w[-1]**2/w[-2])
    return w


def check_arbitrary_gaps():
    rng = random.Random(280312)
    trials = 0
    for k in range(24):
        # Force nonuniform positive curvatures satisfying every local condition.
        g = [F(rng.randrange(1,21),10), F(rng.randrange(1,21),10)]
        for j in range(12):
            bound = g[-1]/((1+g[-1])*g[-2])
            # Round above the exact bound to avoid huge denominators.
            g.append(F((10*bound).__ceil__()+rng.randrange(0,10),10))
        t = [1+x for x in g]
        for j in range(len(t)-2):
            assert (t[j]-1)*(t[j+2]-1) >= 1-1/t[j+1]
        w = w_from_curvatures(t)
        for _ in range(200):
            rr = sorted(rng.sample(range(8),3))
            cc = sorted(rng.sample(range(8),3))
            a = [[w[i+j] for j in cc] for i in rr]
            assert det(a)>0
            # Both corner-deletion tests.
            for i,j in ((0,2),(2,0)):
                b = [row[:] for row in a]
                b[i][j] = F(0)
                assert det(b)>=0
            trials += 1
    return trials


def staircase_negative(p,d,n):
    # q=p/d; normalized determinant D_n = I_n/d**(n*(n-1)//2).
    # This is exact integer recurrence, no floating-point sign tests.
    I=[1]
    for m in range(1,n+1):
        I.append(sum((-1)**(k-1)*p**(k*(k-1)//2)*d**(k*(m-k))*I[m-k]
                     for k in range(1,m+1)))
    assert I[n]<0
    assert all(v>=0 for v in I[:n])
    return n,I[n].bit_length()


def verify_staircase_recurrence():
    for n in range(1,8):
        q=F(2,5)
        a=[[q**(-i*j) if j>=i-1 else F(0) for j in range(n)] for i in range(n)]
        d=det(a)*q**sum(i*i for i in range(n))
        v=[F(1)]
        for m in range(1,n+1):
            v.append(sum((-1)**(k-1)*q**(k*(k-1)//2)*v[m-k] for k in range(1,m+1)))
        assert d==v[n]


if __name__=='__main__':
    print('Exact arbitrary-gap corner tests:',check_arbitrary_gaps())
    verify_staircase_recurrence()
    print('Exact staircase negative at t=323/100:',staircase_negative(100,323,94))
