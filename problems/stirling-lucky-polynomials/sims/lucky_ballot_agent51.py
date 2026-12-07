#!/usr/bin/env python3
"""Exact weighted ballot prefix counts, independent literal check, first moments.
No asymptotic simulation is used in the theorem."""
from collections import defaultdict, Counter
from fractions import Fraction
from math import prod, log
from itertools import product
import argparse


def moments(N):
    # all survival cut counts N[m][t], 0 <= t <= m <= N
    A = [[0]*(m+1) for m in range(N+1)]
    for d in range(N+1):
        # floor -d; b is #prefix cars minus number of scanned labels.
        D = {0: 1}
        if d == 0: A[0][0] = 1
        for j in range(1,N+1):
            E = defaultdict(int)
            for b,v in D.items():
                if b+1 >= -d: E[b+1] += (j+b)*v
                if b >= -d: E[b] += v
                if b-1 >= -d: E[b-1] += (j-b)*v
            D=E
            if j >= d: A[j][j-d] = D[-d]
    return A


def literal_words(n):
    if n==0:
        yield ()
    else:
        for w in literal_words(n-1):
            for i in range(len(w)+1):yield w[:i]+(n,n)+w[i:]


def literal_check(A,N):
    for m in range(N+1):
        cuts=[0]*(m+1);mean=0;prefix_paths=Counter()
        for w in literal_words(m):
            used=set(); first_overflow=None; luck=0
            for i,x in enumerate(w):
                y=x
                while y in used:y+=1
                used.add(y);luck+=y==x
                if y>m and first_overflow is None:first_overflow=i+1
            a=m if m==0 else first_overflow-1
            for t in range(a+1):cuts[t]+=1
            mean+=luck
            if m<=5:
                for t in range(2*m+1):
                    c=tuple(w[:t].count(j) for j in range(1,m+1))
                    prefix_paths[(t,c)]+=1
        assert cuts==A[m],(m,cuts,A[m])
        tot=prod(range(1,2*m,2))
        mu=sum((Fraction(sum(A[j]),prod(range(1,2*j+2,2))) for j in range(m)),Fraction(0))
        assert mu==Fraction(mean,tot),(m,mu,mean,tot)
        if m<=5:
            for (t,c),v in prefix_paths.items():
                b=0;w=1
                for j,a in enumerate(c,1):
                    w*= j+b if a==2 else j-b if a==0 else 1
                    b+=a-1
                assert b==t-m and w==v,(m,t,c,w,v)
        print(f'literal order {m}: {tot} words, all survival cuts and mean PASS; path product {"PASS" if m<=5 else "not run"}')


def report(A, ns):
    mu=Fraction(0)
    for m,row in enumerate(A):
        tot=prod(range(1,2*m,2))
        p=Fraction(sum(row),(2*m+1)*tot)
        mu+=p
        if m+1 in ns:
            print(f'n={m+1}: p_last={float(p):.12f}, E[L_n]/n={float(mu/(m+1)):.12f}')
    print(f'limiting value 1-ln(2)={1-log(2):.12f}')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max',type=int,default=120);p.add_argument('--literal',type=int,default=6);a=p.parse_args()
    A=moments(a.max-1);literal_check(A,min(a.literal,a.max-1));report(A,{1,2,3,5,10,20,40,60,80,100,120,a.max})
