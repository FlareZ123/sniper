#!/usr/bin/env python3
"""Exact ancillary tests of the finite-base residue and least-period classification."""
from verify_odd_ray62 import sieve,square,C,S,R,H,sig,A,delta,m_coeff
from math import isqrt
from collections import Counter
import argparse

def ell(M,r):
    # Number of positive k such that 2**k * r**2 < M.
    return max(0, ((M-1)//(r*r)).bit_length()-1)

def base(M,d):
    D=d[M]; rs=R(M); h=H(M); sigma=sig(M)
    ls=[ell(M,r) for r in range(1,M+1) if M%r==0]
    J=(sum(a//2 for a in ls),sum((a+1)//2 for a in ls))
    cs=(C(M,d),C(2*M,d)); ss=(S(M,d),S(2*M,d))
    return D,rs,h,sigma,J,cs,ss

def c_predict(n,b):
    D,r,h,sigma,J,cs,ss=b
    p=n%2;j=n//2
    return (cs[p]+2*ss[p]+2*j*(r+(p-1)*D)-2*J[p])%4

def m_predict(n,b):
    D,r,h,sigma,J,cs,ss=b
    return (2*int(n%2==0 and D%2==1)+4*(n+1)*D+8*c_predict(n,b)+16*((n*n*D*D+(n+1)*D+sigma)//2+h))%32

def least_predict(b):
    D,r,h,sigma,J,cs,ss=b
    if D%2:return 8
    if (D//2+r)%2:return 4
    if D%4:return 2
    chi=(D//4+(cs[1]-cs[0])//2+h+J[1]-J[0])%2
    return 1+chi

def main():
    p=argparse.ArgumentParser();p.add_argument('--limit',type=int,default=1<<18);p.add_argument('--odd-max',type=int,default=255);args=p.parse_args()
    d=sieve(args.limit);s4=0;c=0;m=0;counts=Counter();examples={};h2=0;direct=0
    for M in range(1,args.limit//4+1,2):
        assert S(4*M,d)%4==2*(d[M]%2),(M,'S4');s4+=1
    for M in range(1,args.odd_max+1,2):
        b=base(M,d); n0=max(2,(M-1).bit_length());p=least_predict(b)
        cyc=[m_predict(n0+i,b) for i in range(8)]
        exact=min(q for q in (1,2,4,8) if all(cyc[i]==cyc[(i+q)%8] for i in range(8)))
        assert p==exact,(M,b,p,cyc)
        counts[p]+=1;examples.setdefault(p,(M,b,cyc))
        for n in range(n0,args.limit.bit_length()):
            N=M<<n
            if N>args.limit:break
            assert C(N,d)%4==c_predict(n,b),(M,n,'C');c+=1
            assert H(N)==b[2],(M,n,'H');h2+=1
            assert m_coeff(N,d)==m_predict(n,b),(M,n,'M');m+=1
        if b[0]%4==0:
            chi=(b[0]//4+(b[5][1]-b[5][0])//2+b[2]+b[4][1]-b[4][0])%2
            even_n=n0+(n0%2)
            assert (m_predict(even_n+1,b)-m_predict(even_n,b))%32==16*chi,(M,'chi');direct+=1
    print('PASS S4',s4,'C',c,'H',h2,'M',m,'chi',direct,'periods',dict(counts),'examples',examples)
if __name__=='__main__':main()
