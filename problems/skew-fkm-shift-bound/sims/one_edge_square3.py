#!/usr/bin/env python3
"""Exact endpoint and integral carry certificate for one edge between pure square blocks."""
from pure_square_eventual3 import square_Q_numerators,endpoint,mul
from math import factorial,comb
from fractions import Fraction

def carry(c,d):
    n=3*d+2; e=n-2
    scale=Fraction(factorial(n),2*factorial(2*d+2)*4**d*3**n)
    G=[Fraction(0)]*(e+1)
    for i,v in enumerate(c[1:-1]):
        for k in range(e-i+1):
            G[i+k]+=scale*v*comb(e-i,k)*3**(e-i-k)
    assert all(v.denominator==1 for v in G)
    G=list(map(int,G))
    start=[sum(G[k]*comb(e-k,i-k)*(-1)**(i-k) for k in range(i+1)) for i in range(e+1)]
    coeff={(i,e-i,0):v for i,v in enumerate(start)}
    for b in range(e,0,-1):
        for a in range(e-b+1):
            c=e-b-a
            q,r=divmod(coeff.get((a,b,c),0),3)
            coeff[a,b,c]=r
            coeff[a+1,b-1,c]=coeff.get((a+1,b-1,c),0)+2*q
            coeff[a,b-1,c+1]=coeff.get((a,b-1,c+1),0)+q
    assert min(coeff.values())>=0,(d,min(coeff.values()))
    for t in range(e+1):
        assert sum(v*t**a*(t+1)**b*(t+3)**c for (a,b,c),v in coeff.items() if v)==sum(v*t**j for j,v in enumerate(G))

def main(D):
    H={d:endpoint(d,C) for d,C in square_Q_numerators(D)}
    count=0;splits=0;carries=0
    for d in range(2,D+1):
        YH=mul(H[d],[1,-1]);scale2=2*d+2
        for a in range(1,d//2+1):
            b=d-a
            scale1=factorial(2*d+2)//(factorial(2*a+1)*factorial(2*b+1))
            prod=mul(H[a],H[b])
            assert len(prod)==len(YH)==3*d+3
            c=[scale1*v+scale2*w for v,w in zip(prod,YH)]
            assert c[0]==c[-1]==0,(d,a,c[0],c[-1])
            assert min(c[1:-1])>0,(d,a)
            if d<20:
                carry(c,d);carries+=1
            else:
                M=Fraction(factorial(3*d+2),factorial(2*d+2)*2**((d+1)//2+2))
                assert M.denominator==1 and M>6*d*3**(3*d)
            count+=len(c)-2;splits+=1
    print('splits',splits,'endpoint signs',count,'explicit small integral carries',carries,'all passed')
if __name__=='__main__':
    import sys;main(int(sys.argv[1]) if len(sys.argv)>1 else 60)
