#!/usr/bin/env python3
"""Exact cap-six certificate for (10,5,1^6)/(3).

Independent order-polynomial computation from linear-extension descents of
three chains, and a second literal weak-label count. No external packages.
"""
from collections import defaultdict, Counter
from math import comb, factorial, prod

R=S=7
M=4
N=R+S+M
K=6

def word(shifts):
    p=[1]
    for a in shifts:
        q=[0]*(len(p)+1)
        for j,c in enumerate(p):
            q[j]+=a*c
            q[j+1]+=c
        p=q
    return p

def descents():
    # Naturally label the T chain first, L second, and core C third.
    # A C step requires L1, and its third/fourth cell requires T1/T2.
    dp={(0,0,0,3):Counter({0:1})}
    for i in range(8):
        for j in range(8):
            for k in range(5):
                for last in range(4):
                    src=dp.get((i,j,k,last),{})
                    nxt=[]
                    if i<7: nxt.append((i+1,j,k,0))
                    if j<7: nxt.append((i,j+1,k,1))
                    if k<4 and j>=1 and i>=max(0,k-1): nxt.append((i,j,k+1,2))
                    for u in nxt:
                        dest=dp.setdefault(u,Counter())
                        down=int(last!=3 and last>u[3])
                        for d,n in src.items(): dest[d+down]+=n
    return [sum(dp.get((7,7,4,x),{}).get(d,0) for x in range(3)) for d in range(N)]

def scaled_order_poly(a):
    # Every weak order map has a unique linear extension obtained by sorting
    # values and using natural labels to break ties. At each descent the
    # values must increase strictly. N! * binom(t+N-1-d,N) = prod(t+i-d).
    p=[0]*(N+1)
    for d,c in enumerate(a):
        for j,v in enumerate(word(range(-d,N-d))):p[j]+=c*v
    return p

def literal(t):
    # y1<=y2<=y3<=y4 are the four core labels in the second row, cols 2..5.
    def F(a,x):return comb(x+a-1,a) if x>0 else 0
    return sum((F(7,t)-F(7,t-y3)-y3*F(6,t-y4))*(F(7,t)-F(7,t-y1))
        for y1 in range(1,t+1) for y2 in range(y1,t+1)
        for y3 in range(y2,t+1) for y4 in range(y3,t+1))

def divide(f,a):
    q=[0]*(len(f)-1)
    q[-1]=f[-1]
    for j in range(len(q)-2,-1,-1):q[j]=f[j+1]-a*q[j+1]
    return q,f[0]-a*q[0]

def radix(n,K,g):
    assert n>=0 and K>=2 and g>=1
    q,n=divmod(n,K**g)
    if q:yield q,(K,)*g
    for j in range(g):
        n,a=divmod(n,K)
        if a:yield 1,(K,)*j+(a,)+(1,)*(g-j-1)
    assert n==0

def carry(f,K):
    d=len(f)-1;p=list(f);z={}
    for a in range(d+1):
        q=p[a]
        if q:
            z[a,d-a]=q
            for j in range(a,d+1):p[j]-=q*comb(d-a,j-a)
    assert not any(p)
    # K(t+1) = (K-1)t+(t+K). Integer carries reduce # of unit shifts.
    for b in range(d,0,-1):
        for a in range(d-b+1):
            q,r=divmod(z.get((a,b),0),K)
            if q:
                z[a+1,b-1]=z.get((a+1,b-1),0)+(K-1)*q
                z[a,b-1]=z.get((a,b-1),0)+q
            if r:z[a,b]=r
            else:z.pop((a,b),None)
    return z

def val(f,t):return sum(c*t**j for j,c in enumerate(f))

def construct():
    a=descents();p=scaled_order_poly(a)
    assert all(val(p,t)==factorial(N)*literal(t) for t in range(1,N+2))
    f=p[:]
    for k in range(R):
        f,e=divide(f,k);assert e==0
    assert f==[45722880,17994521952,99498724920,244512852696,345774337650,
        305916271416,174338432730,64478659608,15313768470,2247277032,
        185134950,6538896]
    d=len(f)-1
    assert [(k,v) for k,v in carry(f,K).items() if v<0]==[((11,0),-5)]
    # Spend the signed endpoint -K with nonnegative words having a zero
    # shift. This leaves constant coefficient intact. The residual is
    # divisible by t+K, and the degree-ten carry now succeeds.
    endpoint=(-1)**d*val(f,-K)
    assert endpoint==228614400 and endpoint%K==0
    cert=[];v=f[:]
    for m,shifts in radix(endpoint//K,K,d-1):
        shifts=(0,)+tuple(K-a for a in shifts)
        cert.append((m,shifts))
        v=[x-m*y for x,y in zip(v,word(shifts))]
    q,rem=divide(v,K);assert rem==0
    z=carry(q,K);assert all(v>=0 for v in z.values())
    cert.extend((v,(K,)+(0,)*a+(1,)*b+(K,)*(d-1-a-b))
        for (a,b),v in z.items() if v)
    assert len(cert)==52 and len(set(tuple(sorted(xs)) for _,xs in cert))==52
    assert all(v>0 and len(xs)==d and min(xs)>=0 and max(xs)<=K for v,xs in cert)
    # Verify both quotient and full polynomial by independent recombination.
    assert [sum(v*word(xs)[j] for v,xs in cert) for j in range(d+1)]==f
    assert [sum(v*word(tuple(range(R))+xs)[j] for v,xs in cert) for j in range(N+1)]==p
    assert val(p,-K)==0
    return a,p,f,cert

if __name__=='__main__':
    a,p,f,c=construct()
    print('PASS literal evaluations',N+1,'descent distribution',a,'linear extensions',sum(a))
    print('PASS sharp cap',K,'exact full polynomial',p,'distinct positive words',len(c),'multiplicity sum',sum(v for v,_ in c))
