#!/usr/bin/env python3
"""Independent exact trace-by-doubling and binomial convolution.
Uses characteristic identity tr(M^2)=tr(M)^2-2 det(M).
"""
from math import comb
from hashlib import sha256
def require(c,m):
    if not c: raise RuntimeError(m)
def add(a,b,scale=1):
    c=a.copy()+[0]*max(0,len(b)-len(a))
    for i,x in enumerate(b): c[i]+=scale*x
    while len(c)>1 and c[-1]==0:c.pop()
    return c
def mul(a,b):
    require(min(a)>=0 and min(b)>=0,'negative coefficient')
    bits=(sum(a)*sum(b)).bit_length()+1
    width=max(1,(bits+7)//8)
    x=int.from_bytes(b''.join(v.to_bytes(width,'little') for v in a),'little')
    y=int.from_bytes(b''.join(v.to_bytes(width,'little') for v in b),'little')
    data=(x*y).to_bytes(width*(len(a)+len(b)-1),'little')
    return [int.from_bytes(data[i:i+width],'little') for i in range(0,len(data),width)]
def power_trace(m,s,k):
    require(m>0 and not m&(m-1),'m must be a power of two')
    A=[comb(k*s,i) for i in range(k*s+1)]
    B=[comb(s,i)*(2**k-1)**i for i in range(s+1)]
    a=A.copy();a[0]-=1
    b=B.copy();b[0]-=1
    t=add(add(A,B),[1],-1)
    d=mul(a,b); j=1
    while j<m:
        t=add(mul(t,t),d,-2)
        require(min(t)>=0,'trace not positive')
        d=mul(d,d);j*=2
    return t
def brute(m,s,k):
    polys=[[0]+[comb(k*s,j) for j in range(1,k*s+1)], [0]+[comb(s,j)*(2**k-1)**j for j in range(1,s+1)]]
    q=[0]; n=2*m
    for mask in range(1<<n):
        rot=((mask<<1)|(mask>>(n-1)))&((1<<n)-1)
        if rot&mask:continue
        p=[1]
        for i in range(n):
            if mask>>i&1:p=mul(p,polys[i%2])
        q=add(q,p)
    return q
def coefficient(p,N,L,i):
    j=i-N-1
    require(j>=0 and j+len(p)-1<=L,'range')
    x=comb(L,j); result=0
    for a in p:
        result+=a*x
        x,r=divmod(x*(L-j),j+1)
        require(r==0,'binomial not integer')
        j+=1
    return result
def check(m,s,k,indices):
    p=power_trace(m,s,k)
    b=2**k-1; N=m*s*(k+b); E=m*(2*k*b*s*s+comb(b,2)*s); L=E+1
    require(len(p)==m*k*s+1 and p[0]==1,'polynomial degree/constant')
    ds=[coefficient(p,N,L,i) for i in indices]; Z=sum(p)
    normal=Z*comb(L,L//2)
    print('parameters',m,s,k,'N,E,G',N,E,N+E+2,'independence degree',len(p)-1,'Z bits',Z.bit_length())
    print('indices',indices,'scaled floor intervals',[(d*10**9//normal,d*10**9//normal+1) for d in ds])
    print('sha256',*[sha256(d.to_bytes((d.bit_length()+7)//8,'big')).hexdigest() for d in ds])
    require(ds[0]>ds[1] and ds[2]>ds[1],'no valley')
    print('PASS strict valley')
    return p
if __name__=='__main__':
    for m in (2,4):
        for s in (1,2):
            for k in (2,3):
                require(power_trace(m,s,k)==brute(m,s,k),'brute mismatch')
    print('PASS 8 independent direct site enumerations')
    check(128,6,3,(111519,111579,111704))
