#!/usr/bin/env python3
"""Exact diagnostics for the first two uniform residue gates (standard library)."""
from fast_residue import *
import random

def k1(d,C,c):return F(-C*d+2*C+2*c*d+2*c+6,d*(d+1))
def k2(d,C,c,u,B):
    return -F(2*C*c*d+4*C*c+C*d*d-C*d+6*C+B*(d**3-d)+10*c*d+14*c-3*u*d*d-9*u*d-6*u+2*d*d+4*d+18,d*(d+1)*(d+2))

def coeff(counts,j,common):
    return sum(x*F(sum(y*weight(h+s,j+v-h-s) for s,y in enumerate(common) if y),sig(j)*factorial(j)) for h,v,x in terms(counts,j))

def main():
    rng=random.Random(26061206)
    tests=0;cong=0
    for _ in range(2500):
        d=rng.randrange(5,101);L=d-1
        rho=tuple(rng.randrange(2,8) for _ in range(rng.randrange(0,(d-2)//3+1)))
        C=sum(rho);c=rho.count(2);u=rho.count(3);common=poly(rho);q=d*(d+1);Q=q*(d+2)
        a=F(C+2,q);A=((L,F(0),F(1)),(d,F(1,d),F(-C-L,d)))
        K=k1(d,C,c)
        assert coeff(A,d+1,common)-coeff(((d+1,a,F(0)),),d+1,common)==K
        B=K+F(rng.randrange(-2*q,2*q+1),q);a2=(B-K)/(d+2)
        assert coeff(A,d+2,common)-coeff(((d+1,a,B),(d+2,a2,F(0))),d+2,common)==k2(d,C,c,u,B)
        tests+=2
        if C>d-3:continue
        h=d-C-2;s=C-2*c;M=C+L+d*rng.randrange(100,10000)
        b=rng.randrange(0,M//(d+1)+1);B=b-a*M;r=q*(B-K)
        assert r.denominator==1;r=int(r)
        assert (r-(s-h*h))%d==0
        assert ((h+1)*(M+3)-r)%(d+1)==0
        b2=rng.randrange(0,M//(d+2)+1);B2=b2-F(r,Q)*M;r2=Q*(B2-k2(d,C,c,u,B))
        assert r2.denominator==1;r2=int(r2)
        assert (r2-((h+2)*r+4*c*(1-h)-4*h-6*u+4))%d==0
        assert ((h+1)*r2-(-2*(c+1)*(h+1)**2+(h+1)*r-r*r))%(d+1)==0
        cong+=4
    for d in range(11,10001,2):
        r=d-1
        assert all((2*x)%(d+1)!=0 for x in range(d-3,2*d+5,d))
    # Check scalar majorants (proof for all R given in manuscript).
    assert 4*9*54+5<1950
    assert 8*9*516+5<37200
    assert 360+2520+360+1950<6000
    assert 2520+20160+2520+37200<70000
    assert 131**4<=2**30 and 135**4<2*131**4
    assert 68*3200**3<=3*10**12 and 76*3200**4<=8*10**15
    print('PASS',tests,'coefficient identities,',cong,'congruences, 4995 second-gate scalar cases')
if __name__=='__main__':main()
