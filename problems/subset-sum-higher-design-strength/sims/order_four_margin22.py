#!/usr/bin/env python3
"""Exact polynomial margins for the order-four paired-primary exclusion.
All n>=512 divisible by four; even 10<=k<=84. No sampling inference:
nonnegative Newton coefficients certify the polynomial on each n mod 24.
"""
from math import comb, factorial

def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

def Pplus(n,k,e):
    return sum(C(n//e,l)*C(k+2-e*l,3) for l in range(1,(k-1)//e+1))

def cap(k):
    return sum((j+3)//4 for j in range(1,k+1))

def margin(n,k):
    j=(k-2)//4
    return 4*C(n//4-2,j)-n*cap(k)-4*C(k+2,3)-8*Pplus(n,k,8)-2*n*Pplus(n,k,12)

def newton(values):
    out=[]
    while values:
        out.append(values[0]); values=[b-a for a,b in zip(values,values[1:])]
    return out

def E4(k,x,p):
    return sum((m*p-x+i)%4==0 for m in range(1,k-3) for i in range(k-3-m))

def main():
    cases=coeffs=0; least=None
    for n0 in range(512,536,4):
        for k in range(10,86,2):
            j=(k-2)//4
            values=[margin(n0+24*t,k) for t in range(j+1)]
            diffs=newton(values)
            assert diffs[0]>0 and min(diffs)>=0,(n0,k,diffs)
            cases+=1; coeffs+=len(diffs)
            if least is None or diffs[0]<least[0]: least=(diffs[0],n0,k)
    assert 24*13**11*512**6*64**4 > factorial(11)*33**4*128**11
    for k in (6,8):
        for x in range(4):
            es=[E4(k,x,p) for p in range(4)]
            assert abs(es[0]-es[2])==abs(es[1]-es[3])==1
    assert cap(6)==8 and cap(8)==12
    assert 6+10+36+12+50+18==132
    assert 8+14+18+20+100+18+98+8==284
    assert 4*49*5>572 and 2*(284-96+2)<512 and 2*(284-84+2)<512
    print('PASS:',cases,'Newton margins,',coeffs,'coefficients, minimum constant',least)
    print('PASS: large-size constant, eight order-four vectors, low-size caps and mass cutoffs')
if __name__=='__main__':main()
