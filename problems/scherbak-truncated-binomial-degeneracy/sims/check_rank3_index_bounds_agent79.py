"""Exact arithmetic regressions for the quadratic-index separation proof.

The universal inequalities and analytic arguments are in the manuscript.
This script checks the coefficient identities and exact scalar certificates;
it is not a bounded-degree search used to infer the theorem.
"""
from fractions import Fraction as F
from math import comb, isqrt

def eps(a,b,n,j):
    if j >= a:
        return F(0)
    z = F(1)
    for i in range(j+1):
        z *= F((a-i)*(n-b+i+1),(b-i)*(n-a+i+1))
    return z

# Independent coefficient reconstruction at small integer ambient degrees.
rows = 0
for n in range(4,26):
    for b in range(2,n):
        for a in range(1,b):
            p = [F(comb(n,b-1-j)) -
                 (F(comb(n,b),comb(n,a))*comb(n,a-1-j) if j<a else 0)
                 for j in range(b)]
            for j in range(b):
                e = eps(a,b,n,j)
                assert p[j] == comb(n,b-1-j)*(1-e)
                assert 0 <= e <= F(a,b)**(j+1)
                assert p[j] > 0
                if j:
                    assert e <= eps(a,b,n,j-1)
                    assert p[j]/p[j-1] == F(b-j,n-b+j+1)*(1-e)/(1-eps(a,b,n,j-1))
                    if n>=2*b:
                        assert p[j-1]/p[j] >= F(n,2*b*b)
                    rows += 1

# Scalar inequalities used in the proof, exactly.
assert F(1,4096)+F(9,64) < F(1,4)
assert F(73,4096) < F(1,4)
assert 6*6*2 < 9*9
assert F(3,16)<F(1,4)
assert F(5,6)*F(1,2)>F(1,3)
for a in range(1,10001):
    m=isqrt(4*a+1)
    if m*m<4*a+1:
        m+=1
    K=2*m+1
    H=4*K*K
    b=4096*a*a
    assert m*m>4*a and K*K<=81*a and H<=324*a
    assert b>H and b>K+1 and b>a*(H+2)
    assert b>=a*a and b>=128*a
    assert F(m*m,4)>a
    assert F(1,b)+F(9,64*a)<F(1,4*a)
    assert F(73,b+1)<F(1,4*a)

# Final-block quotient identities, with exact positive rational t as
# an algebraic identity check only, not a root-search test.
tail_rows=0
for b in range(2,12):
    for h in range(1,13):
        n=b+h
        r0=F(h,b+1)
        lam=F(1,h)+F(1,b+1)
        s=F(b*h,(b+1)*(h+1))
        delta=1-s
        assert delta==lam*h/(h+1) and lam/2<=delta<=lam
        J2=2/lam
        for M in range(1,h+1):
            R=[F(comb(n,b+j),comb(n,b)) for j in range(M+1)]
            A=[R[j]/r0**j for j in range(M+1)]
            assert A[0]==A[1]==1
            for j in range(M):
                assert A[j+1]/A[j]==F(h-j,h)/F(b+1+j,b+1)
                assert 0<A[j+1]<=A[j]
                assert 1-A[j+1]<=F(j*(j+1))/J2
            t=2*r0
            z=r0/t
            P=sum(A[j]*z**j for j in range(M))
            Q=sum(A[j+1]*z**j for j in range(M))
            L0=sum(R[j]*t**(M-1-j) for j in range(M))
            U0=sum(R[j+1]*t**(M-1-j) for j in range(M))
            assert L0==t**(M-1)*P and U0==r0*t**(M-1)*Q
            assert t*L0-U0==t**M-R[M]
            tail_rows+=1
print(f"PASS: {rows} exact coefficient-ratio identities, 10000 scalar index certificates, {tail_rows} exact final-block identities")
