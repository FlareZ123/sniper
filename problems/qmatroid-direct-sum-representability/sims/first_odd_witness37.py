#!/usr/bin/env python3
"""Literal independent F_5 rank replay for first-odd height-four witnesses."""
from itertools import product
import sys
Q=5

def poly(x):
    p=[]
    while x: p.append(x%Q); x//=Q
    return p

def trim(p):
    while p and not p[-1]: p.pop()
    return p

def sub(a,b):
    return trim([((a[i] if i<len(a) else 0)-(b[i] if i<len(b) else 0))%Q for i in range(max(len(a),len(b)))])

def rem(a,b):
    a=a[:]; b=trim(b[:]); assert b
    while len(a)>=len(b):
        c=a[-1]*pow(b[-1],-1,Q)%Q; j=len(a)-len(b)
        for i,v in enumerate(b): a[j+i]=(a[j+i]-c*v)%Q
        trim(a)
    return a

def gcd(a,b):
    while b:a,b=b,rem(a,b)
    return [v*pow(a[-1],-1,Q)%Q for v in a] if a else []

def mulmod(a,b,p):
    c=[0]*(len(a)+len(b))
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]=(c[i+j]+x*y)%Q
    return rem(trim(c),p)

def powmod(a,k,p):
    r=[1]
    while k:
        if k&1:r=mulmod(r,a,p)
        a=mulmod(a,a,p);k//=2
    return r

def rank(rows,m):
    piv={}
    for row in rows:
        row=(row+[0]*m)[:m]
        for j in range(m):
            c=row[j]
            if not c:continue
            if j in piv:row=[(x-c*y)%Q for x,y in zip(row,piv[j])]
            else:
                piv[j]=[x*pow(c,-1,Q)%Q for x in row];break
    return len(piv)

def verify(n,pcode,bcodes):
    m=2*n+1;p=poly(pcode);B=[poly(b) for b in bcodes];assert len(p)==m+1 and p[-1]==1 and len(B)==4
    x=[0,1];y=x
    for i in range(1,n+1):
        y=powmod(y,Q,p)
        assert gcd(p,sub(y,x))==[1],('reducible',i)
    assert rank(B,m)==4
    proj=[]
    for i in range(4):
        for cs in product(range(Q),repeat=i):
            a=[0]*m
            for c,b in zip((*cs,1),B):
                for j,v in enumerate(b):a[j]=(a[j]+c*v)%Q
            proj.append(trim(a))
    assert len(proj)==156
    spaces=[]
    for b in proj:
        v=[];y=b
        for _ in range(n):v.append(y);y=rem([0]+y,p)
        assert rank(v,m)==n;spaces.append(v)
    # All unordered pairs of projective B-points (not just one basis per plane).
    count=0
    for i in range(len(proj)):
        for j in range(i):
            assert rank(spaces[i]+spaces[j],m)==2*n,(i,j)
            count+=1
    assert count==12090
    print('PASS n',n,'m',m,'modulus',p,'basis',B,'gcd checks',n,'rank tests',count)

if __name__=='__main__':
    if len(sys.argv)==1:
        verify(5,60323901,[1,3820,16030,80750])
        verify(6,1897770727,[1,16910,83640,399235])
    else:verify(int(sys.argv[1]),int(sys.argv[2]),list(map(int,sys.argv[3:])))
