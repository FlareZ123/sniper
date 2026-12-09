#!/usr/bin/env python3
"""Exact certificate for Theta(4,4,5): Python standard library only."""
from fractions import Fraction as Q
from math import comb, factorial


def C(n, j):
    return comb(n, j) if 0 <= j <= n else 0


# h(y)=(1+y)^12-2(1+y)^4-(1+y)^5+(1+y)+1.
h = [C(12,j)-2*C(4,j)-C(5,j)+C(1,j)+(j == 0) for j in range(14)]
assert h[:2] == [0,0]
f = [h[j+1]+h[j] for j in range(13)]  # (1+y)h(y)/y
assert f == [0,44,246,690,1279,1715,1716,1287,715,286,78,13,1]


def path_counts(q, length):
    a,b = 0,1
    for _ in range(length-1):
        a,b = (q-1)*b,a+(q-2)*b
    return a,b


for q in range(2,21):
    a,b=path_counts(q,4)
    c,d=path_counts(q,5)
    assert sum(v*(-q)**i for i,v in enumerate(f)) == q*a*a*c+q*(q-1)*b*b*d


# Independent Routh-Hurwitz arithmetic: f(y)/y has all roots Re y<0.
def determinant(mat):
    a=[list(map(Q,row)) for row in mat]
    result=Q(1)
    for i in range(len(a)):
        p=next((j for j in range(i,len(a)) if a[j][i]),None)
        if p is None: return Q(0)
        if p!=i:
            a[p],a[i]=a[i],a[p]
            result=-result
        v=a[i][i]
        result*=v
        for j in range(i+1,len(a)):
            w=a[j][i]/v
            for k in range(i+1,len(a)):
                a[j][k]-=w*a[i][k]
            a[j][i]=0
    return result


a=f[:0:-1]
H=[[a[2*j-i+1] if 0<=2*j-i+1<len(a) else 0 for j in range(11)] for i in range(11)]
dets=[determinant([row[:k] for row in H[:k]]) for k in range(1,12)]
assert all(d>0 and d.denominator==1 for d in dets)
print('Hurwitz minors:',*[int(d) for d in dets])

# P(z-15)=f(15-z). Newton recursion for its reciprocal roots.
c=[(-1)**j*sum(f[i]*C(i,j)*15**(i-j) for i in range(j,13)) for j in range(13)]
assert c == [300239973899760,-223928981092799,76550768620446,-15860637122430,
             2218252582654,-220624688480,16000703601,-852599937,33127825,
             -915361,17073,-193,1]
D=c[0]
assert D>0
T=[0]
s=[Q(0)]
for j in range(1,51):
    T.append(-(j*c[j]*D**(j-1) if j<=12 else 0)
             -sum(c[i]*D**(i-1)*T[j-i] for i in range(1,min(12,j-1)+1)))
    # Direct formal division of -(d/dz)f(15-z) / f(15-z),
    # using rational coefficients.
    s.append(-(Q(j*c[j] if j<=12 else 0)+
               sum(c[i]*s[j-i] for i in range(1,min(12,j-1)+1)))/D)
    assert s[j]==Q(T[j],D**j)
assert 100*15**50*T[50]<-D**50
print('k=50 normalized reciprocal power sum:',float(s[50]*15**50))

# Ordinary root powers via Newton's identities, and exact Taylor enclosure.
a=[(-1)**j*f[12-j] for j in range(13)]
p=[12]
for j in range(1,51):
    p.append(-(j*a[j] if j<=12 else 0)
             -sum(a[i]*p[j-i] for i in range(1,min(12,j-1)+1)))
t=Q(13,4)
r=Q(5,4)
assert r**-7+2*r**-8+r**-11+r**-12<1
B=t*(1+r)
assert B==Q(117,16)
S=sum(((-t)**j*p[j]/factorial(j) for j in range(51)),Q(0))
err=12*B**51/factorial(51)/(1-B/52)
assert S+err<Q(-1,10) and S-err>Q(-11,100)
assert 12*B**2/(10000-B)<Q(1,10)
assert B**2/(2*(10000-B))<Q(1,2)
print('E(13/4) approximation:',float(S),'absolute Taylor error bound:',float(err))
print('all k>=10000: uniform normalized-sum error <',float(12*B**2/(10000-B)))
print('PASS: 19 terminal identities, 11 Hurwitz minors, 50 reciprocal-power identities, exact finite and asymptotic signs')
