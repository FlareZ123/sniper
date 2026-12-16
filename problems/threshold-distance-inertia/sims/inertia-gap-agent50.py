"""Exact bounded diagnostic for signed corner gap theorem; proof is analytic."""
from fractions import Fraction as Q
from itertools import product

def correction(d):
    i=r=0;x=Q(0)
    while i<len(d):
        y=Q(d[i])-x
        if y:
            r+=y<0;x=2/y;i+=1
        elif i+1<len(d):
            r+=1;x=Q(0);i+=2
        else:return None
    return r,x/2

def C(n,r):
    if n==0 or n<2*r:return 0
    if n==2*r:return 1
    return 2**n-(4**(r+1)-1)//3

def sharp(n):
    if n==1:return -1
    if n==2:return Q(1,3)
    if n<5:return 2**(n-1)-1
    return 2**n-13

if __name__=="__main__":
    for n in range(1,8):
        best={};count=0
        for d in product(range(1,6),repeat=n-1):
            for x in range(-1,7):
                a=(x,)+d;v=correction(a)
                if v is None:continue
                r,c=v;count+=1
                assert c<=C(n,r),(a,r,c,C(n,r))
                if r:assert c<=sharp(n),(a,r,c,sharp(n))
                best[r]=max(best.get(r,c),c)
        print(n,count,[(r,str(best[r]),C(n,r)) for r in sorted(best)],flush=True)
    for n in range(1,31):
        if n==1:d=(-1,)
        elif n==2:d=(-1,1)
        elif n<5:d=(-1,1)+(3,)*(n-3)+(1,)
        else:d=(3,)*(n-5)+(7,1,1,1,1)
        r,c=correction(d)
        assert r==1 and c==sharp(n),(n,d,r,c,sharp(n))
    print("sharp witnesses through n=30 passed")
