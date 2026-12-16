"""Finite checks of cross-block isotropy, Gaussian neutral kernels and raw profiles."""
from itertools import product, combinations
from math import gcd

def gauss(n,r,p):
    if r<0 or r>n: return 0
    a=b=1
    for i in range(r):
        a*=p**n-p**i; b*=p**r-p**i
    assert a%b==0
    return a//b

def order(a,m):
    if m==1:return 1
    b,k=a%m,1
    while b!=1:
        b=b*a%m;k+=1
    return k

def indep(v,w,p):
    return any((v[i]*w[j]-v[j]*w[i])%p for i in range(len(v)) for j in range(i))

def check_isotropy(p,blocks,old):
    tags=[i for i,b in enumerate(blocks) for _ in range(b)]
    pairs=[(i,j) for i in range(len(tags)) for j in range(i) if tags[i]!=tags[j] or tags[i]==old]
    vectors=list(product(range(p),repeat=len(tags)))
    n=0
    for v in vectors:
        for w in vectors:
            if not indep(v,w,p):continue
            iso=all((v[i]*w[j]-v[j]*w[i])%p==0 for i,j in pairs)
            support={tags[i] for i in range(len(tags)) if v[i] or w[i]}
            assert iso==(len(support)==1 and old not in support)
            n+=1
    return n

ncheck=sum(check_isotropy(p,b,o) for p,b,o in [(3,[2,2,1],0),(3,[1,2,2],0),(3,[2,2],-1),(5,[1,2,1],0)])
print('independent pairs checked',ncheck)

def row_mod(n,J,p,M):
    r=[1]+[0]*J
    for t in range(n):
        r=[1]+[(r[i-1]+pow(p,i,M)*r[i])%M for i in range(1,J+1)]
    return r
count=0
for p in (3,5,7):
    for M in (2,4,8,11,13,16,25,26,40,49,65,81):
        if gcd(p,M)!=1:continue
        for J in range(1,5):
            den=1
            for i in range(1,J+1):
                den*=p**i-1
            k=order(p,M*den) if M*den<100000 else 0
            if k==0:
                z=M*den; k=z; d=2
                while d*d<=z:
                    if z%d==0:
                        k=k//d*(d-1)
                        while z%d==0:z//=d
                    d+=1
                if z>1:k=k//z*(z-1)
            while k<J:k*=2
            assert pow(p,k,M*den)==1
            for r in range(1,J+1):
                D=1
                for i in range(1,r+1):D*=p**i-1
                num=1
                for i in range(r):num=num*(pow(p,k-i,M*D)-1)%(M*D)
                assert num==0
                for i in range(J-r+1):assert pow(p,i*(k-r),M)*(num//D)%M==0
                count+=1
            if k<=10000:assert row_mod(k,J,p,M)==[1]+[0]*J
print('neutral Gaussian kernel checks',count)

from random import Random
rng=Random(23)
for p in (3,5,7):
    for M in (4,8,11,13,25,26):
        if gcd(p,M)!=1:continue
        for _ in range(20):
            J=5; target=[0,0]+[rng.randrange(M) for i in range(2,J+1)]
            a=[0]*(J+1)
            for i in range(J,1,-1):a[i]=(target[i]-sum(a[j]*gauss(j,i,p) for j in range(i+1,J+1)))%M
            for i in range(2,J+1):assert sum(a[j]*gauss(j,i,p) for j in range(i,J+1))%M==target[i]
            m=sum(i*a[i] for i in range(2,J+1));m+=(-m)%order(p,M*(p-1))
            assert pow(p,m,M*(p-1))==1
            assert (pow(p,m,M*(p-1))-1)//(p-1)==0
print('block triangularity and rank-one padding PASS')
