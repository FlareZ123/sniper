"""Exact uniform variance expansion for a submacroscopic dominant class."""
from fractions import Fraction as F
from itertools import product
from math import comb


def main():
    n=0
    for a in [F(1),F(1,2),F(1,10),F(1,100),F(1,10000),F(1,1000000)]:
        for q in [F(0),a*a,a/10,a,min(F(1),10*a),F(1,2),F(1)]:
            for T in [F(0),a/10000,a/100,a/10,a,F(1,2)]:
                S=a+q+T; S0=a+q
                p=(q/S,a/S,T/S)
                A0=[-a,F(1),F(0)]; B0=[F(0),F(0),F(1)]
                ma=sum(p[i]*A0[i] for i in range(3)); mb=p[2]
                A=[x-ma for x in A0]; B=[x-mb for x in B0]
                va=sum(p[i]*A[i]**2 for i in range(3)); vb=sum(p[i]*B[i]**2 for i in range(3))
                cab=sum(p[i]*A[i]*B[i] for i in range(3))
                leading=a*q*T/S0
                D=S*S/(1+a)**2*(va*vb+cab*cab)
                correction=T*T/(1+a)**2*(-(a+a*a*q)/S+a*a*(1-q)**2/(S*S0)+2*a*a*(1-q)**2/S**2)
                assert D==leading+correction
                assert abs(correction)<=5*T*T
                n+=2
                # The exact finite-s covariance includes only the 1/s single-color term.
                vab=sum(p[i]*A[i]**2*B[i]**2 for i in range(3))-cab*cab
                for s in [1,2,4,9]:
                    var=F(0); mass=F(0); mean=F(0)
                    for j in range(s+1):
                        for x in range(s-j+1):
                            y=s-j-x
                            prob=comb(s,j)*comb(s-j,x)*p[0]**j*p[1]**x*p[2]**y
                            score=-S/(1+a)*((x-a*j-s*ma)*(y-s*mb)/s-cab)
                            mass+=prob; mean+=prob*score; var+=prob*score*score
                    assert mass==1 and mean==0
                    assert var==(1-F(1,s))*D+S*S/(1+a)**2*vab/s
                    assert abs(var-leading)<=5*T*T+F(16,s)
                    n+=4
    # Stable Gamma-KL bound, including nearly vanishing selected rate S.
    for A,L in product([F(2),F(100),F(10000),F(1000001,10)],[F(1,7),F(3),F(100),F(99999)]):
        assert A/L-2+L/(A-1)==(A-L)**2/(A*L)+L/(A*(A-1))
        n+=1
    print('PASS',n,'exact uniform variance and gamma-bridge identities')

if __name__=='__main__':
    main()
