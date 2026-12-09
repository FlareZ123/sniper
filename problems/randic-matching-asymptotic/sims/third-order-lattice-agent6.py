#!/usr/bin/env python3
"""Exact degree/matching/rank checks and Taylor replay for pendant-hub witnesses.
The all-graph lower bound is analytic in third-order-lattice-agent6.md.
"""
from fractions import Fraction as Q
from decimal import Decimal as D, localcontext
from itertools import combinations


def witness(k, s):
    b = k - 2*s
    assert s >= 1 and b >= 3
    H, L, B = range(s), range(s, 2*s), range(2*s, k)
    E = set(combinations(H, 2)) | {(i, i+s) for i in H} | {(i,j) for i in H for j in B}
    match = {(i, i+s): Q(1) for i in H}
    start = 2*s
    if b % 2:
        tri = set(combinations(range(start, start+3), 2))
        E |= tri
        match.update({e: Q(1,2) for e in tri})
        start += 3
    for i in range(start, k, 2):
        E.add((i, i+1)); match[i,i+1] = Q(1)
    return E, match


def rank(A):
    A = [[Q(x) for x in row] for row in A]
    r = 0
    for j in range(len(A[0])):
        pivot = next((i for i in range(r,len(A)) if A[i][j]),None)
        if pivot is None: continue
        A[r], A[pivot] = A[pivot], A[r]
        for i in range(r+1,len(A)):
            if A[i][j]:
                c = A[i][j]/A[r][j]
                for h in range(j,len(A[0])): A[i][h] -= c*A[r][h]
        r += 1
    return r


def formula(k,s):
    b = k-2*s
    h = D(b+s); d = D(s+1)
    R = D(s*(b if b%2==0 else b-3))/(d*h).sqrt() + D(b if b%2==0 else b-3)/(2*d)
    if b % 2: R += D(3*s)/((d+1)*h).sqrt() + D(3)/(d+1)
    R += D(s*(s-1))/(2*h) + D(s)/h.sqrt()
    return R


def poly_mul(A,B):
    return [sum((A[j]*B[i-j] for j in range(i+1)),Q(0)) for i in range(3)]


def check_taylor(delta):
    # z=1/t.  Coefficients through z^2 of (s/sqrt(s+1))/sqrt(t)
    d=Q(delta)
    A=poly_mul([1,d,0],[1,-(d+1)/2,3*(d+1)**2/8])
    # b/sqrt(b+s)/t^(3/2)
    B=poly_mul([1,0,-2],[1,0,Q(1,2)])
    cross=poly_mul(A,B)
    inner=[x/2 for x in poly_mul([1,0,-2],[1,-(d+1),(d+1)**2])]
    total=[x+y for x,y in zip(cross,inner)]
    assert total == [Q(3,2),-1,(3*d*d+10*d-13)/8]
    assert total[2] == -Q(8,3)+Q(3,8)*(d+Q(5,3))**2


def main():
    with localcontext() as ctx:
        ctx.prec=70
        checked=0
        for k in range(12,75):
            for s in range(1,min(5,(k-3)//2)+1):
                E, y=witness(k,s)
                A=[[0]*k for _ in range(k)]
                inc=[Q(0)]*k
                for u,v in E: A[u][v]=A[v][u]=1
                for (u,v),w in y.items():
                    assert (u,v) in E
                    inc[u]+=w;inc[v]+=w
                assert inc==[Q(1)]*k
                if k%2==0: assert all(w==1 for w in y.values())
                assert rank(A)==k
                deg=list(map(sum,A)); b=k-2*s
                assert deg[:s]==[b+s]*s and deg[s:2*s]==[1]*s
                calc=sum((D(1)/D(deg[u]*deg[v]).sqrt() for u,v in E),D(0))
                assert abs(calc-formula(k,s)) < D('1e-60')
                checked+=1
        for i in range(-40,41): check_taylor(Q(i,12))
        print(f'{checked} exact fractional/ordinary matching, rank, degree and high-precision index witness checks; 81 exact rational Taylor identities.')
        print('t      nearest hub count     R - claimed asymptotic     sqrt(t) * error')
        # Integer t gives exact cube roots; also shift t by small fractional amounts, then choose nearest k.
        for k in [10**3, 10**6, 10**9,10**12,10**15, 123456789, 987654321123]:
            t=(D(k).ln()/3).exp(); s=int((t-D(5)/3).to_integral_value()); d=D(s)-t
            asym=D(3)/2*t*t-t+(3*d*d+10*d-13)/8
            err=formula(k,s)-asym
            print(f'{t:.7f} {s:10d} {err:.10f} {t.sqrt()*err:.7f}')


if __name__=='__main__': main()
