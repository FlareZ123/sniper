#!/usr/bin/env python3
"""Diagnostics of two-parameter conditional order-statistic transfer."""
from itertools import product
from math import comb, factorial
from check_weighted_orderstats17 import row, term

def main():
    comparisons=shift_minors=diag=type_comparisons=0
    for U in range(1,7):
        fs={(1,)*(U+1), tuple(2**k for k in range(U+1)),
            tuple(comb(U,k) for k in range(U+1)),
            tuple(factorial(U)//factorial(k) for k in range(U+1)),
            tuple(2**(k*(U-k)) for k in range(U+1)),tuple(k+1 for k in range(U+1))}
        for f in fs:
            for n in range(1,6):
                for r in range(1,n+1):
                    rows=[row(f,n,r,S) for S in range(n*U+1)]
                    def g(S,k):return rows[S][k] if 0<=S<len(rows) and 0<=k<=U else 0
                    for S in range(n*U):
                        for k in range(U+2):
                            for kp in range(k+1,U+2):
                                # X_{S+1} <=_lr X_S+1, in original weights.
                                left=g(S+1,kp)*g(S,k-1)
                                right=g(S+1,k)*g(S,kp-1)
                                assert left<=right,(n,U,r,S,k,kp,left,right)
                                if 1<=k<kp<=U:
                                    assert left*f[kp]*f[k-1]<=right*f[k]*f[kp-1]
                                shift_minors+=1
                    for T in range(n*U+1):
                        for k in range(1,U):
                            assert g(T+k,k)**2>=g(T+k-1,k-1)*g(T+k+1,k+1)
                            diag+=1
                    for k in range(U):
                        for kp in range(k+1,U+1):
                            for d in range((kp-k)//2+1):
                                for Sa in range(n*U+1):
                                    for Sb in range(n*U+1):
                                        A=Sa-k;B=Sb-kp
                                        if not g(Sa,k) or not g(Sb,kp) or A<B:continue
                                        for H in range(A-B+1):
                                            Sc,Sd=Sa+d-H,Sb-d+H
                                            assert g(Sa,k)*g(Sb,kp)<=g(Sc,k+d)*g(Sd,kp-d),(f,n,r,Sa,Sb,k,kp,d,H)
                                            comparisons+=1
                                            if n<=3 and U<=3:
                                                for a,u in product(range(n-r+1),range(r)):
                                                    for b,v in product(range(n-r+1),range(r)):
                                                        assert term(f,n,r,Sa,k,a,u)*term(f,n,r,Sb,kp,b,v)<=term(f,n,r,Sc,k+d,a,u)*term(f,n,r,Sd,kp-d,b,v)
                                                        type_comparisons+=1
    print('general transfer',comparisons,'shifted LR minors',shift_minors,'diagonal LC',diag,'cross-type',type_comparisons)
if __name__=='__main__':main()
