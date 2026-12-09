#!/usr/bin/env python3
"""Literal graph diagnostics; no extrapolation used in the proof."""
from math import gcd

def aligns(a,b,s,p):
    n=(a+1)*s+b*p
    parents=list(range(2*(n+1)))
    def root(x):
        while x!=parents[x]:
            parents[x]=parents[parents[x]]
            x=parents[x]
        return x
    for i in range(s+1):
        for j in range(s+1):
            for l in range(p+1):
                x=i+a*j+b*l;y=a*i+j+b*l
                parents[root(x)]=root(n+1+y)
    return all(root(x)==root(n+1+x) for x in range(n+1))

def main():
    pair=eventual=witness=0
    for a in range(3,43):
        for s in range(1,a+3):
            for p in sorted({1,2,3,max(1,a-s-2),max(1,a-s-1),max(1,a-s),max(1,a-s+1),a+1}):
                assert aligns(a,2,s,p)==(a%2==0 and s+p>=a),(a,s,p)
                pair+=1
            if a%2==0 and s<a-1:
                p=a-1-s;d=a-1
                F=lambda x: x%d==0 and 1<=x//d<=s+1 and x//d%2==1
                G=lambda x: x%d==0 and 1<=x//d<=s+1 and x//d%2==0
                assert F(d)!=G(d)
                for i in range(s+1):
                    for j in range(s+1):
                        for l in range(p+1):
                            assert F(i+a*j+2*l)==G(a*i+j+2*l),(a,s,p,i,j,l)
                            witness+=1
    for a in range(3,26):
        for b in range(2,a):
            p=(2*a*(b-1)+b-1)//b
            for s in sorted({1,max(1,b-2),b-1,b,b+1}):
                assert aligns(a,b,s,p)==(s>=b-1 and gcd(a+1,b)==1),(a,b,s,p)
                eventual+=1
    print(f'PASS: {pair} fixed-pair decisions; {eventual} eventual smaller-fixed decisions; {witness} literal witness assignments')
if __name__=='__main__':main()
