#!/usr/bin/env python3
"""Exact regression checks for the weak-avoidance covering argument.

The proof is universal. These finite checks test the window geometry and
mass-allocation arithmetic, not the analytic Hellinger bound.
"""
from random import Random
from fractions import Fraction


def geometry(n, m):
    assert 2 <= m <= n
    k = n // m
    N = m * k
    assert N <= n < 2 * N
    L = 1
    while L * m <= N:
        L *= m
    assert k <= L <= N < m * L
    starts = list(range(0, N-L+1, L))
    if N % L:
        starts.append(N-L)
    assert starts[0] == 0 and starts[-1]+L == N
    assert all(0 < y-x <= L for x, y in zip(starts, starts[1:]))
    assert all(z-x >= L for x, z in zip(starts, starts[2:]))
    # Each complete top block is covered by one or two consecutive grid
    # pieces. The last grid piece can be embedded in the final window.
    candidates = []
    for i in range(m):
        a, b = i*k, (i+1)*k
        j, v = a//L, (b-1)//L
        assert j <= v <= j+1
        pieces = []
        for p in range(j, v+1):
            lo, hi = max(a,p*L), min(b,(p+1)*L)
            s = min(p*L,N-L)
            assert s in starts and s <= lo < hi <= s+L
            pieces.append((s,lo,hi))
        assert sum(hi-lo for _,lo,hi in pieces) == k
        candidates.append(pieces)
    # Integer-incidence bound for every window, without rounding error.
    for s in starts:
        j = s//k
        v = (s+L-1)//k
        assert (v-j+1)*k <= L+2*k <= 3*L
    return k,N,L,starts,candidates


def check_weights(weights,m,epsilon):
    n=len(weights)
    k,N,L,starts,candidates=geometry(n,m)
    pre=[0]
    for a in weights:
        pre.append(pre[-1]+a)
    S=pre[-1]
    off=max((0,n-N),key=lambda t:pre[t+N]-pre[t])
    def mass(a,b):
        return pre[off+b]-pre[off+a]
    SP=mass(0,N)
    assert 2*SP>=S
    blocks=[mass(i*k,(i+1)*k) for i in range(m)]
    heavy=[i for i,w in enumerate(blocks) if w*m>=epsilon*SP]
    if len(heavy)<=epsilon*m:
        return False
    count={s:0 for s in starts}
    assigned={s:0 for s in starts}
    for i in heavy:
        s,a,b=max(candidates[i],key=lambda p:mass(p[1],p[2]))
        w=mass(a,b)
        assert 2*w>=blocks[i]
        count[s]+=1
        assigned[s]+=w
    for s in starts:
        assert count[s]*k<=3*L
        W=mass(s,s+L)
        assert W>=assigned[s]
        assert 2*m*W>=count[s]*epsilon*SP
    assert sum(count.values())==len(heavy)>epsilon*m
    return True


def main():
    geom=0
    for n in range(2,513):
        for m in range(2,min(n,64)+1):
            geometry(n,m)
            geom+=1
    rng=Random(920506593)
    checks=passing=0
    for _ in range(1800):
        n=rng.randrange(2,1025)
        m=rng.randrange(2,min(n,128)+1)
        eps=rng.choice([Fraction(1,9),Fraction(1,3),Fraction(1,2),Fraction(3,4),Fraction(9,10),Fraction(99,100)])
        kind=rng.randrange(4)
        if kind==0:
            w=[rng.randrange(1,10) for _ in range(n)]
        elif kind==1:
            w=[rng.randrange(999,1003) for _ in range(n)]
        elif kind==2:
            w=[2**rng.randrange(0,30) for _ in range(n)]
        else:
            w=[1+i%17 for i in range(n)]
        passing+=check_weights(w,m,eps)
        checks+=1
    print(f"geometry={geom}; weighted={checks}; non-sparse top allocations={passing}")


if __name__=='__main__':
    main()
