#!/usr/bin/env python3
"""Independent exact replay of A94 small odd-order closure, conditional on structural inputs."""
from functools import lru_cache as memo
from itertools import product
from math import comb, isqrt
from collections import Counter
F=lambda a: 1+(a+1)**2//4
T=lambda a: a*(a+1)//2
ceildiv=lambda a,b: -(-a//b)
@memo(None)
def divisors(M):
    return tuple(i for i in range(1,M+1) if M%i==0)
@memo(None)
def primes(M):
    return tuple(p for p in divisors(M) if len(divisors(p))==2)
@memo(None)
def ap(M,h,m):
    return max(a for a in range(min(m,h-1)+1) if F(a)<h and (M//h)*F(a)<F(m))
@memo(None)
def qbound(c,b):
    t,r=divmod(c,b)
    return 1+sum(b*(i//2+1) for i in range(t))+r*(t//2+1)
@memo(None)
def rank_power(M,m,p):
    v=1
    while M%(v*p)==0:v*=p
    if p==3:
        while v*(m*m-M)>M*(m-1):v//=p
    return v
@memo(None)
def halfcap(M,h,m):
    a=min(ap(M,h,m),(h-1)//2)
    if primes(h)==(h,):a=max(i for i in range(a+1) if T(i)+1<h)
    if h==9 and rank_power(M,m,3)<9:a=min(a,3)
    return a
@memo(None)
def lower(h,m,c,a,signed=True):
    zz=1
    for p in primes(h):
        L=h//3+1 if p==3 else h//p*isqrt(4*p-5)
        if h==5 and a==2:L=2
        if signed:L=ceildiv(L,2)
        zz=max(zz,qbound(c,L))
        if p==3 or m>=8*(p-1):
            e=min(c,0 if h==3 and a else p-2)
            b=ceildiv(h//p,2) if signed else h//p
            zz=max(zz,e+qbound(c-e,b))
    return zz
@memo(None)
def e9(M,m):
    if M%9:return False
    for a in range(ap(M,9,m)+1):
        cost=a+2*max(9-F(a),3)
        if cost<=m//4:continue
        for h in divisors(M)[1:-1]:
            if h%9:continue
            for b in range(a,1+(a if h==9 else ap(M,h,m))):
                z=lower(h,m,max(0,m-b-cost),b,False);q=M//h
                if z<q and h*z+(q-z)*F(b)<F(m):return False
    return True
@memo(None)
def origin(h,a):
    return max(F(a),T(a)+1 if primes(h)==(h,) else 0,a+4 if a>=3 else 0)
@memo(None)
def triangle(M,h,m,s,a):
    q=M//h;c=s-a;z=lower(h,m,c,a)
    if z>=q or not a:return True
    vals=[]
    for d in divisors(h)[1:]:
        if 2**a<=d//2:continue
        r=(d//2).bit_length()
        v=max((d+1)//2,T(r)+1 if primes(d)==(d,) else 0,r+4 if r>=3 else 0)
        vals.append(h//d*v)
    if not vals or z*max(min(vals),origin(h,a))>=T(s)+1:return True
    if primes(h)!=(h,):return False
    C=max((h+1)//2,origin(h,a))
    bmax=min(c,ceildiv(2 if h==5 and a==2 else isqrt(4*h-5),2))
    for b in range(1,bmax+1):
        z=qbound(c,b)
        if z>=q:continue
        val=C*z
        if b>1:val+=min(h-C,b-1)*qbound(c-2,b)
        if val<T(s)+1:return False
    return True
@memo(None)
def line_origin_cap(M,n,m):
    cand=[a for a in range(min(ap(M,3*n,m)-1,(n-1)//2)+1)
          if F(a)<n and (primes(n)!=(n,) or T(a)+1<n)]
    return max(cand,default=-1)
@memo(None)
def nonfaithful(M,m,c,target):
    U=M//3
    for n in divisors(U)[1:-1]:
        if n>=c:continue
        j=(c-1)//n;a=line_origin_cap(M,n,m)
        if a+j*n<c:continue
        if n%3==0 and e9(M,m) and a+j*n//3+7<c:continue
        reject=False
        for p in primes(n):
            if p==3:continue
            b=j*3*n//p
            if a+b*isqrt(4*p-5)<c or (m>=8*(p-1) and a+b+p-2<c):reject=True;break
            t=min(m//4,c-a);u,r=divmod(t,b)
            if (b-r)*(u*u//4)+r*((u+1)**2//4)>=p-1:reject=True;break
        if reject:continue
        for N in divisors(U)[1:-1]:
            if N%n:continue
            q=U//N
            for aa in range(min(c-1,line_origin_cap(M,N,m),a if n==N else c-1)+1):
                z=max(1,qbound(c-aa,N)-2)
                if n==N==3:
                    if aa!=1 or c!=3*j+1:continue
                    b=max(F(j),4 if j==2 else j+4 if j>=3 else 0);z=max(z,3*b-4)
                if z>=q:continue
                r=min(primes(q)[0],c-aa+1)
                val=min(N*zz+max(1,origin(N,aa)*max(0,r-zz)) for zz in range(z,q))
                if val<target:return False
    return True

def boundary_cap(U,c,y,lo,vosper=False):
    alpha=y-lo
    if alpha<0:return -1
    ans=0
    for r in range(1,U):
        length=ceildiv(r,2*c) if not vosper else 1+max(0,ceildiv(r-2*c,2*c+2))
        ans+=min(length*alpha,y,U-y)
    return ans
@memo(None)
def requirements(M,m,S):
    k=isqrt(M);small=min(S,m//2-1) if m>=2*k-1 else S
    t=Counter({3:2+S-small})
    for s in range(small,min(k-1,S)+1):
        for h in divisors(M)[1:-1]:
            q=M//h
            if h==3 or q==3:continue
            for a in range(min(s,halfcap(M,h,m))+1):
                if not triangle(M,h,m,s,a):
                    p=primes(q)[-1];t[p]=max(t[p],min(s-a+1,q-1)+S-s)
    for s in range(max(k,small),min(k+1,S)+1) if m>=2*k-1 else []:
        for h in divisors(M)[1:-1]:
            q=M//h
            L=min(h//3+1 if p==3 else h//p*isqrt(4*p-5) for p in primes(h))
            for a in range(min(s,halfcap(M,h,m))+1):
                if 2*max(1,ceildiv(s-a,L))*h<=2*s+2:
                    p=primes(q)[-1];t[p]=max(t[p],S-a+1)
    return t
@memo(None)
def failure_num(N,chosen,marks,target):
    return sum(comb(marks,i)*comb(N-marks,chosen-i) for i in range(max(0,chosen-(N-marks)),min(chosen,marks,target-1)+1))
def split_ok(M,m,S,R):
    t,u=requirements(M,m,S),requirements(M,m,R);active=set(t)|set(u)
    for P in range(S+1):
        N=m-2*P;x=S-P;den=comb(N,x);bad=0;single_ok=False
        for p in active:
            count=(rank_power(M,m,p)-1)//(p-1);O=m-ap(M,M//p,m)
            worst1=worst2=0;feasible=True
            for j in range(P+1):
                b=max(0,O-2*j)
                if b>N:continue
                worst1=max(worst1,failure_num(N,x,b,t[p]-j))
                worst2=max(worst2,failure_num(N,N-x,b,u[p]-j))
                feasible &= max(0,x-(N-b),t[p]-j)<=min(x,b,b+j-u[p])
            bad+=count*(worst1+worst2)
            if len(active)==1 and count==1 and feasible:single_ok=True
        if not single_ok and bad>=den:return False
    return True

def pair_ok(M,m,H,S,R):
    q=M//H;vals=[]
    for s in [S,R]:
        vals.append([(h,a,h//H*min(M//h,lower(h,m,s-a,a)))
                     for h in divisors(M)[1:-1] if h%H==0 and M//h!=3
                     for a in range(min(s,halfcap(M,h,m))+1)])
    for (h,a,v),(g,b,w) in product(*vals):
        if h==H and a+b>ap(M,g,m):continue
        if g==H and a+b>ap(M,h,m):continue
        if h==g==9 and rank_power(M,m,3)<9 and a+b>ap(M,9,m):continue
        if v+w<q+2:return False
    return True

def main():
    stats=Counter();repair_max=0
    for M in range(57,1126,6):
        if len(primes(M))<2:continue
        k=isqrt(M);U=M//3
        for s in (k,k+1):
            lo=T(s-1)+(s==k);hi=T(s)-1-(s==k+1)
            for y in range(lo,min(hi,M-1)+1):
                assert boundary_cap(M,s,y,lo,True)<y*(M-y),(M,s,y)
                stats['weak '+str(s-k)]+=1
        for m in range(1,isqrt(4*M-5)+1):
            if 2*F(m)<=M+1:continue
            for p in primes(M):
                if p>=5:
                    assert m//2-1>ap(M,M//p,m),(M,m,p)
                    stats['generation']+=1
            for s in range(m//2-1,min(k-1,(m+1)//2)+1):
                c=s-1;target=ceildiv(T(s)+1,2)
                if primes(U)==(U,):
                    assert T(c)+1>=target;continue
                assert nonfaithful(M,m,c,target),(M,m,c,target)
                for y in range(F(c),target):
                    if boundary_cap(U,c,y,F(c-1))<y*(U-y):continue
                    stats['faithful repair']+=1;repair_max=max(repair_max,M)
                    d=c-1;eq=F(d)
                    assert eq>U//primes(U)[0] and boundary_cap(U,d,eq,F(d-1))<eq*(U-eq)
                    assert nonfaithful(M,m,d,eq+1)
                    assert boundary_cap(U,c,y,F(c-1)+1)<y*(U-y)
            for skew in range(1+(m==2*k)):
                S=m//2-skew;R=m-S
                assert split_ok(M,m,S,R),(M,m,S,R,requirements(M,m,S),requirements(M,m,R))
                stats['split']+=1
                if m in (2*k-1,2*k):
                    for H in divisors(M)[1:-1]:
                        assert pair_ok(M,m,H,S,R),(M,m,H,S,R)
                        stats['pair']+=1
    print(dict(stats),'repair max',repair_max)
    assert stats=={'faithful repair':52,'generation':3424,'pair':2361,'weak 0':3850,'weak 1':4026,'split':2747}
    assert repair_max==441
if __name__=='__main__':main()
