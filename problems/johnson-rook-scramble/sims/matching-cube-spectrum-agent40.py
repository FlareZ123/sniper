#!/usr/bin/env python3
"""Check exact orbit dimensions and (7/8)^j spectral envelope."""
from math import comb

def orbit_counts(n):
    p=[1]
    for _ in range(n//2):
        q=[0]*(len(p)+2)
        for i,v in enumerate(p):
            q[i]+=v;q[i+1]+=v;q[i+2]+=v
        p=q
    if n%2:
        q=[0]*(len(p)+1)
        for i,v in enumerate(p):q[i]+=v;q[i+1]+=v
        p=q
    return p

def main():
    count=0
    for n in range(2,401):
        o=orbit_counts(n)
        for j in range(1,n//2+1):
            a=o[j]-o[j-1];b=comb(n,j)-comb(n,j-1)
            assert 0<=a<=b
            assert a*8**j<=b*7**j,(n,j,a,b)
            count+=1
    print("Exact spectral ratio checks:",count)
if __name__=="__main__":
    main()
