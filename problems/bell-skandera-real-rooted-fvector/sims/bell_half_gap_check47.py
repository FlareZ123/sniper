#!/usr/bin/env python3
"""Independent exact Bell--Skandera verification, based on the uniform half-gap.
Python stdlib only. No imports from the author or reviewer B checkers.
Usage: python bell_half_gap_check47.py ranks 14 399
       python bell_half_gap_check47.py small 3 13
The analytic argument covers all d >= 400; rank 1 and d <= 2 are elementary.
"""
from fractions import Fraction as F
from math import comb as C, isqrt, gcd, lcm
from functools import lru_cache
import sys

# Integer upper enclosure of ln(x), scaled by Q. For 1 <= x <= 2,
# t=(x-1)/(x+1) <= 1/3. Use 12 atanh terms and the geometric tail.
Q=1<<50

def ceildiv(n,d): return -(-n//d)

@lru_cache(maxsize=131072)
def mantissa_upper(z):
    # z=ceil(Q*t); replace t by this upper enclosure in every positive term.
    return sum(ceildiv(2*z**(2*j+1),(2*j+1)*Q**(2*j)) for j in range(12)) + ceildiv(18*z**25,200*Q**24)

L2=mantissa_upper(ceildiv(Q,3))

def logup(n,d):
    assert n>=d>0
    sh=n.bit_length()-d.bit_length()
    if n < d<<sh: sh-=1
    den=d<<sh
    assert den<=n<=2*den
    return sh*L2+mantissa_upper(ceildiv(Q*(n-den),n+den))

def lower(d,i,B,T):
    if i==0 or i==d:return 1
    r=min(i,d-i)
    N=B*B*5**r;D=4**r
    v=isqrt(N//D)
    if v*v*D<N:v+=1
    if d>=5:v=max(v,ceildiv(B*T,d))
    return v

def trace(d):return 17719*d//10000+1 if d>=5 else d

# With the proved half gap, e(1-q)<3/2, so the complete leading interval
# set is finite and strictly smaller than the author's original domain.
def cap(d,i):
    k=d-i
    q=F(k,i)*sum((F(1,k+j) for j in range(1,i+1)),F())
    t=F(3,2)/(1-q)
    return ceildiv(t.numerator,t.denominator)-1

def kk(i,a):
    out=0
    while a:
        assert i>0
        l=i; r=i+1
        while C(r,i)<=a:r*=2
        while r>l+1:
            mid=(r+l)//2
            if C(mid,i)<=a:l=mid
            else:r=mid
        a-=C(l,i);out+=C(l,i+1);i-=1
    return out

# Exact independent support point for any rational nonnegative slope.
# Direct digit sum, no grouped hull arithmetic or approximate logarithms.
def support(i,m,s):
    h=m-i
    a=C(m,i);b=C(m,i+1);nxt=None
    for j in range(1,i):
        g=min(h,s.numerator*j//s.denominator)
        a+=C(j+g,j);b+=C(j+g,j+1)
        if g<h:
            t=F(g+1,j)
            if nxt is None or t<nxt:nxt=t
    return a,b,nxt

def line(i,m,a):
    L=C(m,i);K=C(m,i+1)
    if a<=L+i-1:return L,K,F(0)
    # Distinct slopes differ by >=1/(i-1)^2. Search a fixed finer grid.
    D=2*i*i;lo=0;hi=(m-i)*D
    while hi-lo>1:
        mid=(lo+hi)//2
        if support(i,m,F(mid,D))[0]<a:lo=mid
        else:hi=mid
    x,y,t=support(i,m,F(lo,D))
    assert t is not None
    u,v,_=support(i,m,t)
    assert x<a<=u and F(v-y,u-x)==t
    return x,y,t

# Newton and trace necessary conditions, exact powers (not logs).
def newton_mask(d,i,B,T,a,b):
    k=d-i
    r=F((i+1)*b,k*a)
    n,z=r.numerator,r.denominator
    mask=0
    if B*n**i>a*z**i:mask|=1
    if B*T*n**(i-1)>a*d*z**(i-1):mask|=2
    return mask

# The reciprocal saddlepoint inequality with the rigorous rational bound
# log(1+1/R) >= 1/(R+1) and upper bounds on both subtracted logs.
def saddle(d,i,A,R):
    k=d-i
    u=F(logup(A.numerator,A.denominator),Q*i)
    v=F(logup(d+1,i+1),Q)
    rhs=F(11*d,8)+F(3*d,4)/(R+1)-F(3*d,2)*(u+v)
    return k*(R+1)<rhs

def interval(d,i,m,B,T,l,r):
    stack=[(l,r)];nodes=0
    while stack:
        l,r=stack.pop();nodes+=1
        if l==r:
            b=kk(i,l)+1
            if newton_mask(d,i,B,T,l,b):continue
            if i>d//2 and saddle(d,i,F(l,B),F(l,b)):continue
            return (l,b),nodes
        a0,b0,s=line(i,m,(l+r)//2)
        bl=F(b0+1)+s*(l-a0);br=F(b0+1)+s*(r-a0)
        if bl<=0 or br<=0:bl=br=F(C(m,i+1)+1)
        # Same convex upper function must be strictly below the affine line
        # at both endpoints.  Crossing alternatives are NOT combined.
        if newton_mask(d,i,B,T,l,bl)&newton_mask(d,i,B,T,r,br):continue
        if i>d//2 and saddle(d,i,F(r,B),max(F(l,bl),F(r,br))):continue
        mid=(l+r)//2
        stack.append((mid+1,r));stack.append((l,mid))
    return None,nodes

def scan(d):
    T=trace(d);st=[0,0,0,0]
    for i in range(2,d):
        k=d-i
        if i<=d//2 and i>49:continue
        B=C(d,i);amin=lower(d,i,B,T)
        for e in range(1,cap(d,i)+1):
            m=d+e-1;h=m-i
            l=max(amin,C(m,i));r=C(m+1,i)-1
            if l>r:continue
            st[0]+=1
            lam=F(2*h-1,2)
            # Uniform ratio lower bound applies by the new unbounded theorem.
            q=lam/k
            n,z=q.numerator,q.denominator
            if B*n**i>r*z**i or B*T*n**(i-1)>r*d*z**(i-1):continue
            if i>d//2 and saddle(d,i,F(r,B),F(i+1,1)/lam):continue
            # k=1 direct reciprocal norm / disjoint top faces.
            if k==1 and F(11,8)-F(3*logup(r,B),2*Q*i)>=1:continue
            st[1]+=1
            res,ct=interval(d,i,m,B,T,l,r);st[2]+=ct
            if res:
                print('BAD',d,i,m,res,flush=True)
                st[3]+=1;return st
    return st

# Independently test simple real-rootedness with a Sturm chain over Q.
# Coefficients are in decreasing powers. Positive primitive normalization
# preserves the signs at +/-infinity and avoids large intermediate fractions.
def primitive(p):
    p=list(p)
    while p and not p[0]:p.pop(0)
    if not p:return ()
    den=lcm(*(x.denominator if isinstance(x,F) else 1 for x in p))
    v=[int(x*den) for x in p]
    g=gcd(*v)
    return tuple(x//g for x in v)

def negrem(p,q):
    p=list(map(F,p));q=list(map(F,q))
    while p and len(p)>=len(q):
        c=p[0]/q[0]
        for j in range(len(q)):p[j]-=c*q[j]
        while p and not p[0]:p.pop(0)
    return primitive(-x for x in p)

def variation(s):return sum(a!=b for a,b in zip(s,s[1:]))

@lru_cache(maxsize=200000)
def strictly_real(p):
    p=primitive(p);n=len(p)-1
    if n<=1:return True
    if n==2:return p[1]*p[1]>4*p[0]*p[2]
    q=primitive(p[j]*(n-j) for j in range(n))
    chain=[p,q]
    while len(q)>1:
        r=negrem(p,q)
        if not r:return False # not squarefree
        chain.append(r);p,q=q,r
    plus=[v[0]>0 for v in chain]
    minus=[v[0]*(-1)**(len(v)-1)>0 for v in chain]
    return variation(minus)-variation(plus)==n

def deriv(j,s):return tuple(C(j+r,j)*v for r,v in reversed(tuple(enumerate(s))))

def small(d):
    B=[C(d,j) for j in range(d+1)];T=trace(d)
    mn=[lower(d,i,B[i],T) for i in range(d+1)]
    st=[0,0,0,0]
    def back(j,s):
        st[2]+=1
        if j==0:return s
        a,b=s[:2]
        up=a*a*B[j-1]*B[j+1]//(b*B[j]*B[j])
        if j==1:up=min(up,1)
        for c in range(mn[j-1],up+1):
            t=(c,)+s
            if strictly_real(deriv(j-1,t)):
                r=back(j-1,t)
                if r:return r
        return None
    def forward(i,j,s):
        if j==d:
            if s[-1]==1 and s[-2]<T:return None
            if strictly_real(deriv(i,s)):
                st[1]+=1;return back(i,s)
            return None
        a,b=s[-2:]
        up=b*b*B[j-1]*B[j+1]//(a*B[j]*B[j])
        for c in range(mn[j+1],up+1):
            if c**(d-j)*B[j]**(d-j-1)<b**(d-j-1)*B[j+1]**(d-j):continue
            r=forward(i,j+1,s+(c,))
            if r:return r
        return None
    for i in range(2,d):
        for e in range(1,cap(d,i)+1):
            m=d+e-1
            for a in range(max(mn[i],C(m,i)),C(m+1,i)):
                b=max(kk(i,a)+1,mn[i+1])
                while not newton_mask(d,i,B[i],T,a,b):
                    st[0]+=1
                    r=forward(i,i+1,(a,b))
                    if r:
                        print('BAD',d,i,r,flush=True);st[3]+=1;return st
                    b+=1
    return st

if __name__=='__main__':
    mode,lo,hi=sys.argv[1:];lo,hi=int(lo),int(hi)
    assert mode in ('ranks','small')
    total=[0,0,0,0]
    for d in range(lo,hi+1):
        st=(scan if mode=='ranks' else small)(d)
        total=[a+b for a,b in zip(total,st)]
        if mode=='small' or d%10==0 or d==hi:print(d,st,total,flush=True)
        if st[3]:sys.exit(1)
    print('PASS',mode,lo,hi,total,flush=True)
