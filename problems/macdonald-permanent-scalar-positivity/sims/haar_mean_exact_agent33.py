"""Exact rational Haar witness for Sra's Macdonald permanent, Agent33."""
from fractions import Fraction as F

def partitions(n, r, hi=None):
    if r == 1:
        if hi is None or n <= hi:
            yield (n,)
        return
    if hi is None:
        hi = n
    for k in range(min(n, hi), (n+r-1)//r-1, -1):
        for p in partitions(n-k, r-1, k):
            yield (k,) + p

def haar_mean_div_factorial(n, r, q, t):
    Q = [q**k for k in range(n+r+1)]
    row = [[F(1)] for _ in range(r)]
    fact = [[1] for _ in range(r)]
    poch = [F(1)]
    for k in range(1, n+r+1):
        poch.append(poch[-1]*(1-Q[k]))
    for i in range(r):
        for k in range(1, n+1):
            row[i].append(row[i][-1]*(Q[i]-t*Q[k-1]))
            fact[i].append(fact[i][-1]*(n+k-i-1))
    mean = F(0)
    core = F(0)
    count = 0
    for lam in partitions(n, r):
        z = F(1)
        for i,k in enumerate(lam):
            z *= row[i][k]/(poch[k+r-i-1]*fact[i][k])
        for i in range(r):
            for j in range(i+1,r):
                d = lam[i]-lam[j]+j-i
                z *= (1-Q[d])*d/(j-i)
        mean += z
        if not lam[-1]:
            core += z
        count += 1
    return mean, core, count

if __name__ == "__main__":
    mean, core, count = haar_mean_div_factorial(150,3,F(2,3),F(3,5))
    assert mean < 0 and core > 0
    ratio = mean/core
    assert F(-7751,1000000) < ratio < F(-7750,1000000)
    print("PASS:", count, "partitions; exact negative mean; ratio", float(ratio))
