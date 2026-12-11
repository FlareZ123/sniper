#!/usr/bin/env python3
from math import comb

def bal(n,s,j):
    a,b=divmod(s,n)
    return (n-b)*comb(a,j)+b*comb(a+1,j)

def cases(k):
    out=[]
    for d in range(1,16):
        R=k+d
        if R<18: continue
        for m in range(3,min(18,k-1)+1):
            l=k-m
            if bal(R,18*k,m+1)>2*comb(k,m+1): continue
            for r in range(0,min(18,R-16)+1):
                n=R-r
                if 2*n<m*(18-r): continue
                if l>m and bal(n,16*l,m+1)>2*comb(l,m+1): continue
                if l>=3 and n<=20:
                    if l>m: continue
                    r1=n-l*(n-16)//(l-2)
                    if R-r1<16: continue
                out.append((d,m,r,l,n))
    return out

assert all(not cases(k) for k in range(3,15))
assert cases(15)==[(15,4,6,11,24)]
assert cases(16)==[(14,4,6,12,24),(15,4,5,12,26),(15,4,6,12,25),(15,4,7,12,24)]
assert min(h for h in range(23) if bal(24,198-h,5)<=2*comb(11,5))==18
assert min(h for h in range(25) if bal(24,216-h,5)<=2*comb(12,5))==21
print('k<=14: no cases; k=15:', cases(15), '; k=16:',cases(16))
