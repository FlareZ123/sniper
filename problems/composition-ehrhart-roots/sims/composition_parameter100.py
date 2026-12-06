"""Exact certificate: (a,tail), a >= 1, total tail <= 12.

All arithmetic is integral. Each tail has a common alternating rational
sign grid for every integer a >= A, by forward-difference interpolation.
The finitely many a < A are tested separately by strict alternating signs.
No numerical root finding or assumption about a finite maximum a is used.
"""
from functools import lru_cache
from math import comb, factorial
import argparse


def compositions(n):
    if n == 0:
        yield ()
    else:
        for r in range(1, n + 1):
            for tail in compositions(n - r):
                yield (r,) + tail


@lru_cache(None)
def rising(a, b, j):
    """Ascending coefficients of product_{i<j}(a*x+b+i)."""
    if not j:
        return (1,)
    p = rising(a, b, j - 1)
    d = [0] * (j + 1)
    for i, v in enumerate(p):
        d[i] += (b + j - 1) * v
        d[i + 1] += a * v
    return tuple(d)


def pack(p, width):
    return int.from_bytes(b''.join(v.to_bytes(width, 'little') for v in p), 'little')


def unpack(v, width, n):
    b = v.to_bytes(width * n, 'little')
    return [int.from_bytes(b[i*width:(i+1)*width], 'little') for i in range(n)]


def residual(a, tail):
    """P(a,u) = (a+m)! E_(a,tail)(u-1)/(a! binom(a*u,a))."""
    m = sum(tail)
    n = a + m
    s = a
    # Work in x=-u, removing the common sign (-1)^(s-a+j).
    hs = [rising(a, a, j) for j in range(m + 1)]
    for r in tail:
        rs = [rising(r, 0, k) for k in range(n - s + 1)]
        # Every output coefficient is a sum of at most (n+1)^2
        # products of two coefficients and a binomial <= 2^n.
        bits = (max(max(p).bit_length() for p in hs)
                + max(max(p).bit_length() for p in rs)
                + n + 2*(n+1).bit_length() + 1)
        width = (bits + 7) // 8
        hp = [pack(p, width) for p in hs]
        rp = [pack(p, width) for p in rs]
        new = []
        for j in range(n - s - r + 1):
            value = sum(comb(s+r+j, r+j-l)*hp[l]*rp[r+j-l]
                        for l in range(r+j+1))
            new.append(unpack(value, width, s+r-a+j+1))
        s += r
        hs = new
    return [v*(-1)**(m-i) for i, v in enumerate(hs[0])]


def differences(rows):
    result = []
    while rows:
        result.append(rows[0])
        rows = [[b-a for a,b in zip(p,q)] for p,q in zip(rows, rows[1:])]
    return result


def scaled_eval(p, k, d):
    """d**degree times p(k/d)."""
    value, power = 0, 1
    for c in reversed(p):
        value = value*k + c*power
        power *= d
    return value


def sign_grid(ds, den):
    m = len(ds[0])-1
    out = []
    for k in range(den+1):
        sign = (-1)**(m-len(out))
        if sign*scaled_eval(ds[0], k, den) <= 0:
            continue
        if len(ds)>1 and sign*scaled_eval(ds[-1], k, den) < 0:
            continue
        if any(sign*scaled_eval(p,k,den)<0 for p in ds[1:-1]):
            continue
        out.append(k)
        if len(out)==m+1:
            return tuple(out)
    return None


def cert(tail, max_a=2, max_den=1024):
    m = sum(tail)
    cache = {}
    def get(a):
        if a not in cache:
            cache[a] = residual(a, tail)
        return cache[a]
    for a0 in (1,2,4,8,16,32,64,128):
        if a0>max_a:
            break
        ds = differences([get(a) for a in range(a0,a0+m+1)])
        den = 32
        while den<=max_den:
            grid = sign_grid(ds,den)
            if grid is not None:
                for a in range(1,a0):
                    finite_den = 32
                    while finite_den<=4096 and sign_grid([get(a)],finite_den) is None:
                        finite_den *= 2
                    assert finite_den<=4096, (tail,a,'finite grid failure')
                return a0, den, grid
            den *= 2
    raise AssertionError((tail,'no common sign grid'))


def count_points(comp,t):
    # Independent literal cumulative-sum count for nonnegative integer t.
    s=0
    dp=[1]
    for r in comp:
        s+=r
        nd=[0]*(s*t+1)
        for k,x in enumerate(dp):
            for h in range(s*t-k+1):
                nd[k+h]+=x*comb(h+r-1,r-1)
        dp=nd
    return sum(dp)


def check_small():
    checked=0
    for n in range(1,8):
        for c in compositions(n):
            p=residual(c[0],c[1:]);m=n-c[0]
            for t in range(m+1):
                u=t+1
                value=scaled_eval(p,u,1)
                lhs=value*factorial(c[0])*comb(c[0]*u,c[0])
                rhs=factorial(n)*count_points(c,t)
                assert lhs==rhs,(c,t)
                checked+=1
    return checked


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--lo',type=int,default=1)
    parser.add_argument('--hi',type=int,default=12)
    parser.add_argument('--start',type=int,default=0)
    parser.add_argument('--stop',type=int,default=10**30)
    parser.add_argument('--max-a',type=int,default=2)
    parser.add_argument('--max-den',type=int,default=1024)
    parser.add_argument('--skip-small',action='store_true')
    args=parser.parse_args()
    if not args.skip_small:
        print('independent literal evaluations:',check_small(),flush=True)
    for m in range(args.lo,args.hi+1):
        anchors={};dens={};count=0
        for i,tail in enumerate(compositions(m)):
            if i<args.start:
                continue
            if i>=args.stop:
                break
            A,d,grid=cert(tail,args.max_a,args.max_den)
            assert len(grid)==m+1 and all(x<y for x,y in zip(grid,grid[1:]))
            anchors[A]=anchors.get(A,0)+1
            dens[d]=dens.get(d,0)+1
            count+=1
        print(m,count,'anchors',anchors,'denominators',dens,flush=True)

if __name__=='__main__':
    main()
