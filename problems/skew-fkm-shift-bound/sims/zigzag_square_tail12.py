#!/usr/bin/env python3
"""Exact finite diagnostic for the square-tail rational cap and quarter-cap transfer.
The asymptotic gap theorem is proved analytically, not inferred from these checks.
"""
import argparse
from math import comb
from fractions import Fraction
from zigzag_radix12 import secants, mul, endpoint_num, radix_transport


def tails(m,E,f):
    q=[x*y for x,y in zip(mul(f,[-(2*m-1),1]),E)]
    assert sum(q)==0
    C=[0]*m; running=0
    for h in range(m,0,-1):
        running+=q[h]; C[h-1]=running
    assert min(C)>0
    return C


def main():
    p=argparse.ArgumentParser();p.add_argument('--max-m',type=int,default=200)
    p.add_argument('--radix',action='store_true'); a=p.parse_args();M=a.max_m
    E=secants(M);f=[1]; tested=0
    for m in range(1,M+1):
        if m>1: f=mul(f,[(2*m-3)**2,1])
        C=tails(m,E,f); d=m-1
        D=Fraction(0)
        for h in range(1,m):
            v=Fraction((m-h)*C[h-1],C[h]);D=max(D,v)
            delta=m*C[h]-(m-h)*C[h-1]
            assert delta>0 and 10000*delta*delta>=m*C[h]*C[h]
        if m==1: continue
        B=max(1,(D.numerator+D.denominator+2*D.denominator-1)//(2*D.denominator))
        # B=ceil((D+1)/2). Use D'=2B-1 for exact cone in Q.
        D1=2*B-1
        assert D1>=D and min(endpoint_num(C,D1))>=0
        tested+=1
        if m in [2,3,4,8,16,32,64,80,100,128,160,200,256,320,400,512]:
            print('m=%d square-tail D/m=%.9f rational cap=%d quarter=%d' %
                  (m,float(D/m),B,(m+1)//2),flush=True)
        if a.radix and m in [8,16,32,64,80,100]:
            # G=4^(1-m) sum C_j (1+2t)^(2j), independent of the P/R recurrence.
            g=[sum(C[j]*comb(2*j,i) for j in range(m))*2**i for i in range(2*d+1)]
            den=4**d; assert all(x%den==0 for x in g);g=[x//den for x in g]
            A=(m+1)//2; e=endpoint_num(g,A); threshold=(6*m**3+2*m*m)*A**(2*d)
            I=1+max([-1]+[j for j,x in enumerate(e) if x<threshold])
            assert 0<=I<2*d
            nonpure,nwords=radix_transport(g,A,I)
            print('PASS quarter-cap radix m=%d extracted=%d nonpure=%d words=%d' %
                  (m,I,nonpure,nwords),flush=True)
    print('PASS exact square-tail gap and rational cone:',tested,flush=True)

if __name__=='__main__': main()
