"""Exact certificates for the repeated 3-cycle obstruction and general degree formula."""
from fractions import Fraction as Q
from math import comb
from functools import lru_cache

@lru_cache(None)
def mu(n):
    p=2;s=1
    while p*p<=n:
        if n%p==0:
            n//=p;s=-s
            if n%p==0:return 0
        p+=1
    return -s if n>1 else s

@lru_cache(None)
def M(j,q):
    v=sum(mu(d)*q**(j//d) for d in range(1,j+1) if j%d==0)
    assert v%j==0
    return v//j

def repeated(j,m):
    n=j*m
    f=[comb(M(j,q)+m-1,m) for q in range(1,n+2)]
    a=[sum((-1)**i*comb(n+1,i)*f[k-i] for i in range(k+1)) for k in range(n+1)]
    assert a[0]==0 and all(x>=0 for x in a)
    while a and not a[-1]:a.pop()
    return a[1:]

def rem(a,b):
    a=list(map(Q,a));b=list(map(Q,b))
    while a and len(a)>=len(b):
        c=a[-1]/b[-1];s=len(a)-len(b)
        for i,v in enumerate(b):a[i+s]-=c*v
        while a and not a[-1]:a.pop()
    return a

def variations(s):
    return sum(a!=b for a,b in zip(s,s[1:]))

def sturm(p):
    a=list(map(Q,p));b=[i*a[i] for i in range(1,len(a))]
    seq=[a,b]
    while b:
        c=[-v for v in rem(a,b)]
        if not c:break
        seq.append(c);a,b=b,c
    assert len(seq[-1])==1, 'non-squarefree'
    plus=[1 if f[-1]>0 else -1 for f in seq]
    minus=[v*(-1)**(len(f)-1) for f,v in zip(seq,plus)]
    return variations(minus),variations(plus)

assert repeated(3,1)==[2]
for m in range(2,8):
    p=repeated(3,m);vminus,vplus=sturm(p)
    assert vminus-vplus==len(p)-3
    print('m',m,'degree',len(p)-1,'Sturm V(-inf),V(+inf)',vminus,vplus,'exactly two nonreal roots')
p=repeated(3,8);d=len(p)-1
assert d==20 and p[1]**2*(d-1)<2*d*p[0]*p[2]

def R_T(m):
    f2=m+1;f3=comb(m+7,7);f4=comb(m+19,19)
    return Q(f3*f3,f2*f4),Q((3*m+1)*f3,f4)
R,T=R_T(9);assert T<1 and R<2*(1-T)
R,T=R_T(15);assert T<1 and R<1-T
print('PASS m=8 Newton violation; m>=9 Newton bound; m>=15 ordinary log-concavity bound')
