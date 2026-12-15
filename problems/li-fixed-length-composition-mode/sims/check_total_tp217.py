#!/usr/bin/env python3
"""All-minors TP2 diagnostics for conditional order statistics."""
from itertools import product
from math import comb, factorial
from check_weighted_orderstats17 import row, term

def main():
    minors=cross=equal=0
    for U in range(1,7):
        fs={(1,)*(U+1), tuple(2**k for k in range(U+1)),
            tuple(comb(U,k) for k in range(U+1)),
            tuple(factorial(U)//factorial(k) for k in range(U+1)),
            tuple(2**(k*(U-k)) for k in range(U+1)),tuple(k+1 for k in range(U+1))}
        for f in fs:
            for n in range(1,7):
                for r in range(1,n+1):
                    rows=[row(f,n,r,S) for S in range(n*U+1)]
                    for S in range(len(rows)):
                        for Sp in range(S+1,len(rows)):
                            for k in range(U):
                                for kp in range(k+1,U+1):
                                    a,b,c,d=rows[S][k],rows[S][kp],rows[Sp][k],rows[Sp][kp]
                                    assert a*d>=b*c,(f,n,r,S,Sp,k,kp,a,b,c,d)
                                    minors+=1
                                    if b*c and a*d==b*c:equal+=1
                                    if n<=4 and U<=4:
                                        for a,u in product(range(n-r+1),range(r)):
                                            for b,v in product(range(n-r+1),range(r)):
                                                assert term(f,n,r,Sp,k,a,u)*term(f,n,r,S,kp,b,v)<=term(f,n,r,S,k,a,u)*term(f,n,r,Sp,kp,b,v)
                                                cross+=1
    print('all TP2 minors',minors,'positive equality minors',equal,'cross-type comparisons',cross)
if __name__=='__main__':main()
