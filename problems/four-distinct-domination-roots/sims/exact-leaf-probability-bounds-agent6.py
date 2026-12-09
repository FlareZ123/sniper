#!/usr/bin/env python3
# Exact rational outer-polytope certificate. See accompanying proof.
from fractions import Fraction as F
from functools import lru_cache

def af(a=0,b=0,c=0): return tuple(map(F,(a,b,c)))
def add(*v):return tuple(sum(s,F(0)) for s in zip(*v))
def mul(q,v):return tuple(q*x for x in v)
def neg(v):return mul(-1,v)
def sub(v,w):return add(v,neg(w))
R,W,I=af(1,0,0),af(0,1,0),af(0,0,1)

@lru_cache(None)
def series(z):
    assert 1<=z<=2
    t=(z-1)/(z+1);v=t;lo=F(0)
    for i in range(24):
        lo+=2*v/(2*i+1);v*=t*t
    return lo,lo+2*v/(49*(1-t*t))

@lru_cache(None)
def bounds(z):
    z=F(z);assert z>0;k=0;S=10**12
    while z<1:z*=2;k-=1
    while z>2:z/=2;k+=1
    a,b=series(z);c,d=series(F(2))
    a+=k*(c if k>=0 else d);b+=k*(d if k>=0 else c)
    return F((a*S).__floor__(),S),F((b*S).__ceil__(),S)

def lf(*terms):
    # Coefficientwise lower bounds: exact grouping first, r,w>=0.
    grouped={};out=[F(0)]*3
    for v,z in terms:z=F(z);grouped[z]=add(grouped.get(z,af()),v)
    for z,v in grouped.items():
        if z==1 or not any(v):continue
        lo,hi=bounds(z)
        for i,k in enumerate(v):out[i]+=k*(lo if k>=0 else hi)
    return tuple(out)

def clip(P,f):
    a,b,c=f;out=[]
    for p,q in zip(P,P[1:]+P[:1]):
        u=a*p[0]+b*p[1]+c;v=a*q[0]+b*q[1]+c
        if u<=0:out.append(p)
        if (u>0)!=(v>0):
            t=u/(u-v);out.append(tuple(x+t*(y-x) for x,y in zip(p,q)))
    ret=[]
    for p in out:
        if not ret or p!=ret[-1]:ret.append(p)
    if len(ret)>1 and ret[0]==ret[-1]:ret.pop()
    return ret

X=[F(x) for x in [F(1,16),F(1,8),F(1,4),F(1,2),F(3,4),1,F(3,2),2,3,4,6,8,10,12,16,24,32,64,128]]
V=[F(x) for x in [0,F(1,32),F(1,16),F(1,8),F(1,6),F(1,4),F(1,3),F(1,2),F(2,3),1]]
Y=[F(x) for x in [F(1,32),F(1,16),F(1,8),F(1,4),F(1,2),1,2,4,8]]

def test(A,b,c,cubic=False,detail=False):
    # cubic=True: A is the x^2 coefficient of the irreducible cubic.
    if cubic:
        d=A-3;n=af(0,0,A);g=af(0,0,d);L=af(0,0,A*(A-1)//2-b)
        z=af(0,0,F(d-d**3+3*d*(b-2*A+3)-3*(c-b+A-1),3))
    else:
        C=A*(A-1)//2;lam=b*(b-1)//2-c;s=2-b;v=1-b+c
        n=af(A,0,b);g=af(A-1,0,b-2);L=af(C,0,lam)
        z=af(-F(A*(A-1)*(A-2),3),0,F(s**3-s-3*v*s,3))
    t=sub(sub(n,g),L);h=add(t,W);p=sub(g,W);e=sub(L,p);M=sub(mul(2,sub(h,z)),e)
    a2=(A==2 and not cubic);line=a2 or cubic
    P=[(F(0),F(0)),(F(0),F(100))] if line else [(F(0),F(0)),(F(100),F(0)),(F(100),F(100)),(F(0),F(100))]
    def apply(f):
        nonlocal P
        if a2:f=af(0,f[1],f[2]) # exact r cancellation for all retained inequalities
        P=clip(P,f)
        return bool(P) and (line or max(r for r,w in P)>0)
    cons=[neg(t),neg(e),sub(mul(5,W),mul(2,h)),sub(add(z,e),h),neg(M)]
    if not a2:cons.extend([neg(g),neg(L),neg(p),sub(mul(2,g),n)])
    for f in cons:
        if not apply(f):return None
    BS=[sub(mul(2*v,e),mul(v*v,M)) for v in V]
    BS += [mul(F(1,m*(m+1)),sub(mul(2*m+1,e),M)) for m in range(1,33 if cubic else 9)]
    for B in BS:
        if not a2 and not apply(sub(B,p)):return None
        if not apply(sub(B,e)):return None
    minterms=[(I,c)] if cubic else [(R,A),(I,c)]
    for B in BS:
        if not apply(lf(*minterms,(sub(B,p),2),(neg(h),F(429,250)))):return None
    for y in Y:
        for B in BS:
            if not apply(lf(*minterms,(sub(B,p),2),(neg(h),1+y),(W,y))):return None
    for x in X:
        y=x+1;T=x+2;Q=x*x+3*x+1;Z=y-1/y**2;J=Q/(T*y)
        q=x**3+A*x*x+b*x+c if cubic else x*x+b*x+c
        terms=[(I,q)] if cubic else [(R,x+A),(I,q)]
        assert Z>0 and q>0 and J<1
        if not apply(lf(*[(neg(v),z) for v,z in terms],(neg(W),x),(p,T),(e,Q/T),(h,Z))):return None
        for zz in ([1,2,4,8,16,32,64,128] if cubic else [1]):
            for B in BS:
                if not apply(lf(*terms,(W,x),(neg(p),T),(neg(e),y),(neg(h),1+x*zz),(W,zz),(neg(B),J))):return None
    return P if detail else True

if __name__=='__main__':
    low=[]
    for b in range(-4,2):
        for lam in range(3*b-10,3):
            c=b*(b-1)//2-lam
            if 4*c>b*b and (c-b)%2==0 and test(2,b,c):low.append((b,c))
    print('A=2 trace<=1:',sorted(low),flush=True)
    assert sorted(low)==[(1,1),(1,3),(1,5)]
    high=[];total=0
    for b in range(-6,4):
        for c in range(1,15-b):
            if (c-b)%2 or 4*c<=b*b or (b,c)==(3,3):continue
            cap=30 if b<=1 else (158 if b==2 else 160)
            for A in range(4,cap+1,2):
                total+=1
                if test(A,b,c):high.append((A,b,c))
    print('A>=4 bounded cases:',total,sorted(high),flush=True)
    assert total==1596 and sorted(high)==[(4,2,2),(6,2,2)]
    cases=[(4,4,2),(4,5,3),(4,5,5),(5,8,5),(5,8,7),(5,9,8)]
    cubic=[t for t in cases if test(*t,cubic=True)]
    print('cubic survivors:',cubic,flush=True)
    assert cubic==[(4,4,2),(4,5,3),(5,8,5),(5,9,8)]
