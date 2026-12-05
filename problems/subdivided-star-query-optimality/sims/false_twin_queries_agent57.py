#!/usr/bin/env python3
"""Exact decoder and diagnostic for S_(1,1,m) sum queries."""
from itertools import product
from random import Random

def omit(m):
    return set(range(3,m//2+1,2))

def mul(A,B):
    C={}
    for i,a in A.items():
        for j,b in B.items(): C[i+j]=C.get(i+j,0)+a*b
    return {i:v for i,v in C.items() if v}

def add(*As):
    C={}
    for A in As:
        for i,v in A.items():C[i]=C.get(i,0)+v
    return {i:v for i,v in C.items() if v}

def scale(A,a):return {i:a*v for i,v in A.items() if a*v}
def refl(A,k):return {k-i:v for i,v in A.items()}
def shift(A,k):return {k+i:v for i,v in A.items()}
def geom(n):return dict.fromkeys(range(n),1)

def div_1minusx2(A):
    # exact division by (1-x)^2, including Laurent exponents
    if not A:return {}
    q={};lo=min(A);hi=max(A)
    for j in range(lo,hi+1):
        v=A.get(j,0)+2*q.get(j-1,0)-q.get(j-2,0)
        if v:q[j]=v
    assert mul(q,{0:1,1:-2,2:1})==A
    return q

def spectra(c,a,b):
    """Direct subtree-incidence enumeration, independent of inverse formulas.
    a is number of ones on the two short leaves; b long-arm indicator."""
    m=len(b);F=[0]*(m+4);F[1]+=a
    # every interval on the long arm
    for i in range(m):
        t=0
        for j in range(i,m):t+=b[j];F[j-i+1]+=t
    # center with all prefix lengths, 4 twin-subsets
    t=c
    twins=(min(1,a),max(0,a-1))
    for i in range(m+1):
        if i:t+=b[i-1]
        for mask in range(4):
            F[i+1+mask.bit_count()]+=t+sum(twins[k] for k in range(2) if mask>>k&1)
    return F

def decode(m,answers):
    """answers maps the prescribed sizes to the sum count for one letter."""
    M=m+1;n=m+3
    assert set(answers)==set(range(1,n))-omit(m)
    F=dict(answers);F[n]=F[1]
    T=F[1];L=3*T-F[n-1];c=F[2]-2*T+L
    G=lambda j:F[j+1]-2*F[j]+F[j-1]
    D=-G(M+1)-T
    E=G(M)+c+D
    bm=int(E>=1);bm2=2*bm-E;bm1=D-bm
    assert c in (0,1) and bm2 in (0,1) and bm1 in (0,1)
    a=L-bm;total=T-c-a
    assert 0<=a<=2
    H={1:1,2:-1,3:-1};J={0:1,M:-1}
    D0=add(scale(mul(add({0:1},H),J),c),scale(add({0:1,1:-2,2:1},mul({1:1,3:-1},J)),a),scale(add({0:1},scale(shift(H,M),-1)),total))
    E0=div_1minusx2(shift(add(mul(refl(H,0),D0),refl(D0,M)),2))
    U={-2:1,-1:1,0:-1}
    R=add(mul(U,F),scale(refl(F,M+1),-1),E0)
    high={M+1-s:s for s in omit(m)}
    b={M+1:0,M:0}
    j=M+1
    while j>=2:
        if j in high:
            s=high[j]
            # b_(j-2) = rho-f_s ; b_(j-3)=sigma+2*f_s
            rho=R.get(j,0)-b[j]-2*b[j-1]
            sigma=R.get(j-1,0)-b[j-1]-2*rho
            f=[rho-v for v in (0,1) if sigma+2*(rho-v) in (0,1)]
            assert len(f)==1,(m,s,rho,sigma)
            F[s]=f[0]
            R=add(R,scale(mul(U,{s:1}),f[0]),{j:-f[0]})
        b[j-2]=R.get(j,0)-b[j]-2*b[j-1]
        assert b[j-2] in (0,1),(m,j,b[j-2])
        j-=1
    assert b[0]==0
    return c,a,tuple(b[i] for i in range(1,m+1))

def main():
    count=0
    for m in range(3,13):
        for c,a in product(range(2),range(3)):
            for b in product(range(2),repeat=m):
                F=spectra(c,a,b)
                answers={i:F[i] for i in range(1,m+3) if i not in omit(m)}
                assert decode(m,answers)==(c,a,b)
                count+=1
    print('exhaustive decoder PASS',count)
    rng=Random(57);count=0
    for m in (13,14,17,20,31,32,63,64,127,128,255,256,500,1000):
        for _ in range(8):
            c=rng.randrange(2);a=rng.randrange(3);b=tuple(rng.randrange(2) for _ in range(m))
            F=spectra(c,a,b);answers={i:F[i] for i in range(1,m+3) if i not in omit(m)}
            assert decode(m,answers)==(c,a,b);count+=1
    print('seeded decoder PASS',count,'max m=1000')
    seen={}
    for c,a in product(range(2),range(3)):
        for b in product(range(2),repeat=3):
            F=spectra(c,a,b);key=(F[2],F[3],F[5]);assert key not in seen;seen[key]=(c,a,b)
    print('m=3 three-query PASS',len(seen))
if __name__=='__main__':main()
