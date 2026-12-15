#!/usr/bin/env python3
"""Exact high-orientation g=j=1 classification, see manuscript."""
from gap_strip_gauss14 import run
from math import prod,isqrt
S=1<<40
J=16
ERR=J+1
assert 18*S<8*3**(2*J+1)
def log_series_lo(p,q):
    assert 0<=3*p<=q
    a=p;b=q;u=p*p;v=q*q;z=0
    for j in range(J):
        z+=(2*S*a)//(b*(2*j+1));a*=u;b*=v
    return z
L2=log_series_lo(1,3)
def log_lo(n):
    e=n.bit_length()-1;d=1<<e
    return e*L2+log_series_lo(n-d,n+d)
def log_hi(n):return log_lo(n)+n.bit_length()*ERR

def prime_delete(b,M):
    k=2*b+M;D=2*b+1;P=k+M
    prime=bytearray(b'\x01')*(P+1);prime[:2]=b'\0\0'
    for p in range(2,isqrt(P)+1):
        if prime[p]:prime[p*p::p]=b'\0'*(((P-p*p)//p)+1)
    ints=[(0,M-1)]
    for d in range(1,P//M+1):
        a=max(M,(D+d-1)//d);z=P//d
        if a<=z:ints.append((a,z))
    ints.sort();end=-1;E=0
    for a,z in ints:
        a=max(a,end+1)
        if a<=z:E+=prime[a:z+1].count(1);end=z
    T=M-E
    Y=(10*M*M)//(7*M.bit_length())+1
    left=T*log_lo(Y);right=M*log_hi(M)-(M-1)*S
    return T>0 and left>right,E,Y

def anchor(a,b,M):
    k=a+b;l=k+1;r=a-1;s=b-1;A=k-1-r;B=l-1-s
    lo=B+1;hi=B+l+M*(B+r)+2
    def F(x):return prod(range(x-B,x-A))-(k+1)*prod(range(x+b,x+r+1))
    assert F(lo)<=0 and F(hi)>0
    while lo<hi:
        t=(lo+hi)//2
        if F(t)<0:lo=t+1
        else:hi=t
    return (F(lo)==0,lo)

hits=run(1,1,23)
out=[]
for a,b in hits:
    M=a-b
    if M<1 or M%2==0 or M>=2**21:
        print('SKIP',a,b,M,'orientation/parity/cutoff');continue
    if M>=4:
        ok,E,Y=prime_delete(b,M)
        if ok:print('DELETE',a,b,M,E,Y);continue
    if M>10000:raise RuntimeError('uncertified large case',M)
    yes,x=anchor(a,b,M);print('ANCHOR',a,b,M,yes,x)
    if yes:out.append((a,b,M,x))
print('FINAL-REFLECTED-NEIGHBOR',out)
assert out==[(3,2,1,13)]
