"""One partial-matching run for all two-source distance histograms n<=N.

Uses the exact convolution kernels in corner_distance_convolution_agent1.py.
Run: python corner_distance_all_orders_agent1.py 30 70
"""
from collections import Counter, defaultdict
from itertools import permutations
from math import factorial
from corner_distance_convolution_agent1 import (
    convolution, binomial_transform, direct_distance, convolved_distance,
    literal_distance,
)
import sys
import time


def all_distances(N):
    if N < 1:
        return {}
    F = [factorial(i) for i in range(N+1)]
    inv = [F[N]//v for v in F]
    D = {n:Counter() for n in range(1,N+1)}
    D[1][0] = 1
    # Initial distinct corners, max(x,y)=n for 2n-3 choices.
    for n in range(2,N+1):
        D[n][0] = (2*n-3)*F[n-2]
    cur = {(2,x,y):1 for x in range(2,N) for y in range(2,N)
           if (x,y)!=(2,2)}
    d = 0
    while cur:
        groups = defaultdict(dict)
        for (m,x,y),w in cur.items():
            assert m<=min(x,y) and max(x,y)<N and not m==x==y
            groups[x,y][m] = w*F[x-m]*F[y-m]
        B = defaultdict(lambda: defaultdict(dict))
        for (x,y),v in groups.items():
            tmax = min(x,y)
            c = convolution([v.get(m,0) for m in range(tmax+1)],inv[:tmax+1])
            for t in range(max(0,x+y-N),tmax+1):
                w,r = divmod(c[t],F[N]); assert not r
                if w:
                    u = x+y-t
                    B[u][u-y][u-x] = w
        nxt = {}
        d += 1
        for u,by_b in B.items():
            # Saturated (u,u,u) is a new first hit at order u only
            # if both old maxima were <u, i.e. a,b>0.
            saturated = sum(w for b,f in by_b.items() if b>0
                            for a,w in f.items() if a>0)
            if saturated:
                D[u][d] += saturated
            q = N-u
            if not q:
                continue
            by_p = [dict() for _ in range(q+1)]
            for b,f in by_b.items():
                for p,w in enumerate(binomial_transform(f,q,F)):
                    if w:
                        by_p[p][b] = w
            for p,f in enumerate(by_p):
                for r,w in enumerate(binomial_transform(f,q,F)):
                    if not w or (p==0 and r==0):
                        continue
                    n=u+max(p,r)
                    D[n][d] += w*F[n-u]
                    if n<N:
                        nxt[u,u+p,u+r] = w
        cur = nxt
    for n,h in D.items():
        missing=F[n]-sum(h.values())
        assert missing>=0
        if missing:h[-1]=missing
    return {n:dict(h) for n,h in D.items()}


def test(N):
    t=time.perf_counter();D=all_distances(N)
    print('one-run',N,'seconds',round(time.perf_counter()-t,3),flush=True)
    for n,h in D.items():
        assert h==direct_distance(n),(n,h,direct_distance(n))
        if n<=8:
            assert h==Counter(literal_distance(p) for p in permutations(range(1,n+1)))
    print('PASS all orders 1..',N,'against direct recurrence and literal BFS <=8',flush=True)


if __name__=='__main__':
    test(int(sys.argv[1]) if len(sys.argv)>1 else 25)
    for N in map(int,sys.argv[2:]):
        t=time.perf_counter();D=all_distances(N)
        print('one-run',N,'seconds',round(time.perf_counter()-t,3),flush=True)
        assert D[N]==convolved_distance(N)
        print('PASS top-order comparison',N,'distance',D[N],flush=True)
