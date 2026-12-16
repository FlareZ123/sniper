#!/usr/bin/env python3
"""Literal prime-power congruence checks for the matrix subgroup family.

No enumeration of the ambient automorphism group is used.  We solve the full
linear system T N_A <= N_B over Z/p^7 and project its solutions onto all five
diagonal residue blocks.  The predicted projection is five copies of the
ordinary intertwiner space.  This is finite corroboration of the analytic
proof, not a proof of the all-prime/all-dimension theorem.
"""
from itertools import product
from random import Random
from time import perf_counter
import json

LENGTHS = (7, 6, 4, 3, 1)


def rank(rows, p):
    a = [[x % p for x in r] for r in rows if any(x % p for x in r)]
    if not a:
        return 0
    k = 0
    for j in range(len(a[0])):
        q = next((i for i in range(k, len(a)) if a[i][j]), None)
        if q is None:
            continue
        a[k], a[q] = a[q], a[k]
        inv = pow(a[k][j], -1, p)
        a[k] = [x * inv % p for x in a[k]]
        for i in range(k + 1, len(a)):
            c = a[i][j]
            if c:
                a[i] = [(x-c*y) % p for x, y in zip(a[i], a[k])]
        k += 1
        if k == len(a):
            break
    return k


def matmul(a, b, p):
    return [[sum(x*y for x,y in zip(row,col)) % p
             for col in zip(*b)] for row in a]


def prime_power_kernel_projection(rows, nvars, p, exponent, selected):
    """Project ker(A mod p^exponent) mod p, using local-ring elimination.

    Column operations are tracked only modulo p on the selected output rows.
    At each stage choose a coefficient of minimal p-valuation.  It divides
    every remaining coefficient in the local ring, so ordinary row/column
    clearing is valid.  Nonzero diagonal variables vanish in the mod-p kernel;
    the remaining transformed columns span the desired projection.
    """
    modulus = p**exponent
    a = [[x % modulus for x in row] for row in rows]
    track = [[int(i == j) for j in range(nvars)] for i in selected]
    def valuation(x):
        if not x:
            return exponent
        n = 0
        while x % p == 0:
            x //= p
            n += 1
        return n
    k = 0
    nr = len(a)
    while k < min(nr, nvars):
        pivot = None
        best = exponent
        for i in range(k, nr):
            for j in range(k, nvars):
                v = valuation(a[i][j])
                if v < best:
                    best, pivot = v, (i,j)
                    if v == 0:
                        break
            if best == 0:
                break
        if pivot is None:
            break
        i,j = pivot
        a[k],a[i] = a[i],a[k]
        if j != k:
            for row in a:
                row[k],row[j] = row[j],row[k]
            for row in track:
                row[k],row[j] = row[j],row[k]
        divisor = p**best
        inv = pow(a[k][k] // divisor, -1, modulus)
        a[k] = [x*inv % modulus for x in a[k]]
        assert a[k][k] == divisor
        for i in range(k+1,nr):
            c = a[i][k] // divisor
            if c:
                a[i] = [(x-c*y) % modulus for x,y in zip(a[i],a[k])]
        for j in range(k+1,nvars):
            c = a[k][j] // divisor
            if c:
                # All entries below the pivot in column k are already zero.
                a[k][j] = 0
                for row in track:
                    row[j] = (row[j]-c*row[k]) % p
        k += 1
    return [[track[i][j] % p for i in range(len(selected))]
            for j in range(k,nvars)]


def literal_system(left, right, p):
    """T:D_m -> D_n, with all image-generator coefficients as variables."""
    m,n = len(left),len(right)
    nm = n*m
    nvars = 34*nm  # 25 T blocks, nine generator-coordinate blocks
    def tid(i,j,r,c):
        return ((5*i+j)*n+r)*m+c
    def sid(out,src,r,c):
        return 25*nm + ((3*out+src)*n+r)*m+c
    # Generator column g has order p^3,p^3,p respectively.
    def generators(matrix):
        d = len(matrix)
        g = [[[0 for _ in range(3*d)] for _ in range(d)] for _ in range(5)]
        for h in range(d):
            g[0][h][h] = p**4
            g[3][h][h] = p
            g[4][h][h] = 1
            g[1][h][d+h] = p**3
            g[2][h][d+h] = p**2
            g[4][h][d+h] = 1
            g[2][h][2*d+h] = p**3
            for r in range(d):
                g[3][r][2*d+h] = p**2 * matrix[r][h]
        return g
    ga,gb = generators(left),generators(right)
    rows=[]
    for i,li in enumerate(LENGTHS):
        scale=p**(7-li)
        for r in range(n):
            for src in range(3):
                for c in range(m):
                    row=[0]*nvars
                    for j,lj in enumerate(LENGTHS):
                        for k in range(m):
                            row[tid(i,j,r,k)] += scale*p**max(li-lj,0)*ga[j][k][src*m+c]
                    for out in range(3):
                        factor=p**2 if src==2 and out<2 else 1
                        for k in range(n):
                            row[sid(out,src,k,c)] -= scale*factor*gb[i][r][out*n+k]
                    rows.append(row)
    selected=[tid(i,i,r,c) for i in range(5) for r in range(n) for c in range(m)]
    return rows,nvars,selected


def check_projection(a,b,p):
    rows,nvars,selected = literal_system(a,b,p)
    proj=prime_power_kernel_projection(rows,nvars,p,7,selected)
    m,n=len(a),len(b)
    nm=m*n
    for vector in proj:
        c=[vector[r*m:(r+1)*m] for r in range(n)]
        assert all(vector[k*nm:(k+1)*nm]==vector[:nm] for k in range(5))
        assert matmul(c,a,p)==matmul(b,c,p)
    # Rank of the ordinary intertwiner equations.
    equations=[]
    for i in range(n):
        for j in range(m):
            row=[0]*nm
            for k in range(m): row[i*m+k]+=a[k][j]
            for k in range(n): row[k*m+j]-=b[i][k]
            equations.append(row)
    expected=nm-rank(equations,p)
    observed=rank(proj,p)
    assert observed==expected,(p,a,b,observed,expected)
    return expected


def all_matrices(n,p):
    for v in product(range(p),repeat=n*n):
        yield [list(v[i*n:(i+1)*n]) for i in range(n)]


def family_count(p, degree):
    """Coefficient of product_(j>=1) (1-p*t^j)^-1."""
    dp=[1]+[0]*degree
    for j in range(1,degree+1):
        for n in range(j,degree+1):
            dp[n]+=p*dp[n-j]
    return dp


def main():
    start=perf_counter()
    rng=Random(151214)
    checks=0
    hist={}
    for p in (2,3,5,7):
        for a in range(p):
            for b in range(p):
                d=check_projection([[a]],[[b]],p)
                hist[str(d)]=hist.get(str(d),0)+1
                checks+=1
    mats=list(all_matrices(2,2))
    for a in mats:
        for b in mats:
            d=check_projection(a,b,2)
            hist[str(d)]=hist.get(str(d),0)+1
            checks+=1
    for p in (2,3,5):
        for m,n in ((1,2),(2,1),(2,2),(2,3),(3,2),(3,3)):
            for _ in range(8):
                a=[[rng.randrange(p) for _ in range(m)] for _ in range(m)]
                b=[[rng.randrange(p) for _ in range(n)] for _ in range(n)]
                d=check_projection(a,b,p)
                hist[str(d)]=hist.get(str(d),0)+1
                checks+=1
    print(json.dumps({"literal_congruence_projections":checks,"status":"PASS",
        "intertwiner_dimension_histogram":hist,
        "family_counts_m0_through_8":{str(p):family_count(p,8) for p in (2,3,5)},
        "seed":151214,"seconds":round(perf_counter()-start,3)},indent=2))


if __name__=="__main__":
    main()
