#!/usr/bin/env python3
"""Dependency-free F7 Rabin certificate for J_(K3 + K15 + K18), z2=2, z3=6."""
from math import comb
from hashlib import sha256
p=7
sizes=(3,15,18)
def trim(a):
    a=[int(t)%p for t in a]
    while a and a[-1]==0:a.pop()
    return a
def add(a,b,sgn=1):
    return trim([(a[i] if i<len(a) else 0)+sgn*(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))])
def mul(a,b):
    if not a or not b:return []
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]=(c[i+j]+x*y)%p
    return trim(c)
def rem(a,b):
    a=trim(a);b=trim(b)
    assert b
    inv=pow(b[-1],-1,p)
    while len(a)>=len(b):
        shift=len(a)-len(b);factor=a[-1]*inv%p
        for i,v in enumerate(b):a[shift+i]=(a[shift+i]-factor*v)%p
        a=trim(a)
    return a
def monic(a):
    a=trim(a)
    return [(v*pow(a[-1],-1,p))%p for v in a] if a else []
def gcd(a,b):
    while b:a,b=b,rem(a,b)
    return monic(a)
def powmod(a,n,f):
    acc=[1]
    while n:
        if n&1:acc=rem(mul(acc,a),f)
        a=rem(mul(a,a),f);n//=2
    return acc
def polynomial():
    a,b,c=sizes;out=[0]*(a+b+c+1)
    for i in range(a+1):
        for j in range(b+1):
            for k in range(c+1):
                e2=i*j+i*k+j*k;e3=i*j*k
                w=comb(a,i)*comb(b,j)*comb(c,k)*pow(2,e2,p)*pow(6,e3,p)
                out[i+j+k]=(out[i+j+k]+w)%p
    return trim(out)
def main():
    f=polynomial()
    assert len(f)==37 and f[0]==1 and f[-1]==1
    assert f==[1,1,5,2,3,3,0,6,0,3,6,2,4,3,4,5,2,2,1,3,2,1,4,6,4,5,6,4,0,3,0,1,3,6,5,0,1]
    x=[0,1];h=x
    cert={}
    for k in range(1,37):
        h=powmod(h,p,f)
        if k in (12,18,36):cert[k]=h[:]
    assert cert[36]==x
    assert gcd(f,add(cert[12],x,-1))==[1]
    assert gcd(f,add(cert[18],x,-1))==[1]
    digest=sha256(','.join(map(str,f)).encode()).hexdigest()
    assert digest=='ec79e14d6ea67974799cae6ae9495a5a4bb59c3454ac27c22f4139c11180027a'
    print('PASS: degree36; x^(7^36)=x mod f; gcd at exponents 12,18 equal1')
    print('coefficient sha256:',digest)
if __name__=='__main__':main()
