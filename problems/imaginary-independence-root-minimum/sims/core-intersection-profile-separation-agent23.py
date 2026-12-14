#!/usr/bin/env python3
"""Exact nonredundancy check for one intermediate-subset profile cut.

The integer vector below satisfies every base linear row in Agent42's
maximum-core profile system for (n,r)=(25,12), but violates the new
(s,t,k)=(7,5,1) row by 812. It is a relaxation point, not a graph.
"""
from math import comb

C = lambda n, k: comb(n, k) if 0 <= k <= n else 0

def mul(v, w):
    a = [0] * 7
    for i, x in enumerate(v):
        for j, y in enumerate(w):
            a[i + j] += x * y
    for i in range(6, 3, -1):
        a[i - 2] -= 3 * a[i]
        a[i - 4] -= a[i]
    return tuple(a[:4])

def residue(s, k):
    if s == 0 and k == 0:
        return (1, 0, 0, 0)
    if s:
        return mul(residue(s - 1, k), (0, 1, 0, 0))
    return mul(residue(s, k - 1), (1, 1, 0, 0))

def base_system(n, r):
    m = n - r
    sk = [(s, k) for s in range(1, min(m, r) + 1)
          for k in range(r - s + 1)]
    A, b = [], []
    def add(row, rhs):
        A.append(row)
        b.append(rhs)
    def eq(row, rhs):
        add(row, rhs)
        add([-x for x in row], -rhs)
    def cl(s, k=0):
        return [int(ss == s and j >= k) for ss, j in sk]
    def cc(j):
        return [C(k, j - s) for s, k in sk]
    add([1] * len(sk), 2**m - 1)
    for s in range(2, min(m, r) + 1):
        for k in range(r - s + 1):
            add([s*x - (m-s+1)*y for x, y in zip(cl(s,k),cl(s-1,k))], 0)
    upper = [1] + [0] * r
    for i in range(r):
        part = n // r + (i < n % r)
        for j in range(i + 1, 0, -1):
            upper[j] += part * upper[j-1]
    for j in range(2, r + 1):
        add(cc(j), upper[j] - C(r,j))
    add(cc(2), C(n,2) - C(r,2))
    for j in range(2, r):
        add([(j+1)*x-(n-j)*y for x,y in zip(cc(j+1),cc(j))],
            (n-j)*C(r,j)-(j+1)*C(r,j+1))
    for q in range(n):
        a = 2*(2*q+1)-n
        add([a*x-3*y for x,y in zip(cc(2),cc(3))],
            n*q*(q+1)-a*C(r,2)+3*C(r,3))
    for j in range(2, r):
        a, z = r*(j+1), n*(r-j)
        add([a*x-z*y for x,y in zip(cc(j+1),cc(j))],
            z*C(r,j)-a*C(r,j+1))
    Smax = min(m,r)
    edges = cl(2)
    for s in range(3,Smax+1):
        z = C(m-2,s-2)
        add([z*x-y for x,y in zip(edges,cl(s))],z*C(m,2)-C(m,s))
    if Smax >= 3:
        triangles = cl(3)
        for q in range(m):
            z = 2*(2*q+1)-m
            add([z*x-3*y for x,y in zip(edges,triangles)],m*q*(q+1))
    for s in range(2,Smax+1):
        for k in range(1,r-s+1):
            a = (k+(s-1)*r+s-1)//s
            if a > r-1: continue
            z = C(m-1,s-1)
            add([x-y+z*w for x,y,w in zip(cl(s),cl(s,k),cl(1,a))],z*m)
    for s in range(3,Smax+1):
        for k in range(1,r-s+1):
            a = ((k-1)*(s-1)+r)//s+1
            z = m-s+1
            add([x-y-z*w+z*v for x,y,w,v in
                 zip(cl(s),cl(s,k),cl(s-1),cl(s-1,a))],0)
    for j in range(4):
        eq([residue(s,k)[j] for s,k in sk],-residue(0,r)[j])
    eq(cl(1),m)
    for i,(s,k) in enumerate(sk):
        row=[0]*len(sk);row[i]=1;add(row,C(m,s))
    return sk,A,b

def main():
    n,r=25,12
    data={
      (1,9):13,(2,6):18,(2,7):60,(3,3):6,(3,4):182,(3,5):54,(3,6):44,
      (4,2):16,(4,4):591,(4,6):108,(5,0):29,(5,4):1064,(5,6):194,
      (6,0):218,(6,1):14,(6,3):613,(6,4):613,(6,6):258,(7,0):1624,
      (7,5):92,(8,0):1224,(8,1):1,(8,4):62,(9,0):682,(9,1):1,
      (9,3):32,(10,0):273,(10,1):13,(11,0):78,(12,0):13,
    }
    sk,A,b=base_system(n,r)
    x=[data.get(key,0) for key in sk]
    assert all(v>=0 for v in x)
    violations=[i for i,(row,rhs) in enumerate(zip(A,b))
                if sum(a*v for a,v in zip(row,x))>rhs]
    assert not violations, violations[:5]
    def profile(s,k=0):
        return sum(v for (ss,j),v in data.items() if ss==s and j>=k)
    lhs=profile(7,0)-profile(7,1)
    rhs=comb(8,2)*(profile(5,0)-profile(5,4))
    assert sum(x)==8190 and sum(x)<=2**(n-r)-1
    assert (profile(7,0),profile(7,1),profile(5,0),profile(5,4))==(1716,92,1287,1258)
    assert (lhs,rhs,lhs-rhs)==(1624,812,812)
    print(f"PASS: all {len(b)} base rows; new cut violated by exactly {lhs-rhs}")
    print("This is a nonrealizability-neutral relaxation witness, not a graph.")

if __name__ == '__main__':
    main()
