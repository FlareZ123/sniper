#!/usr/bin/env python3
"""Exact diagnostics for Huang's K=1 degree-tail recurrence. No external dependencies."""
from collections import Counter
from fractions import Fraction
from itertools import permutations
from math import sqrt
import argparse

def polynomials(N, sigma):
    f = [[Fraction(1)]]
    for n in range(1, N + 1):
        cutoff = (n + sigma) // 2
        a = [Fraction(0)] * (1 + n.bit_length())
        for k, p in enumerate(f):
            shift = int(k < cutoff)
            for j, v in enumerate(p):
                a[j + shift] += v
        while len(a) > 1 and not a[-1]:
            a.pop()
        f.append([v/n for v in a])
    return f

def literal(seq, sigma):
    return sum(seq[i-1] == min(seq[:2*i-sigma])
               for i in range(1, (len(seq)+sigma)//2+1))

def direct_parent(seq, sigma):
    n=len(seq)
    t=[0]+list(seq)+[-1]
    result=0
    for i in range(1,n+1):
        for d in range(1,n+2):
            candidates=(i-d,i+d) if sigma else (i+d,i-d)
            early=[j for j in candidates if 0<=j<=n+1 and t[j]<t[i]]
            if early:
                result+=early[0]==0
                break
    return result

def numerical(n, sigma, z):
    f=[1.0]; S=[0.0,1.0]
    for j in range(1,n+1):
        f.append((S[j]+(z-1)*S[(j+sigma)//2])/j)
        S.append(S[-1]+f[-1])
    return f[-1]

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-literal',type=int,default=8)
    args=ap.parse_args();N=args.max_literal
    num=0
    for sig in (0,1):
        f=polynomials(N,sig)
        for n in range(N+1):
            h=Counter()
            for p in permutations(range(1,n+1)):
                d=literal(p,sig)
                assert d==direct_parent(p,sig),(sig,p,d,direct_parent(p,sig))
                h[d]+=1;num+=1
            total=sum(h.values())
            assert sum(f[n])==1
            assert all(f[n][j]==Fraction(h[j],total) for j in range(len(f[n])))
            assert not any(j>=len(f[n]) and c for j,c in h.items())
        print('side',sig,'n=0..',N,'exact polynomial recurrence PASS')
    print(num,'literal permutation/nearest-parent checks PASS')
    z=1+sqrt(2)
    for n in (1000,10000,100000,1000000):
        print('illustrative critical normalized evaluations',n,
              *(round(numerical(n,s,z)/sqrt(n),10) for s in (0,1)))
if __name__=='__main__':main()
