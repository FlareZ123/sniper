#!/usr/bin/env python3
"""Floating-point illustration of the unconditional radius correction theorem.
Not a certified interval computation or a proof premise.
"""
import math

def trial(r,b,z):
    p=[1/math.factorial(k) for k in range(r+1)]
    for i in range(b):
        den=1-z*p[r-1]
        if den<=0:
            return False
        if i==b-1:
            break
        y=z*p[r]/den
        for k in range(r,0,-1):
            p[k]+=y*p[k-1]
    return True

def radius(r,b):
    lo=0.0; hi=math.factorial(r-1)
    for _ in range(53):
        m=(lo+hi)/2
        if trial(r,b,m):
            lo=m
        else:
            hi=m
    return 2/(lo+hi)

def main():
    for r in range(2,9):
        beta=math.factorial(r)/(r-1)
        d=r/((r-1)*(r+1))
        a=(r-1+2/(r+1))/(2*(r+1))
        values=[]
        for b in (100,1000,10000):
            c=beta*radius(r,b)-b-d*math.log(b)
            ell=c-d+d*math.log(d)-a
            values.append((b,round(c,10),round(ell,10)))
        print(r,values,flush=True)

if __name__=='__main__':
    main()
