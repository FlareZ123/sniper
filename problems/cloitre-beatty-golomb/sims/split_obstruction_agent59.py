"""Exact certificates for duplicate singleton splits in Cloitre Q5.
No floating point. Coordinates (a,b) represent (a+b*sqrt(r))/r.
"""
from functools import cmp_to_key
from math import isqrt
import sys

def certify(r):
    s=isqrt(r)
    assert s*s!=r
    def compare(x,y):
        a,b=x[0]-y[0],x[1]-y[1]
        if a==0:return (b>0)-(b<0)
        if b==0:return (a>0)-(a<0)
        if a>0 and b>0:return 1
        if a<0 and b<0:return -1
        return ((a*a>r*b*b)-(a*a<r*b*b))*(1 if a>0 else -1)
    def lt(x,y):return compare(x,y)<0
    def mod(a,b):
        z=isqrt(b*b*r)
        if b<0:z=-z-1
        q=(a+z)//r
        x=(a-r*q,b)
        assert not lt(x,(0,0)) and lt(x,(r,0))
        return x
    def bisect(T,x):
        a,b=0,len(T)
        while a<b:
            i=(a+b)//2
            if lt(x,T[i]):b=i
            else:a=i+1
        return a-1
    ts=sorted([mod(0,j) for j in range(r)],key=cmp_to_key(compare))
    assert ts[0]==(0,0) and all(lt(x,y) for x,y in zip(ts,ts[1:]))
    # Relative Phi on cell i is r*t-i. K is represented without /r.
    vals=[(a-i,b) for i,(a,b) in enumerate(ts)]
    lo=(r,-1); i=bisect(ts,lo)
    K=min([(r-i,-1)]+vals[i+1:],key=cmp_to_key(compare))
    J=[]
    for i,(x,y) in enumerate(zip(ts,ts[1:]+[(r,0)])):
        e=min(y,(K[0]+i,K[1]),key=cmp_to_key(compare))
        if lt(x,e):
            if J and J[-1][1]==x:J[-1]=(J[-1][0],e)
            else:J.append((x,e))
    assert J and all(lt(b,a) for (_,b),(a,_) in zip(J,J[1:]))
    assert all(not lt(lo,b) for a,b in J)
    lefts=[a for a,b in J]; rights=[b for a,b in J]
    assert all(a%r==0 for a,b in lefts)
    assert len({a%r for a,b in rights})==len(rights)
    def defect(x):
        i=bisect(ts,x)
        return lt((x[0]-i,x[1]),K)
    by_split={}
    for e in rights:
        if e[0]%r==0:continue
        # All other boundary points are in different rotation orbits.
        assert not defect(e)
        a=b=1
        while not defect(mod(e[0],e[1]-a)):a+=1
        while not defect(mod(e[0],e[1]+b)):b+=1
        if (a,b) in by_split:
            return (a,b,by_split[a,b],e,len(J),K)
        by_split[a,b]=e
    return None

def main(limit):
    negatives=[];exceptions=[]
    for r in range(2,limit+1):
        s=isqrt(r)
        if s*s==r:continue
        cert=certify(r)
        near=r in (s*s+1,(s+1)**2-1)
        if cert:
            assert not near and r!=6,(r,cert)
            negatives.append(r)
        else:
            assert near or r==6,r
            exceptions.append(r)
    print('range 2..'+str(limit),'duplicates',len(negatives),'no duplicate',len(exceptions))
    print('first certificate (r=7):',certify(7))
    print('exceptions:',exceptions)
if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 400)
