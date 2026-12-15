from math import isqrt
from random import Random

def trim(p):
    p=list(p)
    while len(p)>1 and p[-1]==0:p.pop()
    return p

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return trim(c)

def divmod_monic(a,b):
    a=trim(a);b=trim(b);assert b[-1]==1
    q=[0]*max(1,len(a)-len(b)+1)
    while len(a)>=len(b) and a!=[0]:
        i=len(a)-len(b);x=a[-1];q[i]=x
        for j,y in enumerate(b):a[i+j]-=x*y
        a=trim(a)
    return trim(q),a

def ev(p,x):
    out=0
    for a in reversed(p):out=out*x+a
    return out

def divisors(n):return [i for i in range(1,n+1) if n%i==0]

C={}
for n in range(1,403):
    p=[-1]+[0]*(n-1)+[1]
    for m in divisors(n)[:-1]:
        p,r=divmod_monic(p,C[m]);assert r==[0]
    C[n]=p

rng=Random(12);ident=0;norm=0;signs=0
for m in range(3,202,2):
    for t in (1,-1):
        phi=C[m if t==1 else 2*m]
        a,r=divmod_monic([-t]+[0]*(m-1)+[1],phi);assert r==[0]
        q,rem=divmod_monic(phi,a);assert rem!=[0] and len(rem)<len(a)
        H=(2*m+2)**(len(divisors(m))+1)
        assert sum(map(abs,a))<=H and sum(map(abs,phi))<=H and sum(map(abs,rem))<=H**3
        norm+=1
        for y in range(2,13):
            v=ev(a,y);w=ev(phi,y);rr=ev(rem,y)
            assert v*w==y**m-t and (w-rr)%v==0
            for _ in range(12):
                k,A,B,D,h=[rng.randrange(1,1000) for _ in range(5)]
                expr=D*D*w-k*((A*k*v+B)**2-D*D*h*h)
                reduced=D*D*rr-k*(B*B-D*D*h*h)
                assert (expr-reduced)%v==0
                ident+=1
for d in range(2,82,2):
    for z in range(-80,82,2):
        if z in (0,d,-d):continue
        c=4*z*z;a0=2*z+3*z*z+d*d
        for t,mod,res in ((1,24,15),(-1,24,21),(-1,120,75)):
            for b in range(-501,502):
                if b%mod!=res or b*z>=0:continue
                f=c*t-b*a0
                assert abs(f)>c
                assert c*(2-t)+b*a0!=0
                signs+=1
passdiv=hits=0
for d in range(22,20000,24):
    n=d+1
    if pow(2,d,3*n)!=1:continue
    passdiv+=1;q=((1<<d)-1)//(3*n)+1
    hits+=isqrt(q)**2==q
assert (passdiv,hits)==(283,0)
print(f'PASS polynomial identities={ident} coefficient bounds={norm} upper residue cases={signs} twin divisibility survivors={passdiv} finite square hits={hits}')
