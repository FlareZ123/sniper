#!/usr/bin/env python3
"""Exact rational diagnostics for the two-anchor high-lag metric.
The analytic proof is not bounded by the diagnostic ranges.
"""
from fractions import Fraction as F
from math import comb

def data(m):
    q=m//2
    c=F(comb(2*m,m),4**m)
    d=[F(comb(m,i),2**m) for i in range(m+1)]
    s=[(1-x/c)/2 for x in d]
    assert d[q]**2<2*c*c
    b=next(i for i in range(q+1) if 6*d[i]>=c)
    h=max(m-2*b+1,(m-b)//2+1)
    return c,d,s,b,h

def half(m,c,d,s):
    h=m//2+1
    k=m-h
    a=(max(F(0),-s[k])+s[k//2])/2
    assert max(F(0),-s[k])<a<s[k//2]
    v={}
    for i in range(k+1):
        small=i<=k//2
        v[i]=(0 if small else 1,s[i]-a if small else s[i]+a)
        v[m-i]=(1 if small else 0,s[i]-a if small else s[i]+a)
    assert all(r>0 for _,r in v.values())
    count=0
    for i in range(m+1):
        for j in range(i+h,m+1):
            x,r=v[i];y,t=v[j]
            assert r+t+(2*a if x!=y else 0)==s[i]+s[j]
            assert d[i]/(2*c)+d[j]/(2*c)+s[i]+s[j]==1
            count+=1
    return count

def central(m,c,d,s,b,h):
    a=F(5,12)
    B=set(range(b,m-b+1))
    L=set(range(max(0,m-b-h+1)))
    R={m-i for i in L}
    assert not (B&L or B&R or L&R)
    v={}
    for i in range(m+1):
        if i in B:
            v[i]=(-1,s[i]+a/2)
        elif i in L:
            v[i]=(0,s[i]-a)
        elif i in R:
            v[i]=(1,s[i]-a)
        else:
            v[i]=(i+2,s[i]-a)
    assert all(r>0 for _,r in v.values())
    count=0
    for i in range(m+1):
        for j in range(i+h,m+1):
            x,r=v[i];y,t=v[j]
            if x==-1 or y==-1:
                assert {x,y} in ({-1,0},{-1,1})
                delta=a/2
            else:
                assert x!=y
                delta=2*a
            assert r+t+delta==s[i]+s[j]
            assert d[i]/(2*c)+d[j]/(2*c)+s[i]+s[j]==1
            count+=1
    return count

def barrier(m,c,d,s):
    q=m//2
    if 3*d[q]<4*c:
        return 0
    r=next(i for i in range(q+1) if 3*d[i]>=4*c)
    h=min(r,(m-r)//2)
    if h<1:
        return 0
    J=(0,r+h,r+2*h)
    assert len(set(J+(r,)))==4
    assert min(abs(i-j) for i in J+(r,) for j in J+(r,) if i!=j)>=h
    assert sum(s[r]+s[j] for j in J)<sum(s[J[i]]+s[J[j]] for i in range(3) for j in range(i+1,3))/3
    return 1

def main():
    counts=[0,0,0]
    for m in range(2,161):
        c,d,s,b,h=data(m)
        if m>=6:
            assert d[(m-1)//4]<=c/2
        counts[0]+=half(m,c,d,s)
        counts[1]+=central(m,c,d,s,b,h)
        counts[2]+=barrier(m,c,d,s)
    print('PASS half-edge identities, two-anchor edge identities, strict centroid obstructions:',*counts)
    print('m b H min(H,floor(m/2)+1)')
    for m in [8,10,20,30,40,50,100,200,500,1000,10000]:
        C=comb(2*m,m);den=2**m;w=1;b=0
        while 6*den*w<C:
            b+=1;w=w*(m-b+1)//b
        h=max(m-2*b+1,(m-b)//2+1)
        print(m,b,h,min(h,m//2+1))

if __name__=='__main__':
    main()
