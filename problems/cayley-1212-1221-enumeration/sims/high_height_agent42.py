#!/usr/bin/env python3
"""One-height all-total exact certificate, complementing the analytic c>=60 bound.
The earlier all-height certificate establishes no height reversals for c<=80.
Only h=c+1 is checked here, and all s>=2c are covered by positive shifted coefficients.
"""
from math import comb
from ordinary_first_agent42 import H, numerator, shift, mul_linear, add_scaled, common_den, trim

def main():
    pairs=terms=0
    for c in range(2,34):
        h=c+1; S=2*c
        Nc=shift(numerator(c,h),S)
        den=2**(c+h//2+1)
        for (m,k),ex in common_den(c,h).items():den*=(m*S+k)**ex
        for a in range(1,c):
            Na=shift(numerator(a,h),S)
            for j in range(a+h//2,c+h//2):
                Na=mul_linear(Na,2,2*S-2*j-1)
            p=trim(add_scaled(list(Nc),Na,-2**(c-a)))
            assert p[0]*comb(2*S,S)==den*(H(a,S-a,h)-H(c,S-c,h)),(a,c)
            assert p[0]>0 and all(x>=0 for x in p),(a,c)
            pairs+=1; terms+=len(p)
    print(f'PASS {pairs} exact all-total positive polynomial certificates at h=c+1; {terms} nonnegative shifted coefficients')

if __name__=='__main__':main()
