"""Exact independent marked-state check of the joint exit-time formula and UPA tails."""
from fractions import Fraction as F
from math import comb
from collections import defaultdict

def rising(x, n):
    z = F(1)
    for i in range(n):
        z *= x + i
    return z

def harmonic(n):
    return sum((F(1, j) for j in range(1, n+1)), F(0))

def star(a, s):
    return rising(a+1, s-1)/rising(2*a+1, s-1)

def joint(a, r, m, n):
    t = m+n-r-1
    return (star(a, r)*a/(r+2*a)*comb(t, n-1)
            *rising(r+a, m-r)*rising(1+a, n-1)/rising(r+1+4*a,t))

def unshifted_tail(s, k):
    return F(4,(s+2)*(s+3))*(2*(harmonic(s-k+1)-harmonic(k))+(s+2)*(F(1,k+1)-F(1,s-k+2)))

def run():
    nc = nt = 0
    for a in map(F, ['1/4','1/2','1','3/2','3']):
        states = {}  # (r, old hub leaves, new hub leaves) at s total leaves
        sprob = F(1)
        for s in range(1, 36):
            assert sprob == star(a, s)
            for (r,m,n), val in states.items():
                assert val == joint(a,r,m,n), (a,r,m,n,val)
                nc += 1
            if a == 1:
                for k in range(1,s//2+1):
                    q = sum((v for (r,m,n),v in states.items() if min(m,n)>=k),F(0))
                    assert q == unshifted_tail(s,k), (s,k,q)
                    nt += 1
            nxt = defaultdict(F)
            nxt[s,s,1] += sprob*a/(s+2*a)
            for (r,m,n),val in states.items():
                nxt[r,m+1,n] += val*(m+a)/(s+4*a)
                nxt[r,m,n+1] += val*(n+a)/(s+4*a)
            sprob *= (s+a)/(s+2*a)
            states = dict(nxt)
    print(f'{nc} joint marked-state checks; {nt} exact unshifted tail checks PASS')

if __name__ == '__main__':
    run()
