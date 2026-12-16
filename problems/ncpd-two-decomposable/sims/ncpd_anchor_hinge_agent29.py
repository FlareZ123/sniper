#!/usr/bin/env python3
"""Exact conical-profile replay for the anchor and four-zero hinge theorems."""
from itertools import combinations, permutations
from fractions import Fraction

def profiles(k):
    n=(1<<k)-1
    sub=[sum(1<<(t-1) for t in range(1,s+1) if t&s==t) for s in range(1,n+1)]
    allp=[];cones=[]
    for mask in range(1<<n):
        if any(mask>>i&1 and mask&d!=d for i,d in enumerate(sub)):continue
        c=(1,)+tuple(mask>>i&1 for i in range(n));allp.append(c)
        if any(all(not c[s] or c[s|i] for s in range(1<<k)) for i in [1<<j for j in range(k)]):cones.append(c)
    return allp,cones

def expr(c):
    # Bitmasks 1,2,4,8 name the four labels.
    a=c[4]-c[5];b=a+c[7];d=c[6]-c[14];f=b-d;g=c[8]-c[12];A=f+g
    h=c[1]-c[3];i=h+c[11];j=c[2]-c[10];l=i+j;m=c[9]-c[13];n=m+c[15];B=l-n
    return (a,b,d,f,g,A,h,i,j,l,m,n,B,A+B)

def check():
    p,q=profiles(4);assert len(p)==167 and len(q)==53
    good=bad=0
    for c in q:
        h=(not (c[5] and c[6])) or c[7] or c[14]
        v=expr(c)
        ok=all(x in (0,1) for x in v) and v[-1]==1
        assert h==ok
        if h:good+=1
        else:bad+=1
    assert (good,bad)==(50,3)
    # Residual certificates: each internal linear function is in [0,1]
    # after adding/subtracting the zero-score identities h3 and h0.
    # All 167 possible residual profiles, not only cones.
    for c in p:
        v=expr(c);h3=sum((-1)**(s.bit_count()+1)*c[s] for s in range(1,16) if s&4)
        h0=sum((-1)**(s.bit_count()+1)*c[s] for s in range(1,16))-1
        corrected=list(v)
        corrected[3]-=h3;corrected[5]-=h3
        corrected[9]+=h3-h0;corrected[12]+=h3-h0;corrected[13]-=h0
        assert all(x in (0,1) for x in corrected)
    # Every at-most-three anchor cone can be covered by the fixed expression
    # (star1-edge12)+(star2-edge23)+(star3-edge13)+triangle123.
    p3,q3=profiles(3)
    for c in q3:
        bits=[c[1]-c[3],c[2]-c[6],c[4]-c[5],c[7]]
        assert all(x in (0,1) for x in bits) and sum(bits)==1
    print('four-anchor profiles:',len(p),'cones:',len(q),'hinge valid:',good,'violating:',bad)
    print('all residual profiles exact score corrections PASS; three-anchor cones',len(q3),'PASS')
if __name__=='__main__':check()
