#!/usr/bin/env python3
"""Exact finite certificate for an eventual gap-14 dyadic branch.
The unbounded extension is proved in ../im-results/gap14-interface-agent29.md.
No SAT solver or search is required for replay.
"""
from itertools import accumulate
s, R, C0 = 14, 224, 192
FH = "deddddddddddddddddddddeeddddefad7bef7adbf6dfaedf76fbb57b6eb6d76db6db6db6db6db6db6db6db6db6db6db6db6db6db6db6db6d"
GH = "db6db6db6db6db6cf6dd6daedb6db6d9bdbd4bebd95edbd4f5bdadbdeddddddddddddddddddddddddddddddddddddddddddddddddddddddd"
def bits(h):
    assert len(h)==112
    return map(int,format(int(h,16),"0448b"))
F = list(accumulate(bits(FH), initial=-165))
G = list(accumulate(bits(GH), initial=-147))
A0, B0 = (3,3,4), (3,4,5,5)
def A(t):
    q,r=divmod(t,3)
    return 2*q+A0[r]
def B(t):
    q,r=divmod(t,4)
    return 3*q+B0[r]
def f(t):
    return B(t) if t < -R else A(t) if t > R else F[t+R]
def g(t):
    return A(t) if t < -R else B(t) if t > R else G[t+R]
def check():
    assert len(F)==len(G)==2*R+1
    assert (F[0],F[-1],G[0],G[-1])==(B(-R),A(R),A(-R),B(R))
    assert all(A(t+1)-A(t) in (0,1) and B(A(t)+A(t-s))==t for t in range(3))
    assert all(B(t+1)-B(t) in (0,1) and A(B(t)+B(t-s))==t for t in range(4))
    for t in range(-R-1,R+s+1):
        assert f(t+1)-f(t) in (0,1)
        assert g(t+1)-g(t) in (0,1)
        assert g(f(t)+f(t-s))==t, ('f',t)
        assert f(g(t)+g(t-s))==t, ('g',t)
    # Monotonicity and these endpoint tests make both outer maps use their
    # matching periodic tails for all t outside the finite checked interval.
    assert f(-R)+f(-R-s)<=-R
    assert g(-R)+g(-R-s)<=-R
    assert f(R+s)+f(R)>=R
    assert g(R+s)+g(R)>=R
    C=C0
    assert 3*C>2*R+s and 4*C>2*R+s
    assert 10*C+f(-R)+f(-R-s)>=7*C+R
    assert 14*C+g(-R)+g(-R-s)>=10*C+R
    # At the two right boundaries the respective offsets are in periodic
    # tails, so the resulting margins are constant for ALL C>=C0.
    assert 3*C-R-1-s>=R and 4*C-R-1-s>=R
    assert 10*C+f(3*C-R-1)+f(3*C-R-1-s)<=14*C-R
    assert 14*C+g(4*C-R-1)+g(4*C-R-1-s)<=20*C-R
    print("PASS: exact interface identities, matching tails and all-scale boundary constants")
N=7*C0-R-s
def tail(n):
    assert n>=N
    C=C0
    while n>=14*C-R:
        C*=2
    if n<10*C-R:
        return 5*C+f(n-7*C)
    return 7*C+g(n-10*C)
def eventual_a(n):
    # This prefix is monotone and has a(1)=1 but is NOT asserted to satisfy
    # all early delayed equations. The theorem starts at N+s.
    if n<=0: return 0
    if n<N: return min(n,tail(N))
    return tail(n)
if __name__=="__main__":
    check()
    # Optional redundant diagnostic, not needed in the all-scale proof.
    assert all(eventual_a(n+1)-eventual_a(n) in (0,1) for n in range(20000))
    assert all(eventual_a(eventual_a(n)+eventual_a(n-s))==n for n in range(N+s,20000))
    print("PASS: diagnostic through 19999, exact theorem begins at",N+s)
