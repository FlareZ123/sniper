#!/usr/bin/env python3
"""Exact F-series periods modulo 2^h, using independent finite q-binomial numerator.
Requires check_period_f63.py in the same directory; no third-party packages.
For h=1 the upper-half odd lcm, for h>=2 the full odd lcm, are tested
against the literal numerator annihilator in the integral denominator quotient.
"""
from check_period_f63 import reduced_from_sum, pow_x, add, mul, divrem, factors
from math import lcm
import argparse


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-J',type=int,default=10)
    ap.add_argument('--max-h',type=int,default=6)
    args=ap.parse_args()
    cases=checks=0
    for J in range(args.max_J+1):
        A,D=reduced_from_sum(J)
        N=lcm(*range(1,2*J+2,2))
        L=lcm(*range(J+1+(J%2),2*J+2,2))
        for h in range(1,args.max_h+1):
            m=2**h
            Dr=[x%m for x in D]
            Ar=[x%m for x in A]
            def ok(T):
                delta=add(pow_x(T,Dr,m),[-1])
                return not divrem(mul(delta,Ar,m),Dr,m)[1]
            T=m*(L if h==1 else N)
            assert ok(T),(J,h,'upper')
            checks+=1
            # Test all possible prime-factor reductions, not only the 2-part.
            for p in factors(T):
                assert not ok(T//p),(J,h,p,'lower')
                checks+=1
            cases+=1
        print('J',J,'PASS, degree',len(D)-1,flush=True)
    print('PASS:',cases,'two-power cases;',checks,'exact annihilator tests')

if __name__=='__main__':main()
