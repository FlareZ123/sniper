#!/usr/bin/env python3
# Exact rational finite bridge and uniform scalar margins for the sharp 2/3-cutoff mixture.
from fractions import Fraction as F
from math import comb

def conv(a,b,n):
    z=[0]*(min(n,len(a)+len(b)-2)+1)
    for i,x in enumerate(a):
        for j,y in enumerate(b[:len(z)-i]):
            z[i+j]+=x*y
    return z

def f(n,q,k):
    a=[(-1)**j*comb(q,j) for j in range(min(q,n)+1)]
    if k==3:
        M=q*(q-1)//2
        b=[0]*(2*min(M,n//2)+1)
        for j in range(min(M,n//2)+1):b[2*j]=(-1)**j*comb(M,j)
        a=conv(a,b,n)
    return sum(c*q**(n-j) for j,c in enumerate(a))

def row(n,k):
    fs=[f(n,q,k) for q in range(1,n+2)]
    a=[sum((-1)**i*comb(n+1,i)*fs[j-i] for i in range(j+1)) for j in range(n+1)]
    assert a[0]==a[n]==0 and min(a)>=0
    return a[:n]

def euler(m):
    a=[1]
    for h in range(2,m+1):
        a=[(j+1)*(a[j] if j<len(a) else 0)+(h-j)*(a[j-1] if j>0 else 0) for j in range(h)]
    return a

def ev(a,x):
    v=F(0)
    for c in reversed(a):v=v*x+c
    return v

def trim(a):
    a=list(map(F,a))
    while a and not a[-1]:a.pop()
    return a

def rem(a,b):
    a=trim(a)
    while len(a)>=len(b):
        q=a[-1]/b[-1]; d=len(a)-len(b)
        for i,v in enumerate(b):a[i+d]-=q*v
        a=trim(a)
    return a

def sturm(a):
    a=trim(a); s=[a,trim([i*a[i] for i in range(1,len(a))])]
    while s[-1]:
        r=rem(s[-2],s[-1]);s.append([-x for x in r])
    return s[:-1]

def variations(s,x):
    sig=[(v>0)-(v<0) for a in s if (v:=ev(a,x))]
    return sum(a!=b for a,b in zip(sig,sig[1:]))

def interval(a,lo,hi):
    L=H=F(0)
    for c in reversed(a):
        vals=(L*lo,L*hi,H*lo,H*hi);L=min(vals)+c;H=max(vals)+c
    return L,H

def sign_threshold(n):
    a=[(-1)**j*c for j,c in enumerate(euler(n-1))]
    s=sturm(a);v0=variations(s,F(0)); lo=F(0);hi=F(1)
    assert v0-variations(s,hi)>=1
    # isolate the least positive zero of A_{n-1}(-z).
    for _ in range(100):
        mid=(lo+hi)/2
        assert ev(a,mid)!=0
        if v0-variations(s,mid):hi=mid
        else:lo=mid
    assert v0-variations(s,lo)==0 and v0-variations(s,hi)==1
    d2=row(n,2);d3=row(n,3)
    mix=[(-1)**j*(27*d2[n-1-j]+8*d3[n-1-j]) for j in range(n)]
    L,H=interval(mix,lo,hi)
    assert L>0,(n,L,H)
    print('threshold finite PASS',n)

def split_point(n):
    a=[(-1)**j*c for j,c in enumerate(euler(n-1))]
    s=sturm(a);z=F(1,3**((n-2)//2));assert ev(a,z)!=0
    assert variations(s,F(0))-variations(s,z)==1
    for k in (2,3):
        d=row(n,k);r=[(-1)**j*d[n-1-j] for j in range(n)]
        assert ev(r,z)<0,(n,k)
    print('common split finite PASS',n)

# Uniform sign at the first Eulerian zero, m=n-1>=11.
a=F(3,4)**11;b=F(1,2)**11;c=F(5,8)**11;u=F(11,10)
assert a<F(1,20) and c<F(1,100)
assert b/a/(1-F(1,100))<1
assert -2+u*u+(b/a)*u**3/(1-u/100)<0
alpha=F(8,27);delta=3*(F(27,64)+alpha*F(4096,19683))-1
assert delta>F(2,5)
assert 4*(1+alpha)*u**3/(1-F(5,4)*u/100)+u**3/(1-u/100)<9
assert (F(2,5)*11+10)*F(2,3)**11<F(2,5)
assert (F(2,5)*12+10)*F(2,3)<(F(2,5)*11+10)
# Uniform common split for n=2h>=20, on |t|=3^(1-h).
a=F(3,4)**10;c=F(16,27)**10
assert F(2,3)*a+2*a/(1-F(9,4)*c)<1
assert 3*a/(1-3*c)<F(3,16)
assert a/3+3*a/(1-3*c)<F(4,9)
# Exact next correction to alpha_n.
A=F(217,576);B=F(4096,6561)-F(3,8)
assert A/F(3,8)+F(1,9)*B/F(3,8)**2==F(5108651,4251528)
for n in (4,6,8,10):sign_threshold(n)
for n in range(6,20,2):split_point(n)
print('PASS sharp universal mixture threshold: finite and scalar gates')
