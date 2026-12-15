#!/usr/bin/env python3
"""Independent finite checks of exact corrected-cofactor identities.
Not a prime census, not a proof of the analytic estimate or Ridout."""
from fractions import Fraction
from itertools import product


def main():
    checks = 0
    for e,k,r,sigma in product(range(3,28),range(1,8),range(1,24,2),(-1,0,1)):
        p=1+2*e*k
        q=p+2*e
        t=sigma if sigma else 1
        n=r*p+2*sigma*k
        x=n*q+t
        R=Fraction(r)+Fraction(sigma,e)
        assert R==Fraction(x,p*q)+Fraction(sigma,e*p)-Fraction(t,p*q)
        checks+=1
    for e1,e2 in product(range(3,28),repeat=2):
        if e1>e2: continue
        D=e2-e1
        T=1<<D
        for r1,r2,s1,s2 in product(range(1,8,2),range(1,8,2),(-1,0,1),(-1,0,1)):
            if (s1 and not e1%2) or (s2 and not e2%2): continue
            R1=Fraction(r1)+Fraction(s1,e1)
            R2=Fraction(r2)+Fraction(s2,e2)
            N=e1*e2*(R2-T*R1)
            assert N.denominator==1
            assert (N+s2*D)%e2==0
            if D and e2>=2*D:
                assert abs(N)>=D or (s2==0 and N==0)
            if N==0:
                assert e1==e2 and r1==r2 and s1==s2
            checks+=1
    for u,j in product(range(1,80,2),range(1,24)):
        if (1+2*u*j)%8==1: assert j%4==0
        if (1+4*u*j)%8==1: assert j%2==0
        checks+=1
    print("corrected cofactor, modular lower bound, primitive order steps:",checks,"PASS")

if __name__=="__main__":
    main()
