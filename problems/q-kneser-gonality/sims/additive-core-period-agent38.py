#!/usr/bin/env python3
"""Exact additive-core-period rank check for Agent 27's binary rank-five core."""
d=5; h=d-1; k=2*d-1; q=1<<d; poly=37
pi=[1,2,4,14,23]; delta=[9,3,7,19,15]
def mul(a,b):
    z=0
    while b:
        if b&1: z^=a
        b>>=1; a<<=1
        if a&q: a^=poly
    return z
def tr(a):
    z=0
    for _ in range(d):
        z^=a; a=mul(a,a)
    assert z in (0,1)
    return z
def ev(cols,x):
    z=0
    for j,c in enumerate(cols):
        if (x>>j)&1: z^=c
    return z
def psi(z): return z^tr(z)
def rk(rows):
    basis={}
    for r in rows:
        while r:
            j=r.bit_length()-1
            if j in basis: r^=basis[j]
            else: basis[j]=r; break
    return len(basis)
# Variables: column-major T entries, followed by low switch bits and high bit.
rows=[]
for a in range(q):
    proj=[1<<j for j in range(d)]+[mul(a,psi(1<<(j+1))) for j in range(h)]
    for j in range(d):
        w=1<<j
        inp=w | ((mul(ev(pi,a),w)>>1)<<d)
        for b in range(d):
            row=0
            for c in range(k):
                if inp>>c&1:
                    for r in range(k):
                        if proj[r]>>b&1: row^=1<<(k*c+r)
            if delta[j]>>b&1: row^=1<<(k*k+a)
            rows.append(row)
# High quotient difference is identity in the compressed X,Z bases.
for j in range(h):
    for b in range(h):
        rows.append((1<<(k*(d+j)+d+b)) ^ ((1<<(k*k+q)) if j==b else 0))
n=k*k+q+1
r=rk(rows)
# T0(w,z)=(delta(w),0) swaps all low pairs, fixes high pair.
cols=delta+[0]*h
witness=sum(c<<(k*j) for j,c in enumerate(cols)) | (((1<<q)-1)<<(k*k))
assert all((row&witness).bit_count()%2==0 for row in rows)
assert rk(cols)==d and r==n-1
print(f'PASS: {len(rows)} exact equations, {n} unknowns, rank {r}, unique nonzero period has rank {rk(cols)}')
