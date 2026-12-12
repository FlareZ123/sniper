#!/usr/bin/env python3
"""Finite arithmetic certificate for A29's full literal gap-14 branch.
No external dependency. See ../im-results/gap14-full-agent29.md for the
unbounded gluing and automaticity proof. All loops below cover finite
hypotheses of that proof, not sample-based extrapolation.
"""
from itertools import accumulate
s, R, C0, N = 14, 224, 188, 1078
FH = 'deddddddeeddddededdedededdddefad7f6eeeedf5efaedf76fb6dbb6bb6db6db6db6db6db6db6db6db6db6db6db6db6db6db6db6db6db6d'
GH = 'db6db6db6db6db6cf6dd66eeece76de75d76abf5796edbccf5ddadddeedddedddddddddddddddddddddddddddddddddddddddddddddddddd'
PH = '1fa3b179ffbafb57d6aaefd577fb76dbfdb6ad7d6eabdd5aeed75eeebef76fae7fd75df7cfaddd7adad7b6b5bd7b2bbbdb35b76dea7cdeafcf6efaf6defdb76faefbe6df76fb77777baf7d6efbd7d6edecdd6edb6db6d9edbacf37d769bb7b5ab7b765eb79d75daebb6d57eaf2ddb799ebbadbbdddbbbbbbbbbbbbbdbbbbbbdbbdbbbdbbdb'
def bits(hexstr, k):
    z = int(hexstr, 16)
    assert 0 <= z < 2**k
    return tuple(map(int, format(z, f'0{k}b')))
F = tuple(accumulate(bits(FH, 2*R), initial=-165))
G = tuple(accumulate(bits(GH, 2*R), initial=-147))
P0 = (0,1,2,2,2,2,2,2,3,7,7,8,10,11,14,15)
P = P0[:-1] + tuple(accumulate(bits(PH, N-len(P0)), initial=P0[-1]))

def A(t):
    q,r=divmod(t,3); return 2*q+(3,3,4)[r]
def B(t):
    q,r=divmod(t,4); return 3*q+(3,4,5,5)[r]
def f(t):
    return B(t) if t < -R else A(t) if t > R else F[t+R]
def g(t):
    return A(t) if t < -R else B(t) if t > R else G[t+R]

def a(n):
    if n <= 0: return 0
    if n < N: return P[n]
    C = C0
    while n >= 14*C-R: C *= 2
    return 5*C+f(n-7*C) if n < 10*C-R else 7*C+g(n-10*C)

def verify():
    assert N == 7*C0-R-s
    assert len(F) == len(G) == 2*R+1
    assert len(P) == N and P[0] == 0 and P[1] == 1
    assert all(0 <= P[i+1]-P[i] for i in range(N-1))
    assert all(P[i+1]-P[i] in (0,1) for i in range(s+1,N-1))
    assert P[-1] <= a(N) <= P[-1]+1
    assert all(A(t+1)-A(t) in (0,1) and B(A(t)+A(t-s)) == t for t in range(3))
    assert all(B(t+1)-B(t) in (0,1) and A(B(t)+B(t-s)) == t for t in range(4))
    assert (F[0],F[-1],G[0],G[-1]) == (B(-R),A(R),A(-R),B(R))
    for t in range(-R-1,R+s+1):
        assert f(t+1)-f(t) in (0,1) and g(t+1)-g(t) in (0,1)
        assert g(f(t)+f(t-s)) == t
        assert f(g(t)+g(t-s)) == t
    assert f(-R)+f(-R-s) <= -R and g(-R)+g(-R-s) <= -R
    assert f(R+s)+f(R) >= R and g(R+s)+g(R) >= R
    C = C0
    assert 3*C > 2*R+s and 4*C > 2*R+s
    assert 10*C+f(-R)+f(-R-s) >= 7*C+R
    assert 14*C+g(-R)+g(-R-s) >= 10*C+R
    assert 3*C-R-1-s >= R and 4*C-R-1-s >= R
    assert 10*C+f(3*C-R-1)+f(3*C-R-1-s) <= 14*C-R
    assert 14*C+g(4*C-R-1)+g(4*C-R-1-s) <= 20*C-R
    # Precisely all ranks below the first full scale block, including its
    # interaction with the first 14 tail indices. No rank is omitted.
    for n in range(s+1, 7*C0-R):
        assert a(a(n)+a(n-s)) == n, n
    print('PASS: full gap-14 finite seed and two-sided interface certificate')
if __name__ == '__main__':
    verify()
