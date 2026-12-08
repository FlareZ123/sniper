from math import gcd, isqrt
from fractions import Fraction

def jacobi(a,n):
    a %= n; j=1
    while a:
        while a%2==0:
            a//=2
            if n%8 in (3,5): j=-j
        a,n=n,a
        if a%4==n%4==3: j=-j
        a%=n
    return j if n==1 else 0

def dick(k,a,n):
    # D_2j = D_j^2-2, D_2j+1 = D_j D_j+1-a.
    x,y=2,a%n
    for bit in bin(k)[2:]:
        u,v,w=(x*x-2)%n,(x*y-a)%n,(y*y-2)%n
        x,y=(v,w) if bit=='1' else (u,v)
    return x

def fac(n):
    out=[]; p=3
    while p*p<=n:
        if n%p==0:
            e=0
            while n%p==0: n//=p; e+=1
            out.append((p,e))
        p+=2
    if n>1: out.append((n,1))
    return out

def formula(n):
    h=((n-1)&-(n-1)).bit_length()-1
    H=1<<h; u=(n-1)//H; A=T=K=1
    for q,e in fac(n):
        sig=1 if q%H==1 else -1 if q%H==H-1 else 0
        A*=H//4*gcd(u,q-sig) if sig else 0
        T*=q**(e-1)*(q-2)
        K*=q**(e-1)*(-1 if e%2 else q-2)
    return A,(T-K)//4

def census(n):
    a=d=0
    for x in range(n):
        ok=jacobi(x-2,n)==jacobi(x+2,n)==-1
        hit=dick((n-1)//4,x,n)==0
        assert not hit or ok, (n,x)
        a+=hit; d+=ok
    return a,d

for n,counts in [(18721,(576,4536)),(73153,(2304,18002)),(104977,(16,25724))]:
    assert census(n)==formula(n)==counts
    print(n,counts,Fraction(*counts))
assert dick(9,dick(9,7579,104977),104977)==7579
assert dick(18,7579,104977)==18820
assert dick(18,18820,104977)==0
m=Fraction(0); ms=Fraction(0); nc=0
for n in range(17,200000,16):
    fs=fac(n)
    if len(fs)==1 and fs[0][1]==1: continue
    a,d=formula(n); nc+=1
    if d:
        f=Fraction(a,d); assert f<=Fraction(1152,9001), (n,f)
        if f>m: m=f; mN=n
        h=((n-1)&-(n-1)).bit_length()-1
        if all(q%(1<<h)==1 for q,e in fs):
            assert f<=Fraction(8,63)
            if f>ms: ms=f; msN=n
print('composite formula sweep',nc,'max',m,mN,'split max',ms,msN)
