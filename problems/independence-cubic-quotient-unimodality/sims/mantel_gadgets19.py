"""Diagnostic for weighted bipartite private-leaf covers.
Requires numpy. The proof is analytic; the finite test uses exact integer
convolution and a deterministic arithmetic check of a sampled certificate.
"""
import numpy as np


def sample(a, epsilon, T, seed):
    rng = np.random.default_rng(seed)
    r = (1-epsilon)*a
    L = int(T*r)
    w = rng.poisson(2*r*rng.random(2*a)*rng.gamma(0.5, 1, 2*a))
    x, y = w[:a], w[a:]
    x = x[x <= L]
    y = y[y <= L]
    return np.bincount(x, minlength=L+1), np.bincount(y, minlength=L+1)


def certificate(x, y):
    # int64 is exact as long as (sum x)(sum y) < 2^63.
    n = int(x.sum()) * int(y.sum())
    assert n < 2**63
    c = np.convolve(x, y)
    counts = x+y
    tail = counts.sum()-np.cumsum(counts)
    valid = np.all(c[:len(tail)] >= tail)
    W = int(sum(int(i)*int(k) for i,k in enumerate(counts)))
    assert W == int(tail.sum())
    return bool(valid), W, int((c[:len(tail)]-tail).min())


def decrement_max(x, y):
    x, y = x.copy(), y.copy()
    w = max(np.flatnonzero(x)[-1] if x.any() else 0,
            np.flatnonzero(y)[-1] if y.any() else 0)
    if w == 0:
        return x, y
    z = x if x[w] else y
    z[w] -= 1
    z[w-1] += 1
    return x,y


def main():
    for a, eps, T in [(200, .35, 2), (1000, .3, 3), (3000,.25,3), (6000,.22,4)]:
        for seed in range(10):
            x,y=sample(a,eps,T,seed)
            valid,W,margin=certificate(x,y)
            if valid:
                print(a,eps,T,seed,'W=',W,'W/(2a)^2=',W/(4*a*a),'margin=',margin,flush=True)
                for _ in range(20):
                    x,y=decrement_max(x,y)
                    valid2,W2,_=certificate(x,y)
                    assert valid2 and W2==W-1
                    W=W2
                break
        else:
            print(a,eps,T,'no valid certificate among 10 seeds',flush=True)

if __name__ == '__main__': main()
