from formula import *

def smallspec(a,h,d,k):
    if k==1:return {0,a*h+d}
    if h==1:return {0,2,ceildiv(a,k)+d}
    M=minimum_m(a,h,d,k)
    u=ceildiv(a,k);l=max(M,ceildiv(2*a-1,k)-a+1)
    C={0,h+1}|{max(h+1,delta1(a,h,d,k,m)) for m in range(l,u+1)}
    if k>=3 and a>=k+2:C.add(2)
    return C

def shortformula(a,h,d,k,q,r):
    if k==1 or h==1:return cat_formula(a,h,d,k,q,r)
    T=lastlevel(a,h,d,k,q,r)
    if T<=0:return cat_formula(a,h,d,k,q,r)
    t=q-d*T-h*ceildiv(r+a*T,k)
    m=max(minimum_m(a,h,d,k),ceildiv(r+a,k)-r,-((d+t)//h))
    return max(h+1,delta1(a,h,d,k,m))

if __name__=='__main__':
 import random
 rng=random.Random(68055)
 count=0
 for _ in range(500):
    a=rng.randrange(3,30);k=rng.randrange(1,a);h=rng.randrange(1,11);d=rng.randrange(1,11)
    if gcd(a,d)>1:continue
    x=smallspec(a,h,d,k);y=spectrum(a,h,d,k)
    assert x==y,(a,h,d,k,x,y)
    count+=1
 print('spectrum',count,flush=True)
 count=0
 for _ in range(100000):
    a=rng.randrange(3,100);k=rng.randrange(1,a);h=rng.randrange(1,100);d=rng.randrange(1,100)
    if gcd(a,d)>1:continue
    q=rng.randrange(10000);r=rng.randrange(a)
    x=shortformula(a,h,d,k,q,r);y=cat_formula(a,h,d,k,q,r)
    assert x==y,(a,h,d,k,q,r,x,y)
    count+=1
 print('element',count,flush=True)
