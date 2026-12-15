#!/usr/bin/env python3
"""Exact low-energy certificate for Fourier semicircle rectification."""
from collections import Counter
from math import isqrt

def ch(a):
    return a*(a-1)//2

def M(a,k):
    q,s=divmod(a,k)
    return k*ch(q)+s*q

def sqmin(a,k):
    q,s=divmod(a,k)
    return k*q*q+s*(2*q+1)

def partitions(s,k,top,sqb,prefix=(),n=17):
    if k==0:
        if s==0 and sqb>=0:
            yield prefix
        return
    if sqmin(s,k)>sqb:
        return
    j=len(prefix)+1
    cap=n*j-ch(j+1) if j<=n else ch(n)
    hi=min(top,s-k+1,isqrt(max(sqb,0)),cap-sum(prefix))
    for a in range((s+k-1)//k,hi+1):
        yield from partitions(s-a,k-1,a,sqb-a*a,prefix+(a,),n)

def reject(n,r,w,m):
    H=n-4; T=ch(n); x=m+H; L=m-n+2; K=2*n-3-m
    def P(s,l,c):
        return [min(k*s-ch(k+1) if k<=s else ch(s),
                    ch(s)-(r-k)*l,k*c)-k*l for k in range(r+1)]
    A=P(m,L,n-1); X=P(x,m-2,2*n-5)
    def f(w):
        return max(0,max(w+2-t-2*w//t for t in range(1,w+1)))
    def bound(q,lo,P):
        lo=sorted(lo,reverse=True); P=P[:]; z=0
        for i,t in enumerate(lo):
            z+=t
            if z>P[i+1]: return -10**6
        for j in range(r-1,-1,-1):
            P[j]=min(P[j],P[j+1]-lo[j])
        return sum(q[j]*(P[j+1]-P[j]) for j in range(r))
    s=[ch(t) for t in w]; lo=[f(t) for t in w]
    req=M(n*(m-1),x)-T*L
    if bound(w,[0]*r,A)<req:return 1
    if bound(s,[0]*r,A)+bound(s,[0]*r,X)<H*sum(s):return 2
    if bound(w,lo,A)<req:return 3
    if bound(s,lo,A)+bound(s,lo,X)<H*sum(s):return 4
    deg=[]
    for i,wi in enumerate(w):
        acc=k=0
        while acc<s[i] and k<r:
            acc+=min(wi-1,w[k]-1);k+=1
        if acc<s[i]:return 5
        deg.append(max(k,wi-1))
    la=[max(lo[i],H-X[k]//k if k else 0) for i,k in enumerate(deg)]
    lx=[max(lo[i],H-A[k]//k if k else 0) for i,k in enumerate(deg)]
    if max(la+lx)>K:return 6
    if bound(w,la,A)<req:return 7
    if bound(s,la,A)+bound(s,lx,X)<H*sum(s):return 8
    return 0

def check():
    p=257
    assert 16**2+2*sqmin(ch(16),19)==1780
    assert p*1780-16**4 > 100*(p*16-16**2)
    assert 17**2+2*sqmin(ch(17),18)==2353
    assert p*2353-17**4 > 121*(p*17-17**2)
    assert p*2247-17**4-121*(p*17-17**2)==278
    assert 2247-17*121>0
    assert p*2245-17**4<=121*(p*17-17**2)
    assert (2245-17**2)//2==978
    expected19=[{1:1}]*6+[{2:1}]*2
    expected20=[
        {1:3044},{1:3044},{1:2978,3:66},
        {1:2483,2:89,3:363,7:109},
        {1:1440,2:1375,4:214,7:15},
        {1:601,2:2432,4:11},{1:356,2:2688},{1:11,2:3033}]
    for r,expected_counts,expected in [(19,{9:1},expected19),
            (20,{9:1109,10:1154,11:598,12:183},expected20)]:
        ws=[w for w in partitions(136,r,12,978) if w[0]>=9]
        assert Counter(w[0] for w in ws)==expected_counts
        for m,e in zip(range(17,25),expected):
            c=Counter(reject(17,r,w,m) for w in ws)
            assert c==e,(r,m,c,e)
            print(r,m,dict(sorted(c.items())))
    print("PASS 24,360 low-energy histogram/cardinality exclusions")
    assert all(w*2**(17-w)==b for w,b in [(10,1280),(11,704),(12,384)])
if __name__=="__main__":
    check()
