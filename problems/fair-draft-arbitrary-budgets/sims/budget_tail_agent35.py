"""Exact reproduction for the non-round EFhX tail construction."""
from math import isqrt
from fractions import Fraction

def defect(w,i,j,h):
    p=[t for t,x in enumerate(w) if x==j]
    removed=set(p[-h:]) if h else set()
    H=[];v=0
    for t,x in enumerate(w):
        v+=(x==j and t not in removed)-(x==i);H.append(v)
    J=H.copy()
    for t in range(len(w)-2,-1,-1):J[t]=max(J[t],J[t+1])
    return sum(H[t] if x in (i,j) else J[t] for t,x in enumerate(w))

def tail(n,h):
    assert h%2==0
    owner={x:n for x in range((n-1)*h+1,n*h+1)}
    for pair in range((n-1)*h//2):
        who=1+pair//(h//2)
        owner[1+pair]=owner[(n-1)*h-pair]=who
    return [owner[x] for x in range(n*h,0,-1)]

def construct(n,m):
    z={3:Fraction(1,2),4:Fraction(10,13)}.get(n,Fraction(2*(n-1),2*n-1))
    h=4
    while h*h*n*z.denominator<z.numerator*m:h+=2
    T=m//n-h
    a=3*T//4 if n==3 else 12*T//13 if n==4 else T
    assert T>0 and a>=1
    pi=list(range(1,n+1))
    w=pi*a+pi[::-1]*(T-a)+tail(n,h)+list(range(1,m%n+1))
    assert len(w)==m
    return w,h+bool(m%n)

def check(w,n,h):
    return [defect(w,i,n,h) for i in range(1,n)]+[defect(w,n,i,h) for i in range(1,n)]

for h in (2,4,10,20,50):
    T=2*h*h;a=3*T//4
    w=[1,2,3]*a+[3,2,1]*(T-a)+tail(3,h)
    d=check(w,3,h)
    assert d==[-h//2,-h//2-1,-h//2,-h//2]
    print("P3",h,T,len(w),d)
for n in range(3,10):
    for m in (1000,1001,1002,10000,10001,10002):
        w,h=construct(n,m)
        assert max(check(w,n,h))<=0,(n,m,h)
print("PASS: explicit sequence and all sampled arbitrary lengths on stars n=3..9")
