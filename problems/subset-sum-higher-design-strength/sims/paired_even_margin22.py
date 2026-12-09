#!/usr/bin/env python3
"""Exact polynomial margins for the paired-primary even singleton theorem.
Each margin on n=n0+12m is a polynomial of degree at most j.
Newton's forward-difference coefficients certify all m>=0, not sampling.
"""
from math import comb, factorial

def p(n,k,e):
    return sum(comb(n//e,l)*comb(k+2-e*l,3) for l in range((k-1)//e+1))
def main(n,k):
    N=n//2;j=(k-1)//2
    z=comb(N-3,j)
    return z-comb(N-3,j-1) if k%2 else z

def margins(n,k):
    m=main(n,k);p4=p(n,k,4);p6=p(n,k,6)
    return [q*m-2*(q*q-q)*p4-2*(n-q*q)*p6 for q in (2,4,8,16)]+[16*m-n*p4]

def check():
    coeffs=cells=0;least=None
    for n0 in range(512,524,2):
        for k in range(6,39):
            j=(k-1)//2
            seq=[margins(n0+12*i,k) for i in range(j+1)]
            for z in range(5):
                vals=[r[z] for r in seq]
                dif=[]
                while vals:
                    dif.append(vals[0]);vals=[b-a for a,b in zip(vals,vals[1:])]
                cells+=1;coeffs+=len(dif)
                assert dif[0]>0 and min(dif)>=0,(n0,k,z,dif)
                if least is None or dif[0]<least[0]:least=(dif[0],n0,k,z)
    # Large-size binomial inequality at n=512, after clearing denominators.
    # Its ratio increases as n^4, so it holds for every n>=512.
    assert 48*7**10*512**4*64**4 > factorial(10)*33**4*32**10
    print('PASS margins',cells,'Newton coefficients',coeffs,'least constant',least,'large-size constant PASS')
if __name__=='__main__':check()
