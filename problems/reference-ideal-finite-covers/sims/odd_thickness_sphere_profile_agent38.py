#!/usr/bin/env python3
"""Exact signed step-profile diagnostic (not a premise of the proof)."""
from fractions import Fraction as F
from math import isqrt
import argparse

def profile(h, threshold):
    """G_h(s) for threshold=floor(s), at noninteger s."""
    beta = [F(0)] + [F(2, 4*j*j-1) for j in range(1,h+1)]
    rows = []
    for j in range(1,h+1):
        a = threshold-j*j
        if a < 0:
            rows.append(F(0))
            continue
        L = min(h,isqrt(a))
        row = F(j**4,2*L+1)
        for i in range(1,min(j-1,L)+1):
            Lij=min(h,isqrt(a-i*i))
            row -= beta[i]*(j*j-i*i)**2/(2*Lij+1)
        rows.append(beta[j]*row)
    return sum(rows),rows

def direct(h,threshold):
    w=[F(1)]+[-F(2,4*j*j-1) for j in range(1,h+1)]
    return sum(-w[i]*w[j]*w[l]*(j*j-i*i)**2
               for j in range(1,h+1) for i in range(j)
               for l in range(h+1) if i*i+j*j+l*l<=threshold)

def main(max_h):
    assert profile(2,5)[0]==F(2,45)
    assert profile(3,10)[0]==F(-8,15)
    for h in range(3,max_h+1):
        g,rows=profile(h,h*h+1)
        if h<=20:
            assert g==direct(h,h*h+1)
        assert rows[-1]==F(2*(-h**4+4*h*h-2),3*(4*h*h-1))
        assert all(rows[j-1]<=F(h*h,3*(h*h-j*j)) for j in range(1,h))
        H=sum(F(1,j) for j in range(1,2*h))
        assert 6*g<=F(4*(-h**4+4*h*h-2),4*h*h-1)+h*H-1
        assert g<0
    print(f"PASS: h=3..{max_h}; exact row and harmonic bounds; direct sums through h=20")

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--max-h",type=int,default=80)
    main(p.parse_args().max_h)
