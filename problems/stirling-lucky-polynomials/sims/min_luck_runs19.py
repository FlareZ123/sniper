from itertools import groupby
from collections import Counter

def runs(w):
    r = [len(list(g)) for _, g in groupby(w)]
    return list(zip(r[::2], r[1::2]))

def greedy(w):
    R = runs(w)
    t = len(R)
    H = []
    h = 0
    for u, d in R:
        h += u-d
        H.append(h)
    i = k = 0
    blocks = []
    while i < t:
        k += 1
        j = i+1
        cap = H[i]
        while j < t and R[j][1] % 2 == 0 and R[j][1] <= cap:
            cap -= R[j][1]
            j += 1
        blocks.append((i,j))
        i = j
    return k, blocks

def dp(w):
    R = runs(w)
    H = []
    h = 0
    for u, d in R:
        h += u-d
        H.append(h)
    t = len(R)
    v = [0]*(t+1)
    for i in range(t-1,-1,-1):
        cap = H[i]
        v[i] = 1+v[i+1]
        j = i+1
        while j < t and R[j][1] % 2 == 0 and R[j][1] <= cap:
            cap -= R[j][1]
            j += 1
            v[i] = min(v[i],1+v[j])
    return v[0]

def step(w,g):
    v = w[:g]+(1,1)+w[g:]
    h = v.index(1)
    return v[:h]+(0,)+v[h+1:], h == g

def construct(w):
    k,blocks = greedy(w)
    R = runs(w)
    v = w
    rev = []
    def A(v):
        a = v.index(1)
        return v[:a-1]+v[a+1:]
    def B(v,j):
        a = v.index(1)
        assert a >= 2 and v[j:j+2] == (1,1) and j >= a
        p = v[:a-1]+(1,)+v[a:j]+v[j+2:]
        h = 0
        for c in p:
            h += 1-2*c
            assert h >= 0
        assert h == 0
        # The literal forward B at the deleted pair's old index must restore v.
        q, lucky = step(p,j)
        assert q == v and not lucky
        return p
    for i,j in blocks:
        for _ in range(R[i][1]-1):
            v = B(v,v.index(1))
            rev.append('B')
        for b in range(i+1,j):
            for _ in range(R[b][1]//2):
                start = v.index(1)+1
                while v[start] == 0:
                    start += 1
                v = B(v,start)
                rev.append('B')
                v = B(v,v.index(1))
                rev.append('B')
        v = A(v)
        rev.append('A')
    assert not v and len(rev) == len(w)//2 and rev.count('A') == k
    return k

if __name__ == '__main__':
    import sys
    N = int(sys.argv[1]) if len(sys.argv)>1 else 11
    F = {():0}
    fib = [0,1]
    for _ in range(N+1):
        fib.append(fib[-1]+fib[-2])
    for n in range(1,N+1):
        G = {}
        for w,p in F.items():
            for g in range(2*n-1):
                v,a = step(w,g)
                x = p+a
                G[v] = min(G.get(v,999),x)
        F = G
        for w,p in F.items():
            assert p == greedy(w)[0] == dp(w) == construct(w),(w,p,greedy(w))
        hist = Counter(F.values())
        assert hist[1] == 1 and hist[2] == fib[n+2]-2
        print(n,len(F),dict(sorted(hist.items())),flush=True)
