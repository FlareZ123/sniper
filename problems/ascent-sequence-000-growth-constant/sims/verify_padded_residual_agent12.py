"""Finite diagnostics for the padded weighted-rank comparison."""
from math import exp, expm1, log, factorial
from random import Random
from verify_bounded_multiplicity_agent12 import next_states


def quantities(r, x):
    E = [sum(x**k/factorial(k) for k in range(j+1)) for j in range(r+1)]
    w = [0.] + [E[j-1]/E[j] for j in range(1,r+1)]
    q = log(E[-1])
    phi = expm1(q)/q if q else 1.
    v = 1/(1+x)
    pad = (1+q)*v
    return w,q,phi,v,pad


def residual(c,h,r,x):
    w,q,phi,v,pad = quantities(r,x)
    W = sum(w[j] for j in c)
    B = sum(w[j] for j in c[:h])
    S = W+pad
    logg = -q*B/S
    val = 0.
    for i,(d,hh) in enumerate(next_states(c,h,r)):
        loggp = -q*sum(w[j] for j in d[:hh])/(sum(w[j] for j in d)+pad)
        val += w[c[i]] * exp(q*(i>=h)+loggp-logg)
    return (val-W*phi)/((1+q)**2*v*phi)


def main():
    rng = Random(20261203)
    mx = 0.
    total = 0
    for r in range(2,9):
        for x in [0.,1.,10.,1e2,1e4,1e8,1e16]:
            for N in [1,2,3,5,10,20,50,100,300]:
                for _ in range(10):
                    c = tuple(rng.randrange(1,r+1) for _ in range(N))
                    h = rng.randrange(N)
                    val = residual(c,h,r,x)
                    mx = max(mx,abs(val))
                    total += 1
                    assert abs(val)<100,(r,x,N,val)
    print(total,'padded residual samples PASS; maximum normalized residual',mx)


if __name__ == '__main__':
    main()
