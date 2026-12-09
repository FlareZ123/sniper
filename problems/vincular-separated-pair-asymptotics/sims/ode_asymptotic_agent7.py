#!/usr/bin/env python3
"""Exact recurrence from logarithmic ODE; optional numerical asymptotic diagnostic."""
import argparse


def ode_counts(N):
    c, a = [0], [1]
    for n in range(N):
        p = 1
        total = 2*c[n] + 1 + 2*(n == 0) - (n == 1)
        for k in range(n):
            total += p*c[k+1]
            p = p*(n-k)//(k+1)
        q, rem = divmod(total, 3)
        assert rem == 0
        c.append(q)
        p, total = 1, 0
        for k in range(n+1):
            total += p*c[k+1]*a[n-k]
            p = p*(n-k)//(k+1)
        a.append(total)
    return c, a


def stirling_counts(N):
    T = [[0]*(N+2) for _ in range(N+1)]
    T[0][0] = 1
    for n in range(N):
        for k in range(1, n+2):
            T[n+1][k] = k*(T[n][k]+T[n][k-1])
    return [0]+[sum(T[i][k]*(T[n-1-i][k]+T[n-1-i][k+1])
                    for i in range(n) for k in range(n))
                for n in range(1, N+1)]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--max-n', type=int, default=1000)
    parser.add_argument('--diagnostic', action='store_true')
    args = parser.parse_args()
    c, a = ode_counts(args.max_n)
    K = min(args.max_n, 40)
    assert c[:K+1] == stirling_counts(K)
    if args.max_n >= 10:
        assert c[:11] == [0,1,1,2,5,16,63,294,1585,9692,66275]
        assert a[:11] == [1,1,2,6,23,107,585,3669,25932,203768,1761109]
    print(f'PASS exact divisions through {args.max_n}, independent ordered Stirling through {K}')
    if not args.diagnostic:
        return
    import mpmath as mp
    mp.mp.dps = 60
    R = mp.log(4)
    b = mp.pi/mp.sqrt(R)
    C = 2*mp.exp(-3)*(b/2)**(mp.mpf(1)/3)/mp.sqrt(3*mp.pi)
    kappa = 3*(b/2)**(mp.mpf(2)/3)
    d1 = b*(1-R)/4-5/(18*b)
    d2 = b*b*(1-R)**2/32 + 53*R/72 - mp.mpf(17)/72 - 35/(648*b*b)
    print('d1=', mp.nstr(d1,18), 'd2=',mp.nstr(d2,18))
    for n in sorted(set([50,100,200,400,600,800,1000,1200,args.max_n])):
        if n <= 0 or n > args.max_n:
            continue
        s = (b/(2*n))**(mp.mpf(1)/3)
        logratio = (mp.log(a[n])-mp.loggamma(n+1)+n*mp.log(R)-mp.log(C)
                    +mp.mpf(5)/6*mp.log(n)-kappa*n**(mp.mpf(1)/3))
        q = mp.exp(logratio)
        print(n, 'ratio=', mp.nstr(q,12), 'd2 estimate=',mp.nstr((q-1-d1*s)/s**2,12),
              'third scaled residual=',mp.nstr((q-1-d1*s-d2*s*s)/s**3,12))

if __name__ == '__main__':
    main()
