#!/usr/bin/env python3
"""Exact sparse counterexample and infinite-family replay."""
from fractions import Fraction as F
from math import factorial, prod

def rise(x,n):
    return prod(x+j for j in range(n))

def cut_eval(a,x,y):
    dp=[F(1)]
    for i in range(1,len(a)+1):
        dp.append(sum(dp[j]*y**(j>0)*F(rise(x+1,sum(a[j:i]))*rise(1-y,i-j-1),
                                         factorial(sum(a[j:i])+i-j)) for j in range(i)))
    return dp[-1]*factorial(sum(a)+len(a))

def top(a,x,B):
    return F((-1)**(len(a)-1),B**(len(a)-1))*cut_eval(a,x,-B)

def D(q,y):
    return (q*q+3*q+1)*y*y+(2*q+3)*y+2

def closed(q,x,y):
    return F(x+1,y+1)*((x+1)*rise(y+2,q-1)*D(q,y)+(y-x)*rise(1-y,q))

def ratio(q,B):
    return F(D(q,-B), B*B)*F(B,B+1)*prod(F(B-i,B+i) for i in range(2,q+1))

def main():
    a=(1,0,0,1)
    assert top(a,0,3)/factorial(6)==F(-1,108)
    assert top(a,0,4)/factorial(6)==F(-5,2304)
    v=[top(a,x,3)/factorial(6) for x in range(3)]
    c=(v[2]-2*v[1]+v[0])/2
    assert (v[0],v[1]-v[0]-c,c)==(F(-1,108),F(-1,81),F(-1,324))
    count=0
    for q in range(1,21):
        a=(1,)+(0,)*(q-1)+(1,)
        for x in (0,1,3):
            for y in range(-q-3,q+3):
                if y==-1:continue
                assert cut_eval(a,x,y)==closed(q,x,y),(q,x,y)
                count+=1
            if q>=3 and q%2:
                assert cut_eval(a,x,-q)==F((x+1)*(x+q),q-1)*rise(q+1,q)
                assert top(a,x,q)<0
        if q>=3 and q%2:
            assert ratio(q,q)==0
            for B in (q+1,2*q,q*q,10*q*q):
                assert (top(a,0,B)>=0)==(ratio(q,B)>=1)
    print(f'PASS: exact four-row counterexample; {count} closed-form/interval-DP evaluations; odd q<=19 top-coordinate threshold checks.')
if __name__=='__main__':main()
