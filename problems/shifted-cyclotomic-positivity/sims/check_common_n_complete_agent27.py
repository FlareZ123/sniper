#!/usr/bin/env python3
"""Replay full-degree decomposition on every row emitted by common_n_complete_agent27.cpp.
g++ -O3 -std=c++17 common_n_complete_agent27.cpp -o scan
./scan 10000 | python3 check_common_n_complete_agent27.py
"""
from math import gcd,lcm
import sys
def rep(n,c,d):
    for r in range(n//c+1):
        if (n-r*c)%d==0:
            yield r,(n-r*c)//d

def poly(K,den,num):
    if K<0:return []
    f=[0]*(K+1);f[0]=1
    for w in den:
        for i in range(w,K+1):f[i]+=f[i-w]
    for w in num:
        for i in range(K,w-1,-1):f[i]-=f[i-w]
    return f

count=0
for line in sys.stdin:
    if not line.strip():continue
    C,a,b,c,h,d=map(int,line.split()[0].split(','))
    L=C-c;N=C-h;T=C-a;U=C-b;Z=C-d
    M=5*C-2*(a+b+c+h+d) # FULL degree
    P=poly(M,[a,b,c,h,d],[L,N,T,U,Z])
    f=poly(M,[a,b,c,h,d],[L,N,T,U,N-d])
    t=[0]*(N-d)+poly(M-(N-d),[a,b,c,d],[L,N,T,U])
    assert len(t)==len(P)==len(f)
    assert all(x+y==z for x,y,z in zip(f,t,P))
    assert min(f)>=0 and min(t)>=0
    V,i=next((v,i) for v,i in ((T,a),(U,b)) if next(rep(v,c,d),None) is not None)
    r,s=max(rep(V,c,d))
    assert 2*r*c>C-2*i and r*c>=(gcd(a,b)-1)*d
    assert gcd(a,b)*lcm(c,d)<=N
    count+=1
print('full-degree exact identity, component nonnegativity and carry bound PASS',count)
