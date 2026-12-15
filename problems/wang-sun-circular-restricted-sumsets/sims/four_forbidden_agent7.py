#!/usr/bin/env python3
"""Exact scalar certificate for the four-forbidden mixed-primary proof.

Only integers, no group enumeration, no floating-point arithmetic.
Run: python3 four_forbidden_agent7.py
"""
from math import comb, isqrt

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def K(c,s,e):
    return sum((-1)**j*C(s,j)*C(c,e-j) for j in range(s+1))

def N2(a,b):
    return (a-b)**2-(a+b-2)

def Q3(a,b):
    return (a-b)**2-3*(a+b-2)+2

def F5(m,n):
    d=m+n-2
    x=m-n
    return x**4-(10*d-20)*x*x+15*d*d-50*d+24

def verify_identities():
    for a in range(3,74):
        for b in range(3,74):
            e,f=a-1,b-1
            c=e+f-2
            assert K(c,2,e)*e*f == C(c,e-1)*N2(a,b)
            c=e+f-3
            if a==3:
                assert 2*K(c,3,2)==(c-1)*(c-6)
            if a>=4 and b>=4:
                assert K(c,3,e)*e*f*(f-1)==C(c,e-1)*(f-e)*Q3(a,b)
            if a>=6 and b>=6:
                c=e+f-5
                assert K(c,5,e)*e*(e-1)*f*(f-1)*(f-2)==C(c,e-2)*(f-e)*F5(a,b)

def prime(q):
    return q>=2 and all(q%d for d in range(2,isqrt(q)+1))

def pair_bounds(primes):
    # A finite upper bound 73 suffices for b in every allowed cell.
    # Sentinel 1000 is larger than every allowed n.
    out={}
    for q in primes:
        for j in (2,3):
            bs=[1000]*21
            for a in range(3,21):
                for b in range(3,74):
                    v=N2(a,b) if j==2 else Q3(a,b)
                    if v and v%q==0 and (j==2 or a!=b):
                        bs[a]=b
                        break
            out[q,j]=[
                min((bs[a]+bs[aa] for a in range(3,m-2)
                     for aa in range(3,m-a+1)),default=1000)
                for m in range(21)]
    return out

def main():
    verify_identities()
    ps=[q for q in range(23,925) if prime(q)]
    T=pair_bounds(ps)
    total=modpass=0
    survivors=[]
    for i,r in enumerate(ps):
        for t in ps[i+1:]:
            for jr in ((2,3) if r<=70 else (2,)):
                for jt in ((2,3) if t<=70 else (2,)):
                    for m in range(6,21):
                        for n in range(m,min(r,67)+7-m):
                            total+=1
                            F=F5(m,n)
                            if m!=n and (F%r or F%t):
                                continue
                            modpass+=1
                            if T[t,jr][m]<=n and T[r,jt][m]<=n:
                                survivors.append((r,t,m,n,jr,jt))
    expected=[
        (41,43,20,20,2,2),(41,53,20,20,2,2),(41,89,20,20,2,2),
        (43,53,17,17,2,2),(43,53,18,18,2,2),
        (43,53,19,19,2,2),(43,53,20,20,2,2),
        (43,89,20,20,2,2),(53,89,20,20,2,2),
    ]
    assert total==8042008,(total,modpass,survivors)
    assert modpass==198980,(total,modpass,survivors)
    assert survivors==expected,survivors
    assert all(m==n and 17<=m<=20 for r,t,m,n,jr,jt in survivors)
    print("coefficient identities: PASS")
    print("total",total,"modpass",modpass,"two-cell survivors",len(survivors))
    for row in survivors:
        print(*row)
    print("All residual profiles satisfy the two-sided five-node/four-point-fiber tameness exclusion.")
if __name__=="__main__":
    main()
