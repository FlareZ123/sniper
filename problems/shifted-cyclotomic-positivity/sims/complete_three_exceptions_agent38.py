#!/usr/bin/env python3
"""Exact diagnostics for the two-gap completion; not proof premises."""
from fractions import Fraction as F
from itertools import product
from math import gcd, lcm, floor


def coords(p, x, i):
    j, k = [a for a in range(3) if a != i]
    L = lcm(x[j], x[k]); assert (p*L).denominator == 1
    a, b = L//x[j], L//x[k]; P = int(p*L) % L
    ej0 = P*pow(a, -1, b) % b if b > 1 else 0
    out = []
    for ej in range(ej0, x[j], b):
        ek = ((P-a*ej)//b) % x[k]
        v = [F(0)]*3; v[j], v[k] = F(ej,x[j]), F(ek,x[k])
        out.append(tuple(v))
    return min(out, key=sum)


def overlap_check():
    # Scale the abstract common lattice by 4L. The small residues are
    # 0,1,2,3 in this scale. Enumerate all admissible W<1/2, S-W>1/2.
    checked = odd_deficits = 0
    for L in range(2, 24):
        for a,b,c,d in product(range(4), repeat=4):
            for k in range(L//2+1):
                W = a+b+4*k
                if W >= 2*L: continue
                for M in range(2*L-1):
                    S = c+d+4*M
                    if S-W <= 2*L: continue
                    reps = [m for m in range(L) if 0 <= M-m < L]
                    if not reps: continue
                    best = max(sum(a+4*j < c+4*m and
                                   b+4*(k-j) < d+4*(M-m)
                                   for j in range(k+1)) for m in reps)
                    deficit = k+1-best
                    assert deficit <= 1
                    if deficit:
                        assert L%2 and k == L//2
                        odd_deficits += 1
                    checked += 1
    return checked, odd_deficits


def order_two_witness():
    s, nI, nJ = 22, 2, 3
    mI,mJ = s*nI+1, s*nJ+1
    nK = 1+2*lcm(mJ,nJ*mI)
    n = s*nI*nJ*nK
    ns = (nI,nJ,nK); r = tuple(s*a for a in ns)
    m = tuple(a+1 for a in r)
    x = (nI*mJ*m[2], nJ*mI, nK)
    assert all(gcd(x[i], x[j]) == 1 for i in range(3) for j in range(i))
    assert tuple(gcd(n,a) for a in x) == ns
    delta = F(1,n); v = tuple((1+delta)/a for a in m)
    # Normalize T=1. A concrete integral realization exists by common scaling.
    e=(1,1,1); u=(F(0), F(1,3), F(nK-1,nK)); ell=2
    p = tuple(delta-v[i] for i in range(3))
    alpha = tuple(coords(p[i],x,i) for i in range(3))
    H = tuple(sum(alpha[i])-p[i] for i in range(3))
    assert H==(2,2,1) # two actual gap suppliers, third represented
    assert all(sum(a>0 for a in alpha[i]) == 2 for i in range(3))
    h=tuple(H[i]-sum(u[j]<alpha[i][j] for j in range(3)) for i in range(3))
    aa=tuple((alpha[0][j]+alpha[1][j])%1 for j in range(3))
    HH=sum(aa)-p[0]-p[1]; hh=HH-sum(u[j]<aa[j] for j in range(3))
    K=-max(h[0],0)-max(h[1],0)+max(hh,0)
    A=tuple(int(u[i]>0 and h[i]<0) for i in range(3))
    E=sum(e[i]*v[i] for i in range(3)); b=sum((r[i]-1)*v[i]/2 for i in range(3))
    assert ell+sum(u)+E <= 2+delta+b
    assert K == -1 and sum(A)==0
    # Truncated reservoir cannot pay: last K-grid point cannot be above u_K;
    # the smallest strictly above I,J have sum >1.
    assert u[2]==F(nK-1,nK) and F(1,2)+F(2,3)>1
    betaI,betaK = 1-alpha[1][0],1-alpha[1][2]
    assert betaI==F(1,2*mJ)
    k=s+1; t=n-k
    w=(1+u[0]-k*betaI,u[1],u[2]-k*betaK)
    ep=(e[0],e[1]+k,e[2])
    assert 0<t<n and t%s != 0 and all(0<=ep[i]<r[i] for i in range(3))
    assert all(0<w[i]<1 and (w[i]*x[i]).denominator==1 for i in range(3))
    assert sum(ep[i]*v[i] for i in range(3))+F(t,n)+sum(w)==E+ell+sum(u)
    return n,x,m,r,e,u,K,w,t

if __name__=='__main__':
    print('overlap finite grid checks, odd one-unit cases:',overlap_check())
    print('exact new-reservoir witness:',order_two_witness())
    print('PASS')
