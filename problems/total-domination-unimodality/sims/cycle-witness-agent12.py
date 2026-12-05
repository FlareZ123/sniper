#!/usr/bin/env python3
"""Exact certificate for a nonunimodal total-domination polynomial.
No external packages; checks survive python -O. Polynomials are coefficient lists.
"""
from math import comb
from hashlib import sha256


def require(ok, message):
    if not ok:
        raise SystemExit(message)


def add(a,b):
    if len(a)<len(b):
        a,b=b,a
    c=a.copy()
    for i,x in enumerate(b):
        c[i]+=x
    return c


def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for j,y in enumerate(b):
        if y:
            for i,x in enumerate(a):
                c[i+j]+=x*y
    return c


def independence(m,s,k):
    require(m>=2 and s>=1 and k>=2, 'invalid parameters')
    A=[comb(k*s,i) for i in range(k*s+1)]
    b=[0]+[comb(s,i)*(2**k-1)**i for i in range(1,s+1)]
    # T_A T_B = [[A,b],[1,b]], A=1+a, a=A-1.
    def diagonal(start):
        u,v=([1],[0]) if start==0 else ([0],[1])
        for _ in range(m):
            u,v=add(mul(u,A),v),mul(add(u,v),b)
        return u if start==0 else v
    p=add(diagonal(0),diagonal(1))
    while p[-1]==0:
        p.pop()
    require(len(p)==m*k*s+1 and p[0]==1,'bad independence degree or constant')
    return p


def brute_sites(m,s,k):
    a=[0]+[comb(k*s,i) for i in range(1,k*s+1)]
    b=[0]+[comb(s,i)*(2**k-1)**i for i in range(1,s+1)]
    out=[0]
    for mask in range(1<<(2*m)):
        if any((mask>>i)&1 and (mask>>((i+1)%(2*m)))&1 for i in range(2*m)):
            continue
        p=[1]
        for i in range(2*m):
            if (mask>>i)&1:
                p=mul(p,a if i%2==0 else b)
        out=add(out,p)
    return out


def scalar_partition(m,s,k):
    # independent occupancy count on a 2m-cycle at common activity lambda
    lam=2**(k*s)-1
    return sum((2*m*comb(2*m-j,j)//(2*m-j))*lam**j for j in range(m+1))


def coeff(p,N,L,i):
    # [x^i] x^(N+1) (1+x)^L I(F,1/x)
    j0=i-N-1
    require(0<=j0 and j0+len(p)-1<=L,'coefficient window outside binomial range')
    b=comb(L,j0)
    d=0
    for j,a in enumerate(p):
        d+=a*b
        if j+1<len(p):
            q,r=divmod(b*(L-j0-j),j0+j+1)
            require(r==0,'binomial recurrence failed')
            b=q
    return d


def main():
    for m in range(2,6):
        for s in (1,2):
            for k in (2,3):
                p=independence(m,s,k)
                require(p==brute_sites(m,s,k),'site enumeration mismatch')
                require(sum(p)==scalar_partition(m,s,k),'scalar count mismatch')
    # Explicit graph: C_256 alternating independent sets of 18 vertices and
    # disjoint unions of six K_7; complete joins between adjacent sites only.
    m,s,k=128,6,3
    b=2**k-1
    N=m*s*(k+b)
    E=m*(2*k*b*s*s+comb(b,2)*s)
    L=E+1
    indices=(111519,111579,111704)
    p=independence(m,s,k)
    Z=sum(p)
    require(Z==scalar_partition(m,s,k),'main scalar count mismatch')
    d=[coeff(p,N,L,i) for i in indices]
    require(d[0]>d[1] and d[2]>d[1],'no strict valley')
    normal=Z*comb(L,L//2)
    scale=10**9
    intervals=[(x*scale//normal,x*scale//normal+1) for x in d]
    require(intervals[0][0]>intervals[1][1] and intervals[2][0]>intervals[1][1], 'intervals overlap')
    print('m,s,k:',m,s,k)
    print('F vertices, edges:',N,E,'G order:',N+E+2)
    print('indices:',indices)
    print('mode-normalized coefficient intervals (scale 10^9):',intervals)
    print('independence degree:',len(p)-1,'partition bit length:',Z.bit_length())
    print('coefficient sha256:',*[sha256(x.to_bytes((x.bit_length()+7)//8,'big')).hexdigest() for x in d])
    print('PASS 16 complete site enumeration checks; exact strict valley')


if __name__=='__main__':
    main()
