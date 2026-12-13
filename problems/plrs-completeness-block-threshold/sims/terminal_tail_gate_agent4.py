#!/usr/bin/env python3
"""Exact scalar bounds from A13 and the A4 mandatory-tail charge.
Not an exhaustive PLRS profile enumeration.
"""
def a13(e):
    assert e>=2
    return min(1+2*((e+4)//2),max((3*e-8)//2,1+2*((e+3)//2)))

def gate(e,t,k):
    if t==0 or 2*t-e+4<=0:return True
    d=t.bit_length()-1
    M=t-t.bit_count()
    Mk=M if k is None else sum(t>>j for j in range(1,min(k-1,d)+1))
    return (2*t-e+4)*(Mk+M-e-d)<=2*(e+2*t)

def cap(e,k):
    return next(t for t in range(a13(e),-1,-1) if gate(e,t,k))

if __name__=="__main__":
    for e in (2,3,4,5,8,9,10,11,12,16,20,25,32,40,50,64,100,128,256,512,1000,10000,100000):
        print(e,a13(e),*(cap(e,k) for k in (2,3,4,None)))
