#!/usr/bin/env python3
"""Exact certificate for the r=4 restricted-sum exclusion.
Only Python standard library. See exact-four-agent70.md for the analytic cutoff
and proofs that these necessary quotient tests are exhaustive.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb, factorial

R = 4

def uniform(c, r=R):
    """Indexed r-subsets of a residue multiset: exact cyclic counts."""
    d, m = len(c), sum(c)
    N = comb(m, r)
    if N % d:
        return False
    dp = [[0] * d for _ in range(r + 1)]
    dp[0][0] = 1
    for x, n in enumerate(c):
        for k in range(r, 0, -1):
            for j in range(1, min(n, k) + 1):
                b, shift = comb(n, j), j*x % d
                for y, v in enumerate(dp[k-j]):
                    dp[k][(y+shift) % d] += b*v
    return dp[r] == [N//d]*d

def compositions(m, p):
    if p == 1:
        yield (m,)
    else:
        for n in range(m+1):
            for t in compositions(m-n, p-1):
                yield (n,) + t

@lru_cache(None)
def prime_counts(m, p, r=R):
    """All uniform projected multisets in F_p; center sum to zero if p !| m.
    Recursion through moments modulo p, including degree p-1.
    """
    assert p > r and all(p % j for j in range(2, p))
    N = comb(m, r)
    assert N % p == 0
    fac = [factorial(k) % p for k in range(p)]
    target = [(N//p)*sum(pow(x, k, p) for x in range(p))*pow(fac[k], -1, p) % p
              for k in range(p)]
    E = [m % p] + [0]*(p-1)  # E[k] = normalized moment P_k/k!
    F = [[0]*p for _ in range(r+1)]  # coefficient of elementary symmetric polynomial
    for j in range(r+1):
        F[j][0] = comb(m, j) % p
    powers = [[pow(a, k, p) for k in range(p)] for a in range(r+1)]
    invj = [0]+[pow(j, -1, p) for j in range(1, r+1)]
    D = [[0]*p for _ in range(r+1)]
    for j in range(1, r+1):
        for k in range(1, p):
            D[j][k] = sum((-1)**(a-1)*powers[a][k-1]*F[j-a][0]
                          for a in range(1, j+1)) % p
    invD = [pow(d, -1, p) if d else None for d in D[r]]
    mat = [[pow(x, -k, p) for k in range(1, p)] for x in range(1, p)]
    result = set()
    leaves = 0

    def finish():
        nonlocal leaves
        leaves += 1
        P = [E[k]*fac[k] % p for k in range(p)]
        c = [(m-P[-1]) % p] + [(-sum(P[k]*mat[x-1][k-1] for k in range(1,p))) % p
                                for x in range(1,p)]
        rem = m-sum(c)
        if rem < 0 or rem % p:
            return
        for extra in compositions(rem//p, p):
            cc = tuple(a+p*b for a,b in zip(c,extra))
            if uniform(cc,r):
                result.add(cc)

    def rec(k):
        if k == p:
            finish()
            return
        # First compute F[j][k] with E[k]=0, ascending j by Newton.
        E[k] = 0
        for j in range(1,r+1):
            F[j][k] = invj[j]*sum((-1)**(a-1)*sum(powers[a][h]*E[h]*F[j-a][k-h]
                                      for h in range(k+1)) for a in range(1,j+1)) % p
        constants = [F[j][k] for j in range(r+1)]
        delta = (target[k]-constants[r]) % p
        if invD[k] is not None:
            vals = [delta*invD[k] % p]
        elif delta:
            return
        else:
            vals = range(p)
        if k == 1 and m % p:
            vals = [0] if 0 in vals else []
        for v in vals:
            E[k] = v
            for j in range(1,r+1):
                F[j][k] = (constants[j]+D[j][k]*v) % p
            rec(k+1)

    rec(1)
    return tuple(sorted(result)), leaves

def reps(cs,p):
    """Choose representatives under multiplication by F_p^*."""
    return [c for c in cs if c == min(tuple(c[(i*pow(k,-1,p)) % p] for i in range(p))
                                      for k in range(1,p))]

def null_basis(A,p):
    """Basis of the kernel over the prime field F_p, by row elimination."""
    A = [[v % p for v in row] for row in A]
    n, m = len(A[0]), len(A)
    k, piv = 0, []
    for j in range(n):
        i = next((i for i in range(k,m) if A[i][j]),None)
        if i is None:
            continue
        A[i],A[k] = A[k],A[i]
        v = pow(A[k][j],-1,p)
        A[k] = [(x*v) % p for x in A[k]]
        for i in range(m):
            if i != k and A[i][j]:
                v = A[i][j]
                A[i] = [(a-v*b) % p for a,b in zip(A[i],A[k])]
        piv.append(j)
        k += 1
        if k == m:
            break
    B = []
    for j in range(n):
        if j not in piv:
            v = [0]*n
            v[j] = 1
            for i,x in enumerate(piv):
                v[x] = -A[i][j] % p
            B.append(v)
    return B

def Dcols(c,r=R):
    """D[x][y] counts indexed r-subsets through a fixed index of residue x."""
    p = len(c)
    D = []
    for x,n in enumerate(c):
        if n == 0:
            D.append(None)
            continue
        cc = list(c)
        cc[x] -= 1
        dp = [[0]*p for _ in range(r)]
        dp[0][0] = 1
        for z,nz in enumerate(cc):
            for k in range(r-1,0,-1):
                for j in range(1,min(nz,k)+1):
                    b,s = comb(nz,j),j*z % p
                    for y,v in enumerate(dp[k-j]):
                        dp[k][(y+s) % p] += b*v
        D.append([dp[r-1][(y-x) % p] for y in range(p)])
    return D

def joint(c,q,r=R):
    """Lift p projection to F_p x F_q, enforcing uniform indexed r-sums.
    Output (number of survivors, normalized kernel dimension, tested sorted
    kernel vectors, vectors passing the optional q-only sieve).
    """
    p,m = len(c),sum(c)
    assert p != q and comb(m,r) % (p*q) == 0
    xs = [x for x,n in enumerate(c) for _ in range(n)]
    D = Dcols(c,r)
    A = [[D[x][y]-D[x][0] for x in xs] for y in range(1,p)]
    qc = set(prime_counts(m,q,r)[0]) if q > r else None
    if qc is not None and m % q:
        A.append([1]*m)  # unique translation making sum of q coordinates zero
    else:
        A.append([1]+[0]*(m-1))  # translate first indexed element to zero
    B = null_basis(A,q)
    dim = len(B)
    dup = [i for i in range(1,m) if xs[i] == xs[i-1]]
    mp = [[x+p*((a-x)*pow(p,-1,q) % q) for a in range(q)] for x in xs]
    tests = filt = good = 0
    for coefs in product(range(q),repeat=dim):
        f = [sum(a*v[i] for a,v in zip(coefs,B)) % q for i in range(m)]
        if any(f[i] < f[i-1] for i in dup):
            continue  # permuting equal p residues changes no subset sums
        tests += 1
        if qc is not None and tuple(f.count(a) for a in range(q)) not in qc:
            continue
        filt += 1
        cc = [0]*(p*q)
        for i,a in enumerate(f):
            cc[mp[i][a]] += 1
        good += uniform(cc,r)
    return good,dim,tests,filt

def main():
    # Analytic cutoff m<=627. Odd N,m>=30 excluded by fourth moment.
    even = {}
    for m in range(8,628):
        if comb(m,4) % 2 == 0:
            roots = [u for u in range(m%2,m+1,2)
                     if u**4-(6*m-8)*u*u+3*m*(m-2) == 0]
            if roots:
                even[m] = roots
    assert even == {8:[2,6],17:[3],66:[6]},even
    print('order-2 survivors:',even)
    # m=66 is excluded analytically using root 6, see proof.
    odd = [m for m in range(8,30) if comb(m,4)%2]
    assert odd == [12,13,14,15,20,21,22,23,28,29]
    for m in [20,28,29]:
        assert comb(m,4)%3 == 0
        assert not any(uniform(c) for c in compositions(m,3))
    print('order-3 quotient excludes 20,28,29')
    # Small exact sanity check of the moment enumeration against direct counts.
    for m,p in [(8,5),(8,7),(12,5),(14,7),(22,5)]:
        direct = {c for c in compositions(m,p)
                  if (m%p==0 or sum(i*n for i,n in enumerate(c))%p==0) and uniform(c)}
        assert direct == set(prime_counts(m,p)[0]),(m,p)
    tests = filtered = 0
    rows = [(8,7,(2,5),3,2),(12,11,(5,),1,1),(13,13,(5,),1,1),
            (14,13,(7,),1,1),(15,13,(3,),7,2),(17,17,(2,),1,1),
            (21,19,(3,),10,2),(22,19,(5,),70,6),(23,23,(5,),1,1)]
    for m,p,qs,nc,nr in rows:
        cs,leaves = prime_counts(m,p)
        rs = reps(cs,p)
        assert (len(cs),len(rs)) == (nc,nr),(m,p,len(cs),len(rs))
        print('m,p,counts,reps,moment leaves:',m,p,len(cs),len(rs),leaves)
        for c in rs:
            for q in qs:
                ans = joint(c,q)
                print('  c,q,result:',c,q,ans)
                tests += ans[2]
                filtered += ans[3]
                if ans[0] == 0:
                    break
            else:
                raise AssertionError(('unexcluded projection',m,p,c))
    print('total normalized kernel vectors:',tests,'after q filter:',filtered)
    print('PASS: no perfect exact-four basis with m>=8')

if __name__ == '__main__':
    main()
