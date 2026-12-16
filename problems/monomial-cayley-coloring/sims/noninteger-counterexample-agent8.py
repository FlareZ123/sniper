#!/usr/bin/env python3
"""Independent exact proof checker. Python standard library only."""
import collections
from pathlib import Path
import sys
F=(2,2,1,-1,-2,-1,-1,-1,-2,-1,1,2,2)
S=(-5,-3,-1,1,3,5)
EXPECTED=[6,24,58,148,342,650,940,1162,1360,1828,2272,2722,3102,3302,3488,3572,3618,3932,4044,4154,4072,3204,3186,2944,2604,1602,1538,1158,1144,926,874,850,890,880,890,914,670,626,632,642,522,528,380,178,128,128,128,128,78,0]

def trim_poly(a):
    a=[x%3 for x in a]
    while a and not a[-1]: a.pop()
    return a
def rem(a,b):
    a=trim_poly(a);b=trim_poly(b)
    while len(a)>=len(b):
        c=a[-1]*pow(b[-1],-1,3)%3;k=len(a)-len(b)
        for i,x in enumerate(b):a[i+k]=(a[i+k]-c*x)%3
        a=trim_poly(a)
    return a
def gcd(a,b):
    a,b=trim_poly(a),trim_poly(b)
    while b:a,b=b,rem(a,b)
    return [x*pow(a[-1],-1,3)%3 for x in a]
def algebra():
    h=[-1,0,0,-1,-1,1,1]
    for k in (1,2,3):
        q=[0]*(3**k+1);q[1]=-1;q[-1]=1
        assert gcd(h,rem(q,h))==[1]
    from fractions import Fraction
    def trace(y):return y*(y*y-4)*(y+1)*(2*y*y-3)+1
    assert trace(-2)==1 and trace(Fraction(-3,2))==Fraction(-31,32)
    assert sum(map(abs,F))==19 and F==F[::-1]
    from math import comb
    c=[0]*13
    for j,a in enumerate((1,12,12,-11,-11,2,2)):
        for k in range(j+1):c[6+j-2*k]+=a*comb(j,k)
    assert tuple(c)==F

def norm(v):
    c=[0]*(len(v)+len(F)-1)
    for i,a in enumerate(v):
        for j,b in enumerate(F):c[i+j]+=a*b
    return sum(map(abs,c))

def verify(path):
    algebra()
    cuts=collections.defaultdict(list);count=0
    for line in Path(path).read_text().splitlines():
        n,*v=map(int,line.split())
        assert n==len(v)>0 and n<=50 and any(v)
        b=norm(v);assert b>0 and norm(v[::-1])==b
        cuts[n].append((tuple(v),b))
        cuts[n].append((tuple(v[::-1]),b))
        count+=1
    assert count==1165
    old={()}
    for n in range(1,51):
        new=set();nc=0
        for w in old:
            for a in S:
                z=w+(a,)
                if n>1 and z[1:] not in old:continue
                nc+=1
                if any(3*abs(sum(i*j for i,j in zip(z,v)))>b for v,b in cuts[n]):continue
                new.add(z)
        if n>1:
            while True:
                left={x[:-1] for x in new};right={x[1:] for x in new}
                core={x for x in new if x[:-1] in right and x[1:] in left}
                if core==new:break
                new=core
        old=new
        print(n,nc,len(old),len(cuts[n])//2)
        assert len(old)==EXPECTED[n-1]
    assert not old
    print("EXACT CERTIFICATE PASSED: no bi-infinite winding sequence.")
if __name__=="__main__":
    verify(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_suffix(".cuts.txt"))
