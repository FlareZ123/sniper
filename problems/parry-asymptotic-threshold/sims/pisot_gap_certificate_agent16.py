#!/usr/bin/env python3
"""Exact finite coefficient certificates for the all-p Pisot gap family.

No numerical roots, external package or unbounded parameter loop is used.
Polynomial tuples are coefficients in u=p-8, low degree first.
"""
from fractions import Fraction
from math import gcd
from functools import reduce


def add(a,b):
    z=[0]*max(len(a),len(b))
    for i,x in enumerate(a): z[i]+=x
    for i,x in enumerate(b): z[i]+=x
    while len(z)>1 and z[-1]==0: z.pop()
    return tuple(z)


def scale(a,k): return tuple(k*x for x in a)


def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    while len(z)>1 and z[-1]==0: z.pop()
    return tuple(z)


def sub(a,b): return add(a,scale(b,-1))


def lengths(t,nmax):
    d=len(t)-1; m=d+1
    c=t[1:d]+[t[0]]
    P=[(1,)];Q=[(0,)]
    for n in range(1,nmax+1):
        x=(int(n<m),); y=(0,)
        for j in range(1,min(n,m)+1): x=add(x,mul(t[j-1],P[n-j]))
        for j in range(1,n+1): y=add(y,mul(c[(j-1)%d],P[n-j]))
        P.append(x);Q.append(y)
    return P,Q


def cert_p_ge_8():
    P,Q=lengths([(8,1),(7,1),(1,),(7,1),(5,1)],10)
    den=P[5]; num=Q[5]
    for n in range(11):
        w=sub(mul(num,P[n]),mul(Q[n],den))
        if n==5: assert w==(0,); continue
        if n>=6: w=sub(w,scale(den,2))
        assert min(w)>0,(n,w)
        print('p>=8',n,'degree',len(w)-1,'mincoef',min(w),'constant',w[0])
    # W_n >= 2*den propagates because 2*(sum(t)-1)>=max forcing.
    # 2*(4p-5)-(4p-1)=4p-9>0 for p>=8.
    assert sub(scale((27,4),2),(31,4))==(23,4)


def cert_p7():
    P,Q=lengths([(7,),(6,),(1,),(6,),(4,)],18)
    den=P[13][0];num=Q[13][0]
    assert (num,den)==(327425419157,409037404538)
    for n in range(19):
        w=num*P[n][0]-Q[n][0]*den
        if n==13: assert w==0
        elif n>=14: assert w>2*den
        else: assert w>0
        print('p=7',n,w)
    assert 2*(4*7-5)>4*7-1


def schur_count(f):
    # The manuscript independently excludes every unit-circle root.
    n=len(f)-1
    if n==0: return 0
    a,b=f[0],f[-1]
    assert abs(a)!=abs(b)
    g=[a*x-b*y for x,y in zip(f,reversed(f))]
    assert g[-1]==0
    g.pop(); z=reduce(gcd,g)
    g=[x//z for x in g]
    count=schur_count(g)
    return 1+count if abs(a)>abs(b) else n-1-count


def periodic(p):
    mean=Fraction(15*p-5,4*(4*p-5)); alt=Fraction(p-3,4)
    k=2*p-4; u=-Fraction(p-1,2*(1+k*k)); v=k*u
    K=[mean+alt+u,mean-alt+v,mean+alt-u,mean-alt-v]
    y=[4*p-1,4*p-2,3*p,4*p-2]; a=[p-2,2*p-3,p-1,1]
    for i in range(4): assert sum(a[j]*K[(i-j)%4] for j in range(4))==y[i]
    return K


if __name__=='__main__':
    cert_p_ge_8(); cert_p7()
    assert schur_count([1,-3,-2,-1,-2,0])==4
    assert periodic(7)==[Fraction(4779,2323),Fraction(-488,2323),Fraction(4917,2323),Fraction(892,2323)]
    print('Schur and periodic arithmetic PASS; all finite obligations PASS')
