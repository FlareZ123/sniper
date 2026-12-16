"""Exact finite portions of the all-boundary reciprocal-coin theorem.
Run from the dossier's sims directory with Python >=3.8.
Analytic prime-counting bounds in the companion manuscript handle the infinite tail.
"""
from math import isqrt
from boundary_obstruction6 import check as check_small


def kernels(M):
    f = list(range(M+1))
    for p in range(2,isqrt(M)+1):
        if f[p] == p:
            for k in range(p*p,M+1,p):
                if f[k] == k:
                    f[k] = p
    K = [0]*(M+1)
    K[1] = 1
    for n in range(2,M+1):
        p = f[n]
        m = n//p
        K[n] = K[m//p] if m%p == 0 else p*K[m]
    return K


def support_interval(L,U):
    K = kernels(L*U-1)
    G = [None] + [{K[a*b-1] for b in range(1,U+1) if a*b>1}
                  for a in range(1,L+1)]
    for s in G[1]:
        missing = [a for a in range(2,L+1) if s not in G[a]]
        assert missing, ('one class covers interval',s,L,U)
        missing.sort(key=lambda a:len(G[a]))
        cand = set(G[missing[0]])
        for a in missing[1:]:
            cand.intersection_update(G[a])
            if not cand:
                break
        assert not cand, ('two classes cover interval',s,cand,L,U)
    print(f'PASS raw support: {L} <= N <= {U}, {len(G[1])} possible classes at factor 1')


def primes(B):
    ps = []
    for p in range(3,B+1,2):
        if all(p%q for q in ps if q*q<=p):
            ps.append(p)
    return ps


def blocker_bound(X,B):
    """Prove every integer 1<=s<=X has a blocking modulus at most B.
    s not congruent to 7 mod 8 has a blocker 2, 4, or 8.
    For the others enumerate exact CRT survivors through p=19.
    """
    assert B>=19
    ps = primes(B)
    qr = [{(-q*q)%p for q in range(1,p)} for p in ps]
    M = 8
    residues = [7]
    j = 0
    while ps[j] <= 19:
        p = ps[j]
        residues = [v for r in residues for k in range(p)
                    if (v := r+M*k)<=X and v%p in qr[j]]
        M *= p
        j += 1
    checked = 0
    for r in residues:
        for s in range(r,X+1,M):
            checked += 1
            assert any(s%p not in a for p,a in zip(ps[j:],qr[j:])), ('no blocker',s,X,B)
    print(f'PASS blockers: X={X}, B={B}, CRT survivors checked={checked}')


if __name__ == '__main__':
    count = 0
    for N in range(4,100):
        survivors,pairs = check_small(N)
        assert not survivors,(N,survivors)
        count += pairs
    print(f'PASS small: 4 <= N <= 99; full-support pairs tested={count}')
    support_interval(100,5000)
    blocker_bound(100_000,31)
    blocker_bound(10_000_000_000,113)
    assert 31*113 <= 5000
    blocker_bound(57_600,31)
    assert (14*31*20)**2 <= 100_000_000
    blocker_bound(100_000_000,71)
    assert 31*71 <= 100_000
    assert 16128*20**3 < 200_000_000
    print('PASS all finite windows and analytic endpoint integer inequalities')
