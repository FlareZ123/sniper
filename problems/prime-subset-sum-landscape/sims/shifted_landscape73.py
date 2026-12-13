"""Exact finite checks of shifted-target local-minimum counting (Agent73).
No finite test is used to prove the analytic asymptotics.
"""
import itertools
import math
import random

def exact_counts(weights, targets):
    """Return local-minimum counts and exact-target coefficients."""
    T = sum(weights)
    k = len(weights)
    local = dict.fromkeys(targets, 0)
    A = [0]
    for a in weights:
        A.append(A[-1] + a)
    coeff = [1]
    central = {}
    for j in range(k, -1, -1):
        if j < k:
            a = weights[j]
            old = coeff
            coeff = old + [0] * a
            for i, c in enumerate(old):
                coeff[i + a] += c
        lo = max(1, (weights[j-1]+1)//2) if j else 1
        hi = (weights[j]-1)//2 if j < k else T
        if lo <= hi:
            pref = [0]
            for c in coeff:
                pref.append(pref[-1] + c)
            def interval(l, h):
                l = max(l, 0)
                h = min(h, len(coeff)-1)
                return pref[h+1]-pref[l] if l <= h else 0
            for n in targets:
                local[n] += interval(n+lo, n+hi) + interval(n-hi-A[j], n-lo-A[j])
        if j == 0:
            for n in targets:
                central[n] = coeff[n] if 0 <= n < len(coeff) else 0
                local[n] += central[n]
    return {n: (local[n], central[n]) for n in targets}

def brute_counts(w,n):
    local = glob = 0
    md = sum(w)+1
    for bits in itertools.product((0,1), repeat=len(w)):
        s = sum(a*b for a,b in zip(w,bits))
        d = abs(s-n)
        if d < md:
            md = d
            glob = 1
        elif d == md:
            glob += 1
        if all(abs(s+(1-2*b)*a-n) > d for a,b in zip(w,bits)):
            local += 1
    return local, glob, md

def first_primes(n, odd=False):
    a=[]
    p=3 if odd else 2
    while len(a)<n:
        if all(p%d for d in range(2,math.isqrt(p)+1)):
            a.append(p)
        p+=1
    return a

def constants(w):
    # Floating diagnostics of truncated, absolutely convergent dyadic sums.
    G=1.
    C=0.
    A=B=0
    for j in range(len(w)):
        lo=max(1,(w[j-1]+1)//2) if j else 1
        hi=(w[j]-1)//2
        for d in range(lo,hi+1):
            c=2.**(-j)
            G+=2*c
            C+=c*((d+A/2)**2-B/4)
        A+=w[j]
        B+=w[j]**2
    return G,C

def main():
    rng=random.Random(73)
    cases=0
    for k in range(1,8):
        for _ in range(10):
            w=sorted(rng.sample(range(1,20), k))
            targets=list(range(sum(w)+1))
            got=exact_counts(w,targets)
            for n in targets:
                l,g,d=brute_counts(w,n)
                assert got[n] == (l,g if d==0 else 0), (w,n,got[n],l,g,d)
                cases+=1
    print(cases,'exact target checks PASS')
    G,C=constants(first_primes(100,True))
    print('G,C (floating truncations)',G,C)
    for k in [20,40,60,80,100,150,200]:
        w=first_primes(k,True)
        T=sum(w)
        V=sum(a*a for a in w)/4
        sig=math.sqrt(V)
        targets=[round(T/2+y*sig) for y in [0,.5,1,1.1,1.5,2]]
        vals=exact_counts(w,targets)
        print(k,[(round((n-T/2)/sig,5),
                  round((vals[n][0]/vals[n][1]-G)*V/C,5)) for n in targets])

if __name__ == '__main__':
    main()
