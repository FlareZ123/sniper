#!/usr/bin/env python3
"""Exact formal diagnostics for the affine zero-shift spectral theorem."""
from fractions import Fraction as Q
from math import comb
from itertools import permutations

def mul(p, q):
    out = [Q(0)] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            out[i+j] += a*b
    return out

def next_f(f, c):
    v = [Q(0)] + f
    for j in range(len(v)-2, -1, -1):
        v[j] += (j+1+c)*v[j+1]
    return v

def dyck(n, c):
    d = {0: Q(1)}
    for _ in range(2*n):
        e = {}
        for h, w in d.items():
            e[h+1] = e.get(h+1, Q(0)) + w
            if h:
                e[h-1] = e.get(h-1, Q(0)) + (h+c)*w
        d = e
    return d.get(0, Q(0))

def check_formal(c, N=16):
    f = [[Q(1)]]
    for n in range(1, N+1):
        f.append(next_f(f[-1], c))
    m = [dyck(n, c) for n in range(N+1)]
    assert [p[0] for p in f] == m
    s = [[Q(1)]]
    for j in range(1, N+1):
        p = s[-1][:]
        if j >= 2:
            q = [Q(0)] + s[-2]
            p += [Q(0)] * (max(len(p),len(q))-len(p))
            for k, v in enumerate(q):
                p[k] += v
        s.append([v/(j+c) for v in p])
    checks = 0
    for n in range(N+1):
        for j in range(min(2*n,N)+1):
            rhs = sum((-1)**k*v*m[n-k] for k,v in enumerate(s[j]))
            lhs = f[n][j] if j <= n else 0
            assert lhs == rhs, (c,n,j,lhs,rhs)
            checks += 1
    return checks

def moments(c,a,z,N=4):
    f = [[Q(1)]]
    for n in range(1,N+1):
        row=f[-1]
        v=[sum(row[i]*comb(i,j)*z**(i-j) for i in range(j,len(row)))
           for j in range(len(row))]
        for j in range(len(v)-2,-1,-1):
            v[j] += a*(j+1+c)*v[j+1]
        f.append([Q(0)]+v)
    return f

def det3(F):
    out = [Q(0)]*7
    for p in permutations(range(3)):
        sign=(-1)**sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))
        term=[Q(sign)]
        for i,j in enumerate(p):
            term=mul(term,F[i+j])
        for k,v in enumerate(term):
            out[k]+=v
    return out

if __name__ == '__main__':
    cs=[Q(-1,2),Q(0),Q(1,4),Q(1,2),Q(1),Q(2),Q(8)]
    n=sum(check_formal(c) for c in cs)
    d=0
    for c in cs+[Q(-1)]:
        for a in [Q(1,2),Q(1),Q(3)]:
            for z in [Q(0),Q(1,3),Q(2)]:
                v=det3(moments(c,a,z))
                assert v[0]==v[1]==v[5]==v[6]==0
                assert v[4]==a*c*(a+z), (c,a,z,v)
                if z==0:
                    assert v[3]==a**3*(c+1)*(c+2)
                    assert v[2]==a**4*(c+1)**2*(c+2)*(c+3)
                d+=1
    print(f'PASS: {n} exact formal multiplier identities; {d} exact principal rank-three determinants')
