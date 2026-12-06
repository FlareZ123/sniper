#!/usr/bin/env python3
"""Exact coefficient checks for the general prescribed-even-degree results.
No numerical optimization: kernel recursion, inverse spherical moment identity,
binary sextic constants, and support-path weighted SOS budgets.
"""
from fractions import Fraction as F
from math import comb, factorial, ceil, prod
from collections import Counter, defaultdict
from functools import lru_cache

@lru_cache(None)
def partitions(n, top=None):
    if n==0:return ((),)
    if top is None:top=n
    return tuple((a,)+p for a in range(min(n,top),0,-1) for p in partitions(n-a,a))

def fall(a,j):return prod(a-i for i in range(j))
def rise(a,j):return prod(a+i for i in range(j))

def target(k,r,s):
    s0=ceil(F(k,r-1))
    if s>=s0:
        a=[1]*s; rem=k-s
        for i in range(s):
            d=min(r-2,rem);a[i]+=d;rem-=d
        assert rem==0
        return tuple(sorted(a,reverse=True))
    b=k-(s-1)*(r-1)
    a=[r-1]*(s-1)
    if b==r:
        assert s>=2
        b+=1;a[-1]-=1
    assert b>=r+1 and all(1<=x<r for x in a)
    return (b,)+tuple(a)

def generator(k,r,m,s):
    lead=target(k,r,s);s0=ceil(F(k,r-1))
    if s>=s0:return {lead:F(1)}
    b=lead[0]; tail=lead[1:]; out={};c=F(1);j=0
    while True:
        p=tuple(sorted((b,)+(r,)*j+tail,reverse=True))
        assert len(p)<=s0<=m and p not in out
        out[p]=c
        if b<=r:break
        mu=tuple(sorted((b-r,)+(r,)*j+tail,reverse=True))
        assert len(mu)<m
        c*=-F(comb(2*b,2*r)*mu.count(b-r),m-len(mu))
        b-=r;j+=1
    return out

def kernel_check(k,r,m,H):
    assert all(sum(p)==k and len(p)<=m for p in H)
    mus=set()
    for p in H:
        for i,a in enumerate(p):
            if a>=r:
                q=list(p);q[i]-=r;mus.add(tuple(sorted((x for x in q if x),reverse=True)))
    for q in mus:
        val=F(0)
        for i,a in enumerate(q):
            z=list(q);z[i]+=r;z=tuple(sorted(z,reverse=True))
            val+=comb(2*(a+r),2*r)*H.get(z,0)
        if len(q)<m:
            val+=(m-len(q))*H.get(tuple(sorted(q+(r,),reverse=True)),0)
        assert val==0,(k,r,m,q,H,val)

def path_domination(a,b,epsilon):
    """Returns a rational target coefficient and a path certificate.
    At each step A t^alpha <=SOS A*C t^next + A/(4C) R1.
    """
    assert sum(a)==sum(b) and all(bool(x)==bool(y) for x,y in zip(a,b))
    L=sum(max(0,x-y) for x,y in zip(a,b)); a=list(a);A=F(1);spent=F(0);steps=[]
    while tuple(a)!=tuple(b):
        i=next(i for i in range(len(a)) if a[i]<b[i]);j=next(i for i in range(len(a)) if a[i]>b[i])
        p=a.copy();p[i]+=1;p[j]-=1
        q=a.copy();q[i]-=1;q[j]+=1
        assert min(p)>=0 and min(q)>=0 and all(p[l]+q[l]==2*a[l] for l in range(len(a)))
        C=max(F(1),A*L/(4*epsilon));spent+=A/(4*C)
        steps.append((tuple(a),tuple(p),tuple(q),A,C));A*=C;a=p
    assert spent<=epsilon and len(steps)==L
    return A,spent,steps

def check_inversion(k,r,m):
    A=F(k)+F(m,2);fallk=fall(k,r)
    a=[(-1)**(r-l)*F(factorial(2*r),factorial(2*l)*factorial(r-l)*4**(r-l))*rise(A,l)/fallk for l in range(r+1)]
    for j in range(r+1):
        val=sum(a[l]*F(factorial(2*l),factorial(2*j)*4**(l-j)*factorial(l-j))*fall(k,j)/rise(A,l) for l in range(j,r+1))
        assert val==int(j==r),(k,r,m,j,val)
    assert a[r]>0
    rr=[F((2*(r-d+1))*(2*(r-d+1)-1),4*d)/(A+r-d) for d in range(1,r+1)]
    assert all(abs(a[r-d]/a[r-d+1])==rr[d-1] for d in range(1,r+1))
    assert all(x>y for x,y in zip(rr,rr[1:]))
    if 2*k>= (r*(2*r-1)-1)*m-2*r+2:
        assert rr[0]*m<=1

def rho(k,j):return F(fall(k,j),rise(k+1,j))

def check_binary():
    rows=[(5,F(5,7),F(1,2),F(9,10),F(7,25)),
          (6,F(13,16),F(5,7),F(91,100),F(3,10)),
          (7,F(13,16),F(5,7),F(117,140),F(12,49)),
          (8,F(1),F(1),F(27,28),F(33,112))]
    for k,c2,c3,A,B in rows:
        assert A==F(3,5)*c2/rho(k,2)
        assert B==F(1,10)*c3/rho(k,3)
        assert 0<2*B<=A<1
    print('binary sextic constants PASS',[(k,str(A),str(B)) for k,_,_,A,B in rows])

if __name__=='__main__':
    count=0
    for r in range(3,13):
        for k in range(r+1,4*r+9):
            s0=ceil(F(k,r-1))
            for m in [s0,s0+2]:
                for s in range(1,min(k,m)+1):
                    H=generator(k,r,m,s);kernel_check(k,r,m,H);count+=1
    print('higher-axis generator PASS',count)
    n=0
    for r in range(2,11):
        for m in range(2,12):
            for k in [r+1,r+5,max(r+1,ceil(F((r*(2*r-1)-1)*m-2*r+2,2)))]:
                check_inversion(k,r,m);n+=1
    print('inverse spherical moment PASS',n)
    check_binary()
    n=0
    for k in range(3,14):
        pp=partitions(k)
        for a in pp:
            for b in pp:
                if len(a)==len(b):
                    path_domination(a,b,F(1,17));n+=1
    print('rational SOS path budgets PASS',n)
