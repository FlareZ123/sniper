#!/usr/bin/env python3
"""Exact all-order height-cap certificate for four equal rows, overlaps
(m-d,m,m-d), 1<=d<=5, m-d>=4. Standard library only.
No bounded sample is used to extrapolate the infinite tail.
"""
from collections import Counter, defaultdict
from itertools import permutations, combinations_with_replacement
from math import comb, factorial, prod

PERMS = list(permutations(range(4)))

def parity(p):
    return (-1)**sum(p[i] > p[j] for i in range(4) for j in range(i+1,4))

def pmul(p, factor):
    """Integer polynomial in (m,w), factor given by sparse monomials."""
    out = defaultdict(int)
    for (i,j), v in p.items():
        for (k,l), a in factor.items():
            out[i+k,j+l] += v*a
    return {ij:v for ij,v in out.items() if v}

def symbolic(d):
    """Cleared exact determinant divided by the common shift word.
    Coordinates t=m, s=w-1; no floating point or symbolic library.
    """
    q = [2*d,d,d,0]
    low = range(-3,3)
    high = range(-2*d,2*d)
    zrange = range(-2*d-2,2*d+4)
    K = 2*d+3
    terms = []
    for p in PERMS:
        cs = [q[i]-q[j]-i+j for i,j in enumerate(p)]
        lo = Counter(h for i,j in enumerate(p) for h in low if h>=i-j)
        hi = Counter(z for i,j in enumerate(p) for z in high if z<q[i]-q[j])
        fac = Counter(z for c in cs for z in range(c+1,K+1))
        terms.append((parity(p),lo,hi,fac))
    lows = {h:min(a[1][h] for a in terms) for h in low}
    highs = {z:min(a[2][z] for a in terms) for z in high}
    fs = {z:min(a[3][z] for a in terms) for z in zrange}
    assert lows == {h:max(0,h+1) for h in low}
    assert highs == {z:(3 if z < -d else 2) if z<0 else 0 for z in high}
    assert all(fs[z]==0 for z in zrange if z<=0)
    D = 3*d+6
    assert sum(4-fs[z] for z in range(1,K+1))==D
    F = defaultdict(int)
    for sign,lo,hi,fac in terms:
        a = {(0,0):sign}
        for z,n in fac.items():
            for _ in range(n-fs[z]):
                a = pmul(a,{(1,0):1,(0,0):z})
        for h,n in lo.items():
            for _ in range(n-lows[h]):
                a = pmul(a,{(1,0):1,(0,0):-h,(0,1):h})
        for z,n in hi.items():
            for _ in range(n-highs[z]):
                a = pmul(a,{(0,0):-z,(1,1):1,(0,1):z})
        for ij,v in a.items():
            F[ij]+=v
    F={ij:v for ij,v in F.items() if v}
    assert max(j for i,j in F)==D
    # t+m s is m w, and quotient is exact.
    assert all(i>=1 and j>=1 for i,j in F)
    return {(i-1,j-1):v for (i,j),v in F.items()}, D

def selected(d):
    if d<=2:
        return []
    final, count = {3:(9,1),4:(10,1),5:(43,3)}[d]
    return [h for h in range(1,final) for _ in range(2 if h<=d else 3 if h<=2*d else 4)]+[final]*count

def symbolic_certificate(d,base,M):
    P,D=symbolic(d)
    js=selected(d)
    assert base>=2*d+3 and base>=max(js,default=0)+3
    for h in js:
        P=pmul(P,{(0,0):h,(1,1):1,(0,1):-h})
    E=D-1+len(js)
    assert max(j for i,j in P)==E
    # Exact coefficients after replacing m by base+x.
    shifted=defaultdict(int)
    for (i,j),v in P.items():
        for k in range(i+1):
            shifted[k,j]+=v*comb(i,k)*base**(i-k)
    assert all(v>=0 for v in shifted.values())
    assert all(shifted[0,j]>=1 for j in range(E+1))
    # Central multinomial / factorial LCM bound and monotone tail.
    assert M>=base and M>=2
    assert 256**M >= (4*M+1)**3*(2*M)**D*M**E*E*(M-1)
    assert 256*M**(D+E+5) >= (M+1)**(D+E+5)
    print("SYMBOLIC",d,"residual degree",E,"positive shift base",base,
          "tail starts",M,"nonzero shifted coefficients",
          sum(v!=0 for v in shifted.values()),flush=True)
    return E

def linmul(p,a,b):
    q=[0]*(len(p)+1)
    for i,c in enumerate(p):
        q[i]+=a*c; q[i+1]+=b*c
    return q

def finite_data(m,d):
    q=[2*d,d,d,0]
    terms=[]
    for p in PERMS:
        ks=[m+q[i]-q[j]-i+j for i,j in enumerate(p)]
        if min(ks)<0:
            continue
        hs=Counter(h for i,j in enumerate(p)
                   for h in range(i-j,m+q[i]-q[j]))
        assert sum(hs.values())==4*m==sum(ks)
        terms.append((parity(p),ks,hs))
    C=Counter({h:min(a[2][h] for a in terms)
               for h in range(-3,m+2*d)})
    assert all(0<=h<m for h,n in C.items() if n)
    deg=4*m-sum(C.values())
    B=[0]*(deg+1)
    N=factorial(4*m)
    for sign,ks,hs in terms:
        den=prod(factorial(k) for k in ks)
        assert N%den==0
        a=[sign*(N//den)]
        for h,n in (hs-C).items():
            for _ in range(n):
                a=linmul(a,m-h,h)
        assert len(a)==len(B)
        B=[x+y for x,y in zip(B,a)]
    assert B[0]==0 and all(v%m==0 for v in B[1:])
    return [v//m for v in B[1:]],C

def reserve(B,m):
    E=len(B)-1
    return B[-1]>=0 and min(B[:-1],default=0)>=E*(m-1)*m**E

def finite_certificate(m,d):
    B,C=finite_data(m,d)
    # Absorb only already factored nonnegative shifts. Exact reserve is
    # sufficient by the signed-carry lemma, not by a heuristic solver.
    for h in sorted(C,reverse=True):
        while C[h]>0 and not reserve(B,m):
            C[h]-=1
            B=linmul(B,m-h,h)
        if reserve(B,m):
            break
    assert reserve(B,m),(m,d,len(B)-1)
    return len(B)-1

def literal_count(m,d,t):
    # Independent row-transfer enumeration of weak order-preserving maps.
    q=[2*d,d,d,0]
    states=list(combinations_with_replacement(range(t),m))
    dp=[1]*len(states)
    for i in range(3):
        a=q[i]-q[i+1]
        dp=[sum(n for v,n in zip(states,dp)
                if n and all(v[j]<=u[j+a] for j in range(m-a)))
            for u in states]
    return sum(dp)

def determinant_value(m,d,t):
    q=[2*d,d,d,0]
    out=0
    for p in PERMS:
        a=parity(p)
        for i,j in enumerate(p):
            k=m+q[i]-q[j]-i+j
            n=t+m+q[i]-q[j]-1
            if k<0 or n<k or n<0:
                a=0
                break
            a*=comb(n,k)
        out+=a
    return out

def main():
    bases={1:(5,12),2:(7,17),3:(12,42),4:(13,49),5:(46,196)}
    n=0
    literal=0
    for d,(base,M) in bases.items():
        symbolic_certificate(d,base,M)
        largest=0
        for m in range(d+4,M):
            largest=max(largest,finite_certificate(m,d))
            n+=1
        for m in sorted({d+4,2*d+3}):
            for t in (1,2,3):
                assert literal_count(m,d,t)==determinant_value(m,d,t),(m,d,t)
                literal+=1
        print("FINITE",d,"cases",M-d-4,"max residual degree",largest,flush=True)
    assert n==281
    print("PASS",n,"exact finite reserve certificates;",literal,
          "independent weak-map counts; five unbounded symbolic tails.",flush=True)

if __name__=="__main__":
    main()
