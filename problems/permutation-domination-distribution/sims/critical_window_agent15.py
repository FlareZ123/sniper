#!/usr/bin/env python3
"""Diagnostics for the analytic critical-window proof, not permutation enumeration.
The synthetic catalogue C_e=C*e^(3-alpha)*e! isolates the saddle algebra.
The exact log-ratio recurrence is used rather than the Stirling approximation.
"""
import math
from itertools import product

ALPHA = (3-math.sqrt(5))/2
C = (3+math.sqrt(5))/(2*math.sqrt(5)*math.gamma(1-ALPHA))

def a_of(c):
    return (1+math.sqrt(1-4/c**2))/2

def k_of(c):
    a=a_of(c)
    return 2*math.pi*C/c**2*a**(4-ALPHA)/math.sqrt(2*a-1)*math.exp(c**2*(2*a-a*a/2+6*(1-a)**2))

def rate(c, x):
    return x*math.log(c*c)+x*math.log(x)-(1-x)*math.log1p(-x)-2*x

def constants():
    lo,hi=.51,.99
    for _ in range(80):
        a=(lo+hi)/2
        if math.log1p(-a)+2*a>0: lo=a
        else: hi=a
    a=(lo+hi)/2
    c=math.exp(a)/math.sqrt(a)
    u=math.log(k_of(c))-6*c*c
    return a,c,u

def saddle(r,n):
    # log of E!*(r)_E/(n-2r+1)^(rising E)
    c=r/math.sqrt(n); a=a_of(c); logq=0.; terms=[]
    for e in range(1,r+1):
        logq += math.log(e)+math.log(r-e+1)-math.log(n-2*r+e)
        if e>r/2:
            logt=(math.log(n*C)+(3-ALPHA)*math.log(e)+logq+6*(r-e)**2/n)
            terms.append((e,logt))
    mx=max(t for _,t in terms); weights=[(e,math.exp(t-mx)) for e,t in terms]
    sm=math.fsum(w for _,w in weights); logsum=mx+math.log(sm)
    mean=math.fsum((e-r*a)/math.sqrt(r)*w for e,w in weights)/sm
    var=math.fsum(((e-r*a)/math.sqrt(r)-mean)**2*w for e,w in weights)/sm
    pred=math.log(k_of(c))+(6-ALPHA)*math.log(r)+r*rate(c,a)
    return logsum-pred,mean,var

def main():
    a,c,u=constants()
    v=a*(1-a)/(2*a-1)
    print(f'a*={a:.15f} c*={c:.15f} u*={u:.12f} V*={v:.12f}')
    print('center coefficients',1/c**2,(6-ALPHA)/(a*c*c),u/(a*c*c))
    for r in [100,1000,10000,100000]:
        for theta in [-2,0,2]:
            n=round(r*r/c**2*math.exp(((6-ALPHA)*math.log(r)+u+theta)/(a*r)))
            d,m,var=saddle(r,n)
            print(f'r={r:6d} theta={theta:+d} log(synthetic G / saddle)={d:+.6g} mean={m:+.6g} variance={var:.8g}')
            if r==100000:
                assert abs(d)<.003 and abs(m)<.03 and abs(var-v)<.003
    print('PASS synthetic saddle convergence; this is not literal permutation enumeration')
if __name__=='__main__': main()
