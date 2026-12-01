#!/usr/bin/env python3
"""Exact all-n Newton-basis certificates for ERZ exceptional LC."""
from math import comb
import argparse

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def b(n,k):
    if n==0: return int(k==0)
    if k<0:return 0
    return sum(C(r,k+2-r)*C(n-r,k) for r in range((k+3)//2,k+3))

def b_slack(n,k):
    if k<0:return 0
    delta=2*n-3*k-2
    return sum(C((k+2+a)//2,a)*C(k+(delta-a)//2,(delta-a)//2) for a in range(delta%2,delta+1,2))

def newton_coeffs(seq):
    a=[]
    while seq:
        a.append(seq[0]); seq=[v-u for u,v in zip(seq,seq[1:])]
    return a

def check_bottom(K):
    for k in range(1,K+1):
        n0=k+1+(k+4)//2
        diffs=newton_coeffs([b(n,k)**2-b(n,k-1)*b(n,k+1) for n in range(n0,n0+2*k+1)])
        assert min(diffs)>=0,(k,diffs)
    print(f'PASS lower edge: k=1..{K}, every n',flush=True)

def check_top(J):
    for residue in range(3):
        for j in range(1,J+1):
            # Earliest n in this residue with interior index k>=1.
            n0=residue
            while (2*n0-2)//3-j<1: n0+=3
            k0=(2*n0-2)//3-j
            delta=2*n0-3*k0-2
            vals=[]
            for i in range(2*delta+1):
                n=n0+3*i;k=(2*n-2)//3-j
                vals.append(b_slack(n,k)**2-b_slack(n,k-1)*b_slack(n,k+1))
            diffs=newton_coeffs(vals)
            assert min(diffs)>=0,(residue,j,n0,delta,diffs)
    print(f'PASS upper edge: j=1..{J}, each n residue modulo 3, every n',flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--bottom',type=int,default=150);p.add_argument('--top',type=int,default=60);a=p.parse_args()
    for n in range(1,100):
        for k in range((2*n-2)//3+2): assert b(n,k)==b_slack(n,k),(n,k,b(n,k),b_slack(n,k))
    check_bottom(a.bottom);check_top(a.top)
