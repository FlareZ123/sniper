#!/usr/bin/env python3
# Independent inflated boundary numerator, no monic division by r^3.
from math import comb, factorial

def mul(a,b):
    bits=max(abs(x).bit_length() for x in a)+max(abs(x).bit_length() for x in b)+min(len(a),len(b)).bit_length()+2
    base=1<<bits;mask=base-1;half=base>>1
    def enc(v):
        x=0
        for c in reversed(v):x=(x<<bits)+c
        return x
    z=enc(a)*enc(b);o=[]
    for _ in range(len(a)+len(b)-1):
        c=z&mask
        if c>=half:c-=base
        o.append(c);z=(z-c)>>bits
    assert z==0
    return o

def sub(a,b):
    r=[0]*max(len(a),len(b))
    for i,x in enumerate(a):r[i]+=x
    for i,x in enumerate(b):r[i]-=x
    while len(r)>1 and r[-1]==0:r.pop()
    return r

def diff(a):return [i*a[i] for i in range(1,len(a))] or [0]
def div(a,k):
    assert all(x%k==0 for x in a)
    return [x//k for x in a]

def lag(n):return [factorial(n)//factorial(i)*comb(n+4,n-i) for i in range(n+1)]
def power(a,k):
    r=[1]
    for _ in range(k):r=mul(r,a)
    return r

hist={}
for N in range(2,81):
    r=lag(N); rp=diff(r)
    # A_1 = Nr-xr'. A_(j+1)=r' A_j-r A_j'/j.
    a=[(N-i)*v for i,v in enumerate(r)][:-1];A={1:a}
    for j in range(1,5):
        a=sub(mul(rp,a),div(mul(r,diff(a)),j));A[j+1]=a
    h=sub(mul(A[3],A[5]),mul(A[4],A[4])) # r^8 J
    assert len(h)==8*N-9 and h[-1]>0
    v=mul(h,power([(-1)**i*c for i,c in enumerate(r)],8))
    b=[(-1)**i*v[2*i+1] for i in range(len(v)//2)]
    signs=[c>0 for c in b if c]; nvar=sum(x!=y for x,y in zip(signs,signs[1:]))
    assert b[0]<0 and b[-1]<0
    assert nvar<=4 or N==3,(N,nvar)
    hist[nvar]=hist.get(nvar,0)+1
print('PASS inflated boundary N=2..80',hist,'(N=3 independently covered by shift one)')
