from math import comb,factorial,gcd,isqrt
from random import Random

def mul(a,b,p,k):
    return [sum(a[i]*b[t-i] for i in range(t+1))%p for t in range(k+1)]

def jet(xs,r,p,k):
    f=[[0]*(k+1) for _ in range(r+1)]
    f[0][0]=1
    for x in xs:
        e=[pow(x,t,p)*pow(factorial(t),-1,p)%p for t in range(k+1)]
        for l in range(r,0,-1):
            z=mul(f[l-1],e,p,k)
            f[l]=[(a+b)%p for a,b in zip(f[l],z)]
    return f[r]

def polynomial(xs,j,p):
    M=[sum(pow(x,k,p) for x in xs)%p for k in range(j+2)]
    c=[1]
    for k in range(1,j+1):
        c.append(-sum(c[k-i]*M[i] for i in range(1,k+1))*pow(k,-1,p)%p)
    V=-sum(c[i]*M[j+1-i] for i in range(1,j+1))%p
    return c,(M[j+1]-V)%p

def ev(c,x,p):
    y=0
    for a in c:y=(y*x+a)%p
    return y

rng=Random(34)
def test(p,r,q,nsamples,ndeleted):
    m=q*(r+1)+r;h,j=divmod(m,p);u,s=divmod(r,p)
    if not 1<=j<s:return 0
    B=(-1)**(r-1+u)*comb(h-1,u)
    count=0
    for _ in range(nsamples):
        xs=[rng.randrange(p) for _ in range(m)]
        S=sum(xs)%p;c,delta=polynomial(xs,j,p)
        for i in range(min(m,ndeleted)):
            x=xs[i];a=jet(xs[:i]+xs[i+1:],r-1,p,j+1);P=ev(c,x,p)
            b=B*(P*((s-1)*x+(S-j*x)*pow(2,-1,p))-(s-(j+1)*pow(2,-1,p))*pow(j+1,-1,p)*delta)%p
            assert a[:j]==[0]*j and a[j]==B*P%p and a[j+1]==b
            count+=1
    return count

n=sum(test(p,r,q,3,4) for p in (5,7,11,13,17,19,23,29,31) for r in range(2,min(p,10)) for q in range(1,8))
assert n==1440
print("PASS",n,"large-prime conditional jets")
n=sum(test(p,r,q,2,2) for p in (3,5,7,11,13) for r in range(p,min(3*p,19)) for q in range(1,5))
assert n==128
print("PASS",n,"small-prime conditional jets")
L=4914; P=[True]*L;P[:2]=[False,False]
for p in range(2,isqrt(L)+1):
    if P[p]:P[p*p:L:p]=[False]*len(P[p*p:L:p])
n=ng=nr=old=0
for r in range(4,1638):
    for q in range(2,70):
        x=q*(r+1);m=x+r
        if x>=3275 or m>=71*r:continue
        n+=1
        if any(P[x+1:m]):continue
        ng+=1
        N=comb(m,r)
        if gcd(q,N)>1:continue
        nr+=1
        witnesses=[p for p in range(3,m+1) if P[p] and 1<=m%p<r%p and N%p==0 and N%(p*p)!=0 and (q%p!=1 or pow(-q,m%p,p)!=1)]
        assert witnesses,(r,q,m)
        old+=any(pow(-q,m%p,p)!=1 for p in witnesses)
assert (n,ng,nr,old)==(12047,91,66,66)
print("PASS finite closure",n,ng,nr,"0")
