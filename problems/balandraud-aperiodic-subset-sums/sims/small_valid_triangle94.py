#!/usr/bin/env python3
"""All small odd potential strong-triangle failures after K/2-atom."""
from math import gcd
from collections import Counter

def tsum(s): return s*(s+1)//2

def support(A,n):
    z=1; mask=(1<<n)-1
    for a in sorted(x for x in A if 0<x<n-x):
        z|=((z<<a)|(z>>(n-a)))&mask
    return z

def check():
    ct=Counter(); bad=[]
    for s in range(9,15,2):
        for n in range(2*tsum(s)+1, (2*s*s+3*s-6)//2+1,2):
            ct['orders']+=1
            for d in range(1,n):
                if n%d: continue
                h=n//d
                if h<=1: continue
                for r in range(s+1):
                    C={j*d%n for j in range(-r,r+1)}
                    if len(C)!=2*r+1 or len(C)>=h: continue
                    b=s-r
                    if b==0:
                        shapes=[C]
                    else:
                        shapes=[]
                        # One pair of reflected runs (each length b).
                        if b<h:
                            for start in range(n):
                                D={(start+j*d)%n for j in range(b)}
                                E={(-x)%n for x in D}
                                if C&D or C&E or D&E:continue
                                shapes.append(C|D|E)
                        # An even, self-reflected run (length 2b).
                        if 2*b<h:
                            for start in range(n):
                                if (2*start+(2*b-1)*d)%n:continue
                                D={(start+j*d)%n for j in range(2*b)}
                                if C&D:continue
                                shapes.append(C|D)
                    for A in shapes:
                        if len(A)!=2*s+1:continue
                        g=n
                        for x in A:g=gcd(g,x)
                        if g!=1:continue
                        ct['generated_shapes']+=1
                        AA={(x+y)%n for x in A for y in A}
                        if len(AA)>2*len(A)+1:continue
                        ct['small_doubling']+=1
                        B=support(A,n); bs=B.bit_count()
                        if bs<=tsum(s):
                            if any(gcd(x,n)==n//3 for x in A if x):
                                ct['invalid_order3']+=1
                            else:
                                bad.append((s,n,d,sorted(A),bs))
    print(dict(ct), 'bad', len(bad))
    for row in bad[:100]:print(row)
    assert ct==Counter(orders=4,generated_shapes=11086,small_doubling=152,invalid_order3=4)
    assert not bad
if __name__=='__main__':check()
