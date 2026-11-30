#!/usr/bin/env python3
"""Exact witnesses and small-degree checks for the all-dimension theorem."""
def mul(A,B,mod):
    n=len(A)
    return [[sum(A[i][k]*B[k][j] for k in range(n))%mod for j in range(n)] for i in range(n)]
def eye(n): return [[int(i==j) for j in range(n)] for i in range(n)]
def power(A,d,mod):
    P=eye(len(A))
    while d:
        if d&1:P=mul(P,A,mod)
        d//=2;A=mul(A,A,mod)
    return P
def primes(d):
    x=2
    while x*x<=d:
        if d%x==0:
            yield x
            while d%x==0:d//=x
        x+=1
    if d>1:yield d
def check(A,D):
    n=len(A);I=eye(n)
    assert all(len(r)==n and sum(r)==3 and set(r)<={0,1} for r in A)
    assert power(A,D,2)==I
    assert all(power(A,D//p,2)!=I for p in primes(D))
    return power(A,2*D,8)!=I
def pmul(a,b,f):
    z=0;lead=1<<(f.bit_length()-1)
    while b:
        if b&1:z^=a
        b>>=1;a<<=1
        if a&lead:a^=f
    return z
def ppow(a,e,f):
    z=1
    while e:
        if e&1:z=pmul(z,a,f)
        a=pmul(a,a,f);e>>=1
    return z
def primitive(f):
    m=f.bit_length()-1;D=(1<<m)-1
    return ppow(2,D,f)==1 and all(ppow(2,D//p,f)!=1 for p in primes(D))
def coeff(c,m,a,b,j):
    p=[0,1]
    for i in range(1,m):p.append((p[-1]<<1)^c[i-1])
    return (p[m]<<1)^((p[a]^p[b])<<1)^p[j]^c[m-1]
def construct(f,a,b,j):
    m=f.bit_length()-1;c=[0]*m
    for i in range(m):
        c[i]=((f^coeff(c,m,a,b,j))>>(m-i-1))&1
    assert coeff(c,m,a,b,j)==f
    B=(1<<1)|(1<<m)
    masks=[1|B]
    for i in range(1,m+1):
        t=(1<<(i+1)) if i<=m-2 else ((1<<m)|(1<<a)|(1<<b)) if i==m-1 else (1<<j)
        x=B^t^(c[i-1]<<1)
        assert x.bit_count() in (2,3)
        masks.append(x|int(x.bit_count()==2))
    return [[(x>>j)&1 for j in range(m+1)] for x in masks],c
if __name__=='__main__':
    for n,masks in [(5,[7,11,14,19,13]),(6,[7,11,14,19,35,21]),(6,[50,25,38,7,42,49])]:
        A=[[(x>>j)&1 for j in range(n)] for x in masks]
        D=(1<<(n-1))-1
        assert check(A,D)
        assert power(A,8*D,16)==eye(n) and power(A,4*D,16)!=eye(n)
        print('base/witness',n,masks,'order modulo 16',8*D)
    for m in range(6,13):
        count=0
        for f in range((1<<m)+1,1<<(m+1),2):
            if not primitive(f) or (m%2 and not f>>(m-1)&1):continue
            D=(1<<m)-1
            A,c=construct(f,2,3,3)
            if c[1]:A,c=construct(f,2,m-2,3)
            assert c[1]==0
            ok=check(A,D)
            if m%2:
                C,e=construct(f,2,3,2)
                assert e[0]==1 and c[0]==1
                ok=check(C,D) or ok
            assert ok,(m,f)
            count+=1
        print('degree',m,'primitive polynomial tests',count)
