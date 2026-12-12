#!/usr/bin/env python3
"""A106: exact continuum obstruction to D-only bounds. Standard library only."""
from fractions import Fraction as F
from itertools import combinations,product
from math import isqrt
C=F(1,20);NORM=2*C*(1-2*C)
W=F(11,10);T=F(73,200);T1=F(183,500);Q=10**10
STRIPS=[(F(-1),F(1007,1000)),(F(-4,5),F(841,1000)),(F(-3,5),F(351,500)),(F(-2,5),F(589,1000)),(F(-1,3),F(11,20)),(F(-23,100),F(101,200)),(F(-17,100),F(107,200)),(F(0),F(313,500)),(F(8,25),F(81,100)),(F(4,5),F(111,100)),(F(1),F(127,100)),(F(8,5),F(93,50))]
def H(x):return (1-2*C)*x-max(F(0),min(x,1-C)-C)
def q(a,b):return b*H(a)-a*H(b)
def tensor(values):
    B=[list(row) for row in values]
    for i in range(3):B[i][1]=2*B[i][1]-(B[i][0]+B[i][2])/2
    for j in range(3):B[1][j]=2*B[1][j]-(B[0][j]+B[2][j])/2
    return B
def verify_pair(m,h,n,k,maxdepth=32):
    assert h>=F(1,2) and k>=F(1,2) and m<n and h+k>=n-m
    def P(a,b):return h*b+k*a-(n-m)*a*b
    cuts=[F(0),C,1-C,F(1)]
    stack=[(cuts[i],cuts[i+1],cuts[j],cuts[j+1],0) for i in range(3) for j in range(3)]
    leaves=nodes=depth=0
    while stack:
        a,b,c,d,dep=stack.pop();nodes+=1;depth=max(depth,dep)
        use_q=max(q(x,y) for x in (a,b) for y in (c,d))<=0
        xs=(a,(a+b)/2,b);ys=(c,(c+d)/2,d)
        regimes=(0,) if b+d<=1 else (1,) if a+c>=1 else (0,1)
        good=False
        for regime in regimes:
            vals=[[P(x,y)**2-x*y*((x+y) if regime==0 else (2-x-y))+(q(x,y)**2/NORM if use_q else 0) for y in ys] for x in xs]
            if all(z>=0 for row in tensor(vals) for z in row):good=True;break
        if good:leaves+=1;continue
        assert dep<maxdepth,(m,h,n,k,a,b,c,d,dep)
        if b-a>=d-c:
            mid=(a+b)/2;stack.extend([(a,mid,c,d,dep+1),(mid,b,c,d,dep+1)])
        else:
            mid=(c+d)/2;stack.extend([(a,b,c,mid,dep+1),(a,b,mid,d,dep+1)])
    return nodes,leaves,depth
def cross(o,a,b):return (a[0]-o[0])*(b[1]-o[1])-(a[1]-o[1])*(b[0]-o[0])
def hull(ps):
    ps=sorted(set(ps));lo=[];hi=[]
    for p in ps:
        while len(lo)>=2 and cross(lo[-2],lo[-1],p)<=0:lo.pop()
        lo.append(p)
    for p in reversed(ps):
        while len(hi)>=2 and cross(hi[-2],hi[-1],p)<=0:hi.pop()
        hi.append(p)
    return lo[:-1]+hi[:-1]
def polygon(strips=STRIPS,W=W):
    rows=[(F(1),F(0),W),(F(-1),F(0),W)]
    for m,h in strips:rows.extend([(-m,F(1),h),(m,F(-1),h)])
    ps=[]
    for (a,b,c),(d,e,f) in combinations(rows,2):
        z=a*e-b*d
        if not z:continue
        x=(c*e-b*f)/z;y=(a*f-c*d)/z
        if all(A*x+B*y<=C for A,B,C in rows):ps.append((x,y))
    return hull(ps),rows
def verify_polygon():
    assert NORM==F(9,100)
    ps,rows=polygon()
    A=sum(x*v-y*u for (x,y),(u,v) in zip(ps,ps[1:]+ps[:1]))/2
    a=max(abs(x-y) for x,y in ps);b=max(abs(x+3*y) for x,y in ps);w=max(abs(x) for x,y in ps)
    assert w==W and a==F(127,100) and b==F(33,20)
    assert len(ps)==24 and A==F(111024131,63240000)
    for x,y in [(F(-1),F(0)),(F(-1,2),F(1,2)),(F(1),F(0)),(F(1,2),F(-1,2))]:
        assert all(u*x+v*y<=h for u,v,h in rows)
    assert a+b<=8*T and b>=F(3,2) and A<=2*T+a*b/2
    assert T>=w/4 and T*(1+2*(w-1)*(2-w)/w**2)>=F(787,2000)
    stats=[verify_pair(m,h,n,k) for (m,h),(n,k) in combinations(STRIPS,2)]
    print('PASS',len(stats),'strip pairs',sum(x[0] for x in stats),'nodes',sum(x[1] for x in stats),'leaves','max depth',max(x[2] for x in stats))
    print('vertices',len(ps),'area',A,'a,b,W',a,b,w,'T',T,'upper',2*T+a*b/2)
    return ps,A
def sqrtup(x):
    n=isqrt((x.numerator*Q*Q)//x.denominator)
    if n*n*x.denominator<x.numerator*Q*Q:n+=1
    return F(n,Q)
def maxh(a,b):
    t=min(b,max(a,F(1,4)))
    return sqrtup(t*(1-2*t)/2)
def interval(a,b,H,s,ps,T=T1):
    lo=F(-10);hi=F(10)
    def impose(c,d):
        nonlocal lo,hi
        if c>0:lo=max(lo,d/c)
        elif c<0:hi=min(hi,d/c)
        elif d>0:return False
        return lo<=hi
    for m,h in STRIPS:
        lo=max(lo,m-h);hi=min(hi,m+h)
    if lo>hi:return None
    for t,h in product((a,b),(F(0),H)):
        w=1-2*t
        for m,k in STRIPS:
            if not impose(w,m*w-k+2*s*h) or not impose(-w,-m*w-k-2*s*h):return None
        for x,y in ps:
            c1=t*x;d1=t*y-s*h*x
            for u,v in ps:
                c=c1+(1-t)*u;d=d1+(1-t)*v+s*h*u-2*T
                if not impose(c,d):return None
    return lo,hi
def verify_central(ps):
    stack=[(F(0),F(1,2),0)];leaves=[];nodes=depth=0
    while stack:
        a,b,d=stack.pop();nodes+=1;depth=max(depth,d);H=maxh(a,b)
        sol=None
        for s in (1,-1):
            q=interval(a,b,H,s,ps)
            if q is not None:
                sol=s,(q[0]+q[1])/2;break
        if sol is not None:
            leaves.append((a,b,H,*sol));continue
        assert d<20,(a,b,H,d)
        c=(a+b)/2;stack.extend([(a,c,d+1),(c,b,d+1)])
    print('CENTRAL PASS',nodes,'nodes',len(leaves),'leaves','depth',depth,'T',T1)
    return leaves
def verify_product(cells,ps,A):
    M=(A-2*T1)/2
    stack=[(a,b,F(0),H,s,z,0) for a,b,H,s,z in cells]
    nodes=leaves=outside=depth=0
    while stack:
        a,b,c,d,s,z,k=stack.pop();nodes+=1;depth=max(depth,k)
        H=maxh(a,b)
        if c>H:outside+=1;continue
        d=min(d,H)
        def L1(p,t,h):x,y=p;return t*(y-z*x)-s*h*x
        def L2(p,t,h):x,y=p;return (1-t)*(y-z*x)+s*h*x
        ts=(a,(a+b)/2,b);hs=(c,(c+d)/2,d)
        p1=sorted(ps,key=lambda p:L1(p,ts[1],hs[1]),reverse=True)[:4]
        p2=sorted(ps,key=lambda p:L2(p,ts[1],hs[1]),reverse=True)[:4]
        good=False
        for p in p1:
            if min(L1(p,t,h) for t in (a,b) for h in (c,d))<0:continue
            for q in p2:
                if min(L2(q,t,h) for t in (a,b) for h in (c,d))<0:continue
                V=[[L1(p,t,h)*L2(q,t,h)-M*h for h in hs] for t in ts]
                if all(v>=0 for r in tensor(V) for v in r):good=True;break
            if good:break
        if good:leaves+=1;continue
        assert k<28,(a,b,c,d,s,z,k)
        if b-a>=d-c:
            m=(a+b)/2;stack.extend([(a,m,c,d,s,z,k+1),(m,b,c,d,s,z,k+1)])
        else:
            m=(c+d)/2;stack.extend([(a,b,c,m,s,z,k+1),(a,b,m,d,s,z,k+1)])
    print('PRODUCT PASS',nodes,'nodes',leaves,'leaves',outside,'outside','max depth',depth)
if __name__=='__main__':
    ps,A=verify_polygon();cells=verify_central(ps);verify_product(cells,ps,A)
