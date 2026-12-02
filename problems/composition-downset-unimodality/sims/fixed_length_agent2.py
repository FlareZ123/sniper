"""Independent exact regression for the fixed-length finiteness proof.

No finite experiment is a premise of the analytic theorem. See manuscript.
"""
from itertools import product
from random import Random
from large_maximum_agent2 import rank, check_unimodal, conv, at, blocks


def check_boundary(w, r):
    n, m = sum(w), max(w)
    i = w.index(m)
    rest = w[:i] + w[i+1:]
    C = n - 2*m
    A = max(rest, default=0)
    c = (n+len(w)-1)//2
    hs = [a for a in rest if a > r]
    if C < 0 or not hs or min(hs)-r <= C or c-m-1 > A:
        return None
    f = rank(w)
    check_unimodal(f)
    for b in range(m+2,c+1):
        assert at(f,b)-2*at(f,b-1)+at(f,b-2) <= 0, (w,r,b)
    return len(hs)


def check_reverse(w,r,D):
    """Equation (5) for arbitrary host and legal truncation."""
    L = [[]]
    for a in w:
        if a>r:
            assert a-r>D
            L.append([])
        else:
            L[-1].append(a)
    z=[1]
    for b in L:
        z=conv(z,rank(b)[::-1])[:D+1]
    for _ in range(len(L)-1):
        z=conv(z,[1]*(D+1))[:D+1]
    f=rank(w)
    for d in range(D+1):
        assert at(z,d)==at(f,sum(w)-d), (w,r,D,d)


def main():
    rng=Random(20261202)
    small=[0]*8
    # The new finite criterion, including equality, h=1, and multi-high cases.
    for l in range(2,7):
        for w in product(range(1,6),repeat=l):
            for r in range(max(w)+1):
                h=check_boundary(w,r)
                if h is not None:
                    small[h]+=1
    reverse=0
    for _ in range(1500):
        r=rng.randrange(0,7)
        D=rng.randrange(0,20)
        w=tuple((rng.randint(1,r) if r and rng.randrange(2) else
                 r+D+rng.randrange(1,40)) for _ in range(rng.randrange(0,10)))
        check_reverse(w,r,D)
        reverse+=1
    # Arbitrary unequal large capacities, fixed but arbitrary lower blocks.
    unequal=0
    for D in range(6):
        for L in blocks(D,3):
            r=max((a for v in L for a in v),default=0)
            b=D+r+1
            for a,c in [(b,b),(b,b+1),(b+1,b),(b,2*b+1),(2*b+1,b)]:
                w=L[0]+(a,)+L[1]+(c,)+L[2]
                check_unimodal(rank(w))
                unequal+=1
    boundary=[0]*10
    for _ in range(1000):
        h=rng.randrange(1,8)
        r=rng.randrange(0,12)
        lows=[rng.randint(1,r) for _ in range(rng.randrange(0,8))] if r else []
        C=rng.randrange(0,25)
        highs=[r+C+rng.randrange(1,100) for _ in range(h)]
        m=sum(lows)+sum(highs)-C
        if m<max(highs) or m<=r:
            continue
        w=lows+highs+[m]
        rng.shuffle(w)
        a=check_boundary(tuple(w),r)
        if a is not None:
            boundary[a]+=1
    mixed=[0]*10
    for _ in range(1200):
        k=rng.randrange(3,10)
        slopes=[rng.randrange(1,12) for _ in range(k)]
        if 2*max(slopes)>=sum(slopes):
            continue
        # All lower scales, including diverging lower parts, with random order.
        t=rng.randrange(15,100)
        lows=[rng.randrange(1,max(2,int(t**0.6))) for _ in range(rng.randrange(1,9))]
        highs=[a*t+rng.randrange(-2,3) for a in slopes]
        w=lows+highs
        rng.shuffle(w)
        f=rank(tuple(w))
        p=check_unimodal(f)
        assert p<=(sum(w)+len(w)-1)//2
        mixed[k]+=1
    print('finite boundary h=1..7',small[1:],'reverse exact truncations',reverse,
          'two-large tests',unequal,'targeted boundary h=1..9',boundary[1:],
          'mixed polygon k=3..9',mixed[3:],'PASS')


if __name__=='__main__':
    main()
