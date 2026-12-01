#!/usr/bin/env python3
"""Exact replay of balanced splitting bounds for K_{3,t}. Requires g++/Boost."""
from fractions import Fraction as F
from math import comb, prod
from pathlib import Path
import subprocess
import tempfile


def falling(n, r):
    assert 0 <= r <= n
    return prod(range(n-r+1, n+1))


def max_sequence_probability(s, k, r, labels):
    a, b = divmod(r, labels)
    assert a + bool(b) <= k
    return F((falling(k,a+1)**b if b else 1) * falling(k,a)**(labels-b), falling(s*k,r))


def moment_bound(s, k, j):
    m = (s-j)*k+1
    assert j in (2,3) and m <= 3*k
    patterns = 6 if j == 3 else 6*(s-2)+6
    labels = j if j == 3 else s
    return min(F(comb(s*k,r),comb(m,r))*patterns**r*
               max_sequence_probability(s,k,r,labels)**3 for r in range(1,m+1))


def run():
    # Four groups, k=2,3: count the actual union, not the sum of events.
    src = Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory() as td:
        td = Path(td)
        for name in ('hall_counts','small_union'):
            subprocess.run(['g++','-std=c++17','-O3',str(src/(name+'.cpp')),'-o',str(td/name)],check=True)
        for k, expected, threshold in ((2,788048,8),(3,10009141568,13)):
            out = subprocess.check_output([str(td/'small_union'),str(k)],text=True).split()
            assert out[0:2] == ['k',str(k)] and out[4]=='bad' and out[6]=='denom'
            num,den = int(out[5]),int(out[7]); assert num == expected
            assert den == (prod(comb(i*k,k) for i in range(1,5)))**2
            assert threshold*num < den
            print(f'k={k}: exact union {num}/{den}, t={threshold} certified')
        for k in range(4,12):
            b = F(0)
            for j in (2,3):
                out = subprocess.check_output([str(td/'hall_counts'),str(k),str(j)],text=True).split()
                assert list(map(int,out[:2])) == [k,j]
                num,den = map(int,out[4:6]); assert 0 <= num <= den
                D = prod(comb((4-i)*k,k) for i in range(j))
                assert den == D**2
                b += comb(4,j)*F(num,den)
            assert 13*b < 1
            print(f'k={k}: exact individual-event union bound {float(b):.12g}')
    # Four groups, k=12..149: exact rational factorial moments.
    for k in range(12,150):
        b = 6*moment_bound(4,k,2)+4*moment_bound(4,k,3)
        assert 13*b < 1
    print('k=12..149: all exact factorial-moment bounds passed')
    # Four groups, k>=150: conditioning iid labels on balanced counts.
    z2,z3=F(23,9),F(29,9)
    p2,p3=F(9,32),F(3,32)
    b2=(1-p2+p2*z2)**4/z2**2
    b3=(1-p3+p3*z3)**4/z3
    assert (b2,b3)==(F(42849,65536),F(24389,36864))
    K=150
    assert 13*(4*K+1)**9*(6*b2**K/z2+4*b3**K/z3)<1
    assert F(4*K+5,4*K+1)**9*max(b2,b3)<1
    print('k>=150: geometric tail bound passed')
    # Five groups: only a three-label obstruction is possible.
    p = 10*comb(10,5)*6**5*F(8,30240)**3
    q = 10*F(225,182)**3*F(6,125)*(32*F(6,125)**2)**3
    assert p==F(4,11025) and 32*F(6,125)**2<1
    assert 2750*max(p,q)<1
    print('five groups, all k>=2, all t<=2750: passed')


if __name__=='__main__':
    run()
