"""Exact finite diagnostics; not used by the analytic proof."""
import itertools
import math
from functools import lru_cache

@lru_cache(None)
def stir(n, t):
    if n == 0:
        return int(t == 0)
    if t < 1 or t > n:
        return 0
    return t * stir(n-1, t) + stir(n-1, t-1)

def falling(k, t):
    return math.factorial(k)//math.factorial(k-t) if 0 <= t <= k else 0

def weights(sizes, k):
    m = len(sizes)
    W = [[0]*m for _ in range(m)]
    base = 0
    for t in itertools.product(*(range(1, s+1) for s in sizes)):
        st = math.prod(stir(s,z) for s,z in zip(sizes,t))
        base += st*falling(k,sum(t))
        for i in range(m):
            for j in range(i+1,m):
                W[i][j] += st*t[i]*t[j]*falling(k-1,sum(t)-2)
                W[j][i] = W[i][j]
    cut = min(sum(W[i][j] for i in range(m) for j in range(i+1,m)
                  if ((mask>>i)^(mask>>j))&1)
              for mask in range(1,(1<<m)-1))
    v = sizes.index(min(sizes))
    assert cut == sum(W[v])
    return base, cut

def color_count(sizes, L):
    dp = {0:1}
    for size, mask in zip(sizes,L):
        opts = []
        sub = mask
        while sub:
            t = sub.bit_count()
            if t <= size:
                opts.append((sub,math.factorial(t)*stir(size,t)))
            sub = (sub-1)&mask
        new = {}
        for used, ct in dp.items():
            for sub, ways in opts:
                if not used&sub:
                    new[used|sub] = new.get(used|sub,0)+ct*ways
        dp = new
    return sum(dp.values())

def classified(sizes, A):
    a = set(A)
    if len(a) != 2:
        return False
    x,y = tuple(a)
    if (x^y).bit_count() != 2:
        return False
    return any(A.count(z)==1 and sizes[A.index(z)]==min(sizes) for z in a)

def run(surplus, max_m, max_k, max_order):
    count = classes = eq = 0
    for m in range(2,max_m+1):
        for sizes in itertools.combinations_with_replacement(range(1,4),m):
            if sum(sizes)>max_order:
                continue
            for k in range(1,max_k+1):
                L = [sum(1<<i for i in c)
                     for c in itertools.combinations(range(k+surplus),k)]
                base,cut = weights(sizes,k)
                best = None
                for A in itertools.product(L,repeat=m):
                    if len(set(A))==1:
                        continue
                    v = color_count(sizes,A)
                    assert v>=base+cut, (sizes,k,A,v,base,cut)
                    best = v if best is None else min(best,v)
                    if k>=m:
                        assert (v==base+cut)==classified(sizes,A), (sizes,k,A,v,base,cut)
                        eq += 1
                    count += 1
                assert best==base+cut, (sizes,k,best,base,cut)
                classes += 1
    return count,classes,eq

if __name__ == "__main__":
    a = run(1,4,4,9)
    b = run(2,3,3,9)
    assert a == (12944,108,8848)
    assert b == (12996,48,10620)
    print("PASS",a,b)
