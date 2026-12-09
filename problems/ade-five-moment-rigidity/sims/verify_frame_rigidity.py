#!/usr/bin/env python3
"""Exact standard-library check of finite certificates and explicit relations."""
from verify_ade_formulas import a_frame, d_frame, e_frame, moments, hd
from math import prod

def trim(a):
    while a and a[-1]==0:a.pop()
    return a

def rem(a,b,p):
    a=trim([x%p for x in a]); b=trim([x%p for x in b])
    assert b
    inv=pow(b[-1],-1,p)
    while len(a)>=len(b):
        c=a[-1]*inv%p; j=len(a)-len(b)
        for i,v in enumerate(b):a[i+j]=(a[i+j]-c*v)%p
        trim(a)
    return a

def mul(a,b,p):
    if not a or not b:return []
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]=(c[i+j]+x*y)%p
    return trim(c)

def power(a,e,b,p):
    c=[1]
    while e:
        if e&1:c=rem(mul(c,a,p),b,p)
        a=rem(mul(a,a,p),b,p);e//=2
    return c

def gcd(a,b,p):
    while b:a,b=b,rem(a,b,p)
    return [(v*pow(a[-1],-1,p))%p for v in a]

def minus_x(a,p):
    a=a[:]+[0]*max(0,2-len(a));a[1]=(a[1]-1)%p;return trim(a)

def certificate():
    cert=[('D',5,7,[1,2,0,-1,-3]),('D',7,13,[1,3,0,-5,4,-6,-1]),
          ('D',9,13,[1,4,2,5,3,-2,-3,-4,-4]),('E',6,7,[1,2,-3,-3,2]),
          ('E',7,23,[1,-8,11,-10,11,11,-5,10]),('E',8,23,[1,4,7,7,-1,-9,3,11,8])]
    for ty,r,p,desc in cert:
        a=trim([int(v) for v in {'D':d_frame,'E':e_frame}[ty](r,r)])
        assert a[-1]%p!=0
        a=[v*pow(a[-1],-1,p)%p for v in a]
        assert a==[v%p for v in reversed(desc)]
        d=len(a)-1
        assert minus_x(power([0,1],p**d,a,p),p)==[]
        qs=[q for q in range(2,d+1) if d%q==0 and all(q%j for j in range(2,q))]
        for q in qs: assert gcd(a,minus_x(power([0,1],p**(d//q),a,p),p),p)==[1]
        print(ty,r,'irreducible mod',p,'degree',d,'tests',qs)

def relation():
    a=[1]
    for w in [1,1,2,2,3,4,5,7]:
        b=a+[0]*w
        for i,v in enumerate(a):b[i+w]-=v
        a=b
    rel=[(r,x) for r,x in enumerate(a) if r and x]
    assert all(sum(x*r**j for r,x in rel)==0 for j in range(1,8))
    assert sum(r*x for r,x in rel if x>0)==150
    mm=[sum(x*moments('A',r,7)[j] for r,x in rel) for j in range(8)]
    assert mm[:7]==[0]*7 and mm[7]==265686220800
    print('rank150 relation',rel,'moment differences',mm)
    rel=[('A',1,2),('A',2,-2),('A',3,-1),('A',4,2),('A',5,1),('A',6,-2),('A',7,2),('A',8,1),('A',9,-1),('D',6,1),('D',5,-3)]
    assert sum(r*x for f,r,x in rel if x>0)==43
    assert sum(x*hd(f,r)[1] for f,r,x in rel)==0
    h=[0]*9
    for f,r,x in rel:h[hd(f,r)[0]-2]+=r*x
    b=[1]
    for _ in range(5):
        c=[-v for v in b]+[0]
        for i,v in enumerate(b):c[i+1]+=v
        b=c
    c=[0]*(len(b)+3)
    for i,v in enumerate(b):
        for j,w in enumerate([2,6,7,3]):c[i+j]-=v*w
    assert h==c
    assert all(sum(x*moments(f,r,4)[j] for f,r,x in rel)==0 for j in range(5))
    print('rank43 defect zero, polynomial factorization and first four moments verified')

if __name__=='__main__':certificate();relation()
