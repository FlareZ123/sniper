#!/usr/bin/env python3
"""Exact direct replay of q=4 witnesses. Only Python standard library.
All inputs are binary polynomial coefficient masks.
"""
from itertools import product, combinations
from pathlib import Path
from sys import argv

def mod(a,b):
    while a and a.bit_length()>=b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a

def gcd(a,b):
    while b:a,b=b,mod(a,b)
    return a

def carryless(a,b):
    r=0
    while b:
        k=(b&-b).bit_length()-1
        r ^= a<<k
        b &= b-1
    return r

def field(m,f):
    assert f.bit_length()==m+1 and f&1
    def mul(a,b):return mod(carryless(a,b),f)
    x=2; a=x
    for i in range(1,m+1):
        a=mul(a,a)
        if i<=m//2:assert gcd(a^x,f)==1,(m,'reducible')
    assert a==x
    # Trace = matrix trace of multiplication, not Newton identities used in search.
    powers=[1]
    for _ in range(2*m-2):powers.append(mod(powers[-1]<<1,f))
    trmask=sum((sum((powers[k+i]>>i)&1 for i in range(m))%2)<<k for k in range(m))
    def tr(a):return (a&trmask).bit_count()%2
    def inv(a):
        assert a
        r,s=f,a;u,v=0,1
        while s!=1:
            q=0
            while r.bit_length()>=s.bit_length():
                k=r.bit_length()-s.bit_length();q^=1<<k;r^=s<<k
            r,s=s,r;u,v=v,u^carryless(q,v)
        v=mod(v,f);assert mul(a,v)==1
        return v
    # Odd m: omega^2+omega+1 irreducible over F_(2^m).
    # K=F_(2^m)[omega]; sigma squares binary coefficients, fixes F4.
    def add(a,b):return a[0]^b[0],a[1]^b[1]
    def M(a,b):
        x,y=a;z,w=b;t=mul(y,w)
        return mul(x,z)^t,mul(x,w)^mul(y,z)^t
    def I(a):
        x,y=a;d=inv(mul(x,x)^mul(x,y)^mul(y,y))
        b=mul(x^y,d),mul(y,d);assert M(a,b)==(1,0)
        return b
    def S(a):return mul(a[0],a[0]),mul(a[1],a[1])
    def T(a):return tr(a[0]),tr(a[1])
    def lin(A,u):
        a=(0,0)
        for b,c in zip(A,u):a=add(a,M(b,(c&1,c>>1)))
        return a
    return add,M,I,S,T,lin

def points():
    for i in range(4):
        for C in product(range(4),repeat=3-i):yield (0,)*i+(1,)+C

def planes():
    for i,j in combinations(range(4),2):
        free=[(0,k) for k in range(i+1,4) if k!=j]+[(1,k) for k in range(j+1,4)]
        for C in product(range(4),repeat=len(free)):
            a=[[0]*4,[0]*4];a[0][i]=a[1][j]=1
            for (r,k),c in zip(free,C):a[r][k]=c
            yield tuple(a[0]),tuple(a[1])

def check(m,f,Y,L):
    assert m>=7 and m%2 and len(Y)==len(L)==4
    assert all(0<=a<1<<m for v in Y+L for a in v)
    add,M,I,S,T,lin=field(m,f)
    Z={u:lin(Y,u) for u in points()};V={u:lin(L,u) for u in points()}
    assert len(Z)==85 and all(a!=(0,0) for a in Z.values())
    count=0
    for u,v in planes():
        a=M(Z[v],I(Z[u]));sa=S(a)
        b=M(add(M(a,V[u]),V[v]),I(add(sa,a)))
        assert T(b)!=(0,0) or T(M(sa,b))!=(0,0),(m,u,v,'collision')
        count+=1
    assert count==357
    return count

def main(path):
    degrees=set();count=0
    for line in Path(path).read_text().splitlines():
        if not line or line.startswith('#'):continue
        mm,ff,yy,ll=line.split();m=int(mm);f,y,l=map(lambda s:int(s,16),(ff,yy,ll));mask=(1<<m)-1
        assert m not in degrees and y>>(8*m)==0 and l>>(8*m)==0
        unpack=lambda x:[((x>>(2*m*i))&mask,(x>>(2*m*i+m))&mask) for i in range(4)]
        count+=check(m,f,unpack(y),unpack(l));degrees.add(m)
        print(m,'PASS',flush=True)
    assert all(any(m%d==0 for d in degrees) for m in range(7,260,2))
    print(len(degrees),'degrees,',count,'exact plane tests; all odd degrees below 260 covered by divisibility')

if __name__=='__main__':
    if len(argv)>1:main(argv[1])
    else:print(check(7,131,[(1,0),(34,16),(65,30),(126,115)],[(61,4),(3,24),(32,80),(108,121)]),'planes PASS for explicit m=7 witness')
