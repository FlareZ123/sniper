#!/usr/bin/env python3
"""Exact 7-adic and order-4 certificates for three r27--40 residuals."""
from itertools import product
from fractions import Fraction
from math import comb,isqrt
from prime_quotient_digit_lift_agent52 import poly,central
from exact_r27_40_agent70 import mixed_witness,parity_roots,vpbin

def residue_orbits(q,m):
    seen=set()
    for prefix in product(range(q),repeat=q-1):
        a=prefix+((m-sum(prefix))%q,)
        if a in seen:continue
        orb={tuple(a[(s*i+t)%q] for i in range(q)) for s in range(1,q) for t in range(q)}
        seen.update(orb)
        yield min(orb)
    assert len(seen)==q**(q-1)

def val(n,q):
    assert n
    v=0
    while n%q==0:n//=q;v+=1
    return v

def q7(m,r):
    q=7;N=comb(m,r);assert vpbin(m,r,q)==2
    T=N//q;count=0;good=[]
    for a in residue_orbits(q,m):
        count+=1
        assert sum(a)<=m and (m-sum(a))%q==0
        B=(m-sum(a))//q
        assert B>=1
        D=poly(a,q,r,q*q)
        C=central(D,q,r,B,q*q)[r]
        Q=central(D,q,r,B-1,q)
        for y in range(q):
            for x in range(q):
                coeff=sum((comb(q,j)//q)*Q[r-j][(y-x*j)%q] for j in range(1,q))%q
                assert coeff==0
        if all((T-v)%(q*q)==0 for v in C):good.append(a)
    assert count==2878 and good==[((m//q)%q,)*q]
    c=m//q
    Z=sum((Fraction((-1)**l*comb(c,l),r-q*l) for l in range(r//q+1)),Fraction(0))
    assert val(Z.numerator,q)-val(Z.denominator,q)==1
    assert Z=={(616,32):Fraction(1375693627,2400),(1701,36):Fraction(-35270362481543,5220)}[m,r]
    w=mixed_witness(m,r,extra=(q,))
    assert w=={(616,32):(67,7,'weighted',66,67),(1701,36):(53,7,'weighted',52,53)}[m,r]
    print('q7',m,r,count,good,Z,w)

def c4(m,r):
    P=65537;I=256
    assert all(P%d for d in range(2,isqrt(P)+1)) and I*I%P==P-1
    assert P>r and vpbin(m,r,2)==8 and parity_roots(m,r)==[m//2]
    M=m//2;F=[]
    for a in range(M+1):
        f=[1,(2*a-M)%P]
        for k in range(2,r+1):
            f.append(((2*a-M)*f[-1]-(M-k+2)*f[-2])*pow(k,-1,P)%P)
        F.append(f)
    G=[[x*pow(I,k,P)%P for k,x in enumerate(f)][::-1] for f in F]
    good=[(a,b) for a,f in enumerate(F) for b,g in enumerate(G) if sum(x*y for x,y in zip(f,g))%P==0]
    assert good==[(259,259)]
    w=mixed_witness(m,r,True,extra=(4,))
    assert w==(1031,4,'sparse',549,353)
    print('C4',m,r,(M+1)**2,good,w)

if __name__=='__main__':
    q7(616,32);q7(1701,36);c4(1036,37)
    print('PASS: 4 -> 1; sole noncentral survivor (r,m)=(33,1331)')
