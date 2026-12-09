"""Exact temporal shortest-path reset thresholds for unitary letters."""
import heapq
import math

def threshold(n, sources, steps):
    m = len(sources)
    assert n >= 2 and m and len(steps) == m
    assert all(0 <= p < n for p in sources)
    assert all(1 <= d < n for d in steps)
    if math.gcd(n, *steps) != 1:
        return None
    costs = [[(p-q-d) % n for q,d in zip(sources,steps)] for p in sources]
    inf = float("inf")
    best = inf
    for start in {(p+d) % n for p,d in zip(sources,steps)}:
        dist = [inf] * (n*m)
        heap = []
        for j,(p,d) in enumerate(zip(sources,steps)):
            y = (start-d) % n
            t = (y-p) % n
            if t < dist[y*m+j]:
                dist[y*m+j] = t
                heapq.heappush(heap,(t,y,j))
        arrival = [inf] * n
        arrival[start] = 0
        left = n-1
        last = 0
        while heap and left:
            t,x,i = heapq.heappop(heap)
            if t != dist[x*m+i]:
                continue
            if arrival[x] == inf:
                arrival[x] = t
                left -= 1
                last = t
            for j,d in enumerate(steps):
                y = (x-d) % n
                tt = t+costs[i][j]
                z = y*m+j
                if tt < dist[z]:
                    dist[z] = tt
                    heapq.heappush(heap,(tt,y,j))
        assert left == 0
        best = min(best,last+n-1)
    return best

def census(n):
    best = 0
    args = []
    ns = 0
    for d in range(1,n):
        for p in range(n):
            for e in range(1,n):
                if p == 0 and e == d:
                    continue
                t = threshold(n,[0,p],[d,e])
                if t is None:
                    ns += 1
                    continue
                if t > best:
                    best = t
                    args = []
                if t == best:
                    args.append((d,p,e))
    return best,args,ns

if __name__ == "__main__":
    import sys
    for n in range(3,int(sys.argv[1] if len(sys.argv)>1 else 19)+1):
        a = census(n)
        d = next(i for i in range(2,n) if math.gcd(n,i)==1)
        if n >= 7:
            assert a[0] == (n-2)*(n-d+1)
            assert a[1] == [(d,1,d),(d,n-1,d)]
        if n == 16:
            assert a == (196,[(3,1,3),(3,15,3)],777)
        print(n,a,flush=True)
