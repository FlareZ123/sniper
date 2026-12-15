"""Exact scalar checks of the tangent-free normalized concavity theorem."""
from fractions import Fraction as F
from math import prod
from collections import defaultdict
from ambient_reconstruction78 import G,K,P,ambient,u,direct

def tails(n,b,i,q):
    if b==1:return F(1)
    if min(i,n-i)<b:return F(0)
    return F(1,q**(b*(b-1)))*prod((1-F(q**l,q**i))*(1-F(q**l,q**(n-i))) for l in range(1,b))/prod((1-F(1,q**l))**2 for l in range(1,b))

def check_arithmetic(q,n):
    count=0
    for i in range(1,n):
        for b in range(1,min(i,n-i)+1):
            c=2*tails(n,b,i,q)-tails(n,b,i-1,q)-tails(n,b,i+1,q)
            if i>=2 and n-i>=2:assert c>=0
            count+=1
        if 2<=i<n//2:
            assert 2*tails(n,i,i,q)-tails(n,i,i+1,q)>=q*tails(n,i+1,i+1,q)
            count+=1
        if 1<=i<=n//2:
            for b in range(1,i+1):
                assert tails(n,b,i,q)-tails(n,b+1,i,q)==-F(G(n,b,q)*K(n,b,i,q),P(n,q)[i])
                count+=1
    if n>=4:
        a=lambda w:F(G(n-1,w,q)*u(n-w,q),u(n,q))
        mult=q if q>=3 else F(1,q)
        assert a(1)-mult*a(2)>=tails(n,2,2,q)
        count+=1
    return count

def polynomial(q,n,E):
    y=[sum(E[b]*K(n,b,i,q) for b in range(n+1)) for i in range(n+1)]
    f=[F(y[i],P(n,q)[i]) for i in range(n+1)]
    assert all(v>0 for v in y),(q,n,E,y)
    assert all(2*f[i]>=f[i-1]+f[i+1] for i in range(1,n)),(q,n,E,f)
    assert all(y[i]**2>y[i-1]*y[i+1] for i in range(1,n)),(q,n,E,y)
    return y

def no_tangent(q,n,E):
    _,spaces=ambient(q,n)
    return all((E&T).bit_count()!=1 for d,T in spaces if d==2)

def counts(q,n,E):
    e=[0]*(n+1)
    for d,T in ambient(q,n)[1]:e[d]+=int(E&T==0)
    return e

def check_geometries():
    total=0
    for q,n in ((2,3),(2,4),(3,3)):
        points,spaces=ambient(q,n);N=len(points)
        tally=0
        for E in range(1<<N):
            if not no_tangent(q,n,E):continue
            if any(d==n-1 and E&T==E for d,T in spaces):continue
            e=counts(q,n,E);polynomial(q,n,e)
            assert direct(q,n,E) is not None
            tally+=1
        print('exhaustive tangent-free',q,n,tally)
        total+=tally
    profiles=0
    for q in (2,3,4,5,7):
        for n in range(2,26):
            for a in range(n):
                if q==2:
                    polynomial(q,n,[G(a,b,q) for b in range(n+1)]);profiles+=1
                else:
                    for c in range(a+1):
                        for d in range(max(0,a+c-n),c+1):
                            polynomial(q,n,[G(a,b,q)+G(c,b,q)-G(d,b,q) for b in range(n+1)]);profiles+=1
    print('structured profiles',profiles,'actual exhaustive',total)

if __name__=='__main__':
    print('universal arithmetic checks',sum(check_arithmetic(q,n) for q in (2,3,4,5,7,11) for n in range(2,41)))
    check_geometries();print('PASS')
