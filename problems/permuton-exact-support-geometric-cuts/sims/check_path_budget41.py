"""Independent exact finite test of the path-budget Hall bound."""
from itertools import product
from functools import lru_cache


def budget(r, x):
    n = len(r)
    @lru_cache(None)
    def go(y, mask):
        return max([0] + [r[y][z] + go(z, mask | (1 << z))
                          for z in range(n) if not (mask >> z & 1)
                          and r[y][z] >= 0])
    return go(x, 1 << x)


def reward(r, cap):
    # Full coupling by splitting integer capacities into unit copies.
    v = [i for i, c in enumerate(cap) for _ in range(c)]
    @lru_cache(None)
    def opt(mask):
        k = mask.bit_count()
        if k == len(v):
            return 0
        return max([r[v[k]][v[j]] + opt(mask | (1 << j))
                    for j in range(len(v)) if not (mask >> j & 1)
                    and r[v[k]][v[j]] >= 0] + [-10000])
    return opt(0)


def hall(r, cap, H):
    n = len(r)
    return min(sum(cap[y] * max(r[x][y] + a[y] - a[x]
                               for x in range(n) if r[x][y] >= 0)
                   for y in range(n))
               for a in product(range(H+1), repeat=n))


def main():
    n = 3
    off = [(i,j) for i in range(n) for j in range(n) if i!=j]
    cases = 0
    for vals in product(range(-1,3), repeat=len(off)):
        r = [[0 if x == y else -1 for y in range(n)] for x in range(n)]
        for (x,y),w in zip(off,vals):
            r[x][y] = w
        K = max(map(max,r)); d = [budget(r,x) for x in range(n)]
        for cap in product((1,2), repeat=n):
            c = reward(r,cap)
            for H in range(max(d)+1):
                h = hall(r,cap,H)
                err = sum(z*min(K,max(0,b+K-H)) for z,b in zip(cap,d))
                assert c <= h <= c+err,(r,cap,H,c,h,d,err)
                if H == max(d):
                    assert h==c,(r,cap,H,c,h,d)
                cases += 1
    sharp = 0
    for n in range(2,7):
        for K in range(1,4):
            for H in range(K*(n-1)+2):
                f = [0]*(H+1)
                for _ in range(n-1):
                    f = [min(f[x]+max(0,K+y-x) for x in range(H+1)) for y in range(H+1)]
                assert min(f)==max(0,K*(n-1)-H)
                sharp+=1
    print(f'PASS {cases} exact three-vertex weighted height/capacity cases; {sharp} sharp chain cases')

if __name__ == '__main__': main()
