#!/usr/bin/env python3
"""Independent literal Ehrhart numerator check for parallel classes (561,600,3).
Python 3 standard library only; all comparisons are exact integers.
"""
from math import comb
from hashlib import sha256

A = (561, 600, 3)
N = sum(A) + 1
DIM = N - 1

def row(n, end):
    """r[k] = binom(n+k,k), including k=0."""
    out = [1]
    for k in range(1, end + 1):
        out.append(out[-1] * (n+k) // k)
    return out

def direct():
    # Append nonnegative slack so total is 2m. No two violations possible.
    full = row(N-1, 2*DIM)
    e = full[::2]
    for s in A:
        inside = row(s-1, 2*DIM)
        outside = row(N-s-1, DIM)
        for m in range(1, DIM+1):
            e[m] -= sum(inside[2*m-i] * outside[i] for i in range(m))
    # Coefficients of (1-z)^N sum_m E(m) z^m. Degree <= DIM by Ehrhart.
    c = [(-1)**k*comb(N,k) for k in range(DIM+1)]
    return [sum(c[j]*e[k-j] for j in range(k+1)) for k in range(DIM+1)]

def binrow(n):
    out=[1]
    for k in range(1,n+1):
        out.append(out[-1]*(n-k+1)//k)
    return out

def anchor_free():
    # Total weak-composition count: even part of (1+x)^N.
    # Adding one coordinate to the forbidden class: T_{s,N}.
    h = [0]*(DIM+1)
    for k in range(N//2+1):
        h[k]=comb(N,2*k)
    for s in range(max(A)):
        weight=sum(s<a for a in A)
        u,v=binrow(s+1),binrow(N-s-2)
        for k in range(1,min(len(u),len(v)+1)):
            h[k]-=weight*u[k]*v[k-1]
    return h

def author_closed():
    def c(n,k):return comb(n,k) if 0<=k<=n else 0
    return [c(560,k)*c(603,k)-c(560,k-1)*c(603,k-1)
            +sum(c(s+1,k)*c(N-s-2,k-1) for s in range(600,604))
            -sum(c(s+1,k)*c(N-s-2,k-1) for s in range(3))
            for k in range(DIM+1)]

def signed_test(h):
    # R(y)=sum_{j=0}^d h[j] y^(d-j), u/v exact rational test point.
    d=len(h)-1
    u,v=-120341,79524000
    # Direct power sums, not the author's simultaneous Horner recurrence.
    up=[1]; vp=[1]
    for _ in range(d):
        up.append(up[-1]*u); vp.append(vp[-1]*v)
    P=sum(h[j]*up[d-j]*vp[j] for j in range(d+1))
    D=sum((d-j)*h[j]*up[d-j-1]*vp[j] for j in range(d))
    DD=sum((d-j)*(d-j-1)*h[j]*up[d-j-2]*vp[j] for j in range(d-1))
    assert P>0 and DD>0 and D*D < P*DD
    assert 10**6*D*D < P*DD
    print('strict Laguerre sign; million-fold margin; bit lengths:',P.bit_length(),D.bit_length(),DD.bit_length())
    return P,D,DD

def main():
    h=direct()
    assert h==anchor_free()==author_closed()
    assert all(x>=0 for x in h)
    assert h[0]==1 and all(x==0 for x in h[565:]) and h[564]>0
    print('literal direct Ehrhart, anchor-free, and frozen formula match:',len(h),'coefficients')
    print('dimension',DIM,'degree',564,'leading',h[564])
    print('first six',h[:6])
    print('coefficient sha256',sha256((','.join(map(str,h))+'\n').encode()).hexdigest())
    signed_test(h[:565])
if __name__=='__main__':main()
