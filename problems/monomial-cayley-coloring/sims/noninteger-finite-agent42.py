#!/usr/bin/env python3
"""Exact finite-direction certificate. No LP solver or numerical arithmetic."""
from pathlib import Path
from math import comb
from fractions import Fraction
from collections import defaultdict
F=(2,2,1,-1,-2,-1,-1,-1,-2,-1,1,2,2)
S=(-5,-3,-1,1,3,5)
A=509; D=1483
P=(8192,38400,104105,190893,271620,318969,334931,318969,271620,190893,104105,38400,8192)
X=(-509,-415,-399,271,363,-363,-271,399,415,509,-209,263,-209)
X=X+tuple(-x for x in X)
W=(-3,-1,1,1,-1,-3,-1,1,1,-1,-3,-1,1)
W=W+tuple(-s for s in W)
COUNTS=(6,24,58,148,350,680,1016,1362,1810,2356,3048,3770,4722,5398,5612,6172,6836,7486,8122,8016,8148,6486,6548,6168,6116,4284,3992,3040,2940,2560,2414,2324,1752,1238,1218,1250,1174,1156,1128,1072,858,728,742,640,650,314,228,228,228,228,228,184,134,78,78,78,78,78,78,78,78,78,78,78,78,78,78,78,78,26)

def trim(a):
    a=[x%3 for x in a]
    while a and not a[-1]:a.pop()
    return a
def rem(a,b):
    a=trim(a);b=trim(b)
    while len(a)>=len(b):
        k=len(a)-len(b);q=a[-1]*pow(b[-1],-1,3)%3
        for i,v in enumerate(b):a[k+i]-=q*v
        a=trim(a)
    return a
def gcd(a,b):
    a=trim(a);b=trim(b)
    while b:a,b=b,rem(a,b)
    return [v*pow(a[-1],-1,3)%3 for v in a]
def conv(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c
def norm(a):return sum(map(abs,conv(a,F)))
def dot(a,b):return sum(x*y for x,y in zip(a,b))

def algebra():
    H=(-1,0,0,-1,-1,1,1)
    for k in (1,2,3):
        q=[0]*(3**k+1);q[1]=-1;q[-1]=1
        assert gcd(H,q)==[1]
    trace=lambda y:y*(y*y-4)*(y+1)*(2*y*y-3)+1
    assert trace(-2)==1 and trace(Fraction(-3,2))==Fraction(-31,32)
    c=[0]*13
    for j,a in enumerate((1,12,12,-11,-11,2,2)):
        for k in range(j+1):c[6+j-2*k]+=a*comb(j,k)
    assert tuple(c)==F and F==F[::-1] and sum(F)==1 and sum(map(abs,F))==19
    assert max(map(abs,X))==A and 19*A<7*D
    assert all(x%2 for x in X) and all(w in S for w in W)
    assert all(sum(f*X[(i+j)%26] for j,f in enumerate(F))==D*W[i] for i in range(26))
    assert len({W[i:]+W[:i] for i in range(26)})==26

def finite_relation():
    c=[0]*157
    for i,a in enumerate(P):c[13*i]=(-1)**i*a
    rem=c[:];q=[0]*145
    for i in range(144,-1,-1):
        assert rem[i+12]%2==0
        q[i]=rem[i+12]//2
        for j,b in enumerate(F):rem[i+j]-=q[i]*b
    assert not any(rem) and conv(q,F)==c
    assert sum(P)==D*D and norm(q)==D*D
    assert dot(q,W*6)==-A*D
    print("finite relation degree",len(q)-1,"norm",norm(q),"dot",dot(q,W*6))
    return q

def verify(path):
    algebra()
    finite_relation()
    cuts=defaultdict(list);count=0
    for row in Path(path).read_text().splitlines():
        n,*u=map(int,row.split())
        assert len(u)==n and 1<=n<=70 and any(u)
        b=norm(u);assert b==norm(u[::-1]) and b>0
        cuts[n].append((tuple(u),b));cuts[n].append((tuple(u[::-1]),b));count+=1
    assert count==1941
    old={()};radius=0
    for n in range(1,71):
        new=set()
        for u in old:
            for a in S:
                z=u+(a,)
                if n>1 and z[1:] not in old:continue
                if any(D*abs(dot(z,v))>A*b for v,b in cuts[n]):continue
                new.add(z)
        rounds=0
        if n>1:
            while True:
                left={z[:-1] for z in new};right={z[1:] for z in new}
                nxt={z for z in new if z[:-1] in right and z[1:] in left}
                if nxt==new:break
                new=nxt;rounds+=1
        radius+=rounds;old=new
        assert len(old)==COUNTS[n-1]
        print(n,len(old),rounds,radius)
    expected={(W*4)[i:i+70] for i in range(26)}
    assert old==expected and len(old)==26
    assert len({z[:-1] for z in old})==26
    assert {z[:-1] for z in old}=={z[1:] for z in old}
    assert radius==712
    M=2*radius+145+25
    assert M==1594 and M-1+12==1605
    print("PASS: exact circular ratio 1483/487; finite direction bound",M-1+12)

if __name__=="__main__":
    verify(Path(__file__).with_suffix(".cuts.txt"))
