#!/usr/bin/env python3
"""Independent finite scalar proof of the rank-three k=2 tail, M>=15."""
from itertools import combinations_with_replacement
offsets=((-1,0,1),(-1,0,2),(-1,1,2))
expected=((33,232,46),(36,134,40),(36,152,42))
for u,a in enumerate(offsets):
    values=[]
    for x in combinations_with_replacement(range(-4,5),3):
        if sum(x)!=u: continue
        num=sum(v*v for v in x)-sum(v*v for v in a)
        assert num%2==0
        L=num//2
        for t in range(4,10):
            m=t-2-L
            if m<0: continue
            # F(M)=t*((M+x[0])*(M+x[1])-m*(M+x[2]))-2*(M+a[1])*(M+a[2])
            c2=t-2
            c1=t*(x[0]+x[1]-m)-2*(a[1]+a[2])
            c0=t*(x[0]*x[1]-m*x[2])-2*a[1]*a[2]
            F=225*c2+15*c1+c0
            dF=30*c2+c1
            assert c2>0 and F>0 and dF>0
            values.append((F,dF))
    result=(len(values),min(v[0] for v in values),min(v[1] for v in values))
    assert result==expected[u],(u,result)
    print(u,result)
