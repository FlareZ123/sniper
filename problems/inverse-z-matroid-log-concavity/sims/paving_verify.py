"""Independent exact regression for paving inverse-Z theorem (Python 3)."""
from itertools import combinations
from math import comb
from random import Random
from fractions import Fraction

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def masks(n,j):return [sum(1<<a for a in b) for b in combinations(range(n),j)]

def poly_from_lattice(V,r):
    """KLS palindromicity + incidence inversion, not the paving formula."""
    N=len(V)
    below=[[i for i,a in enumerate(V[:j]) if a&b==a] for j,b in enumerate(V)]
    Y={0:[1]}
    for j in range(1,N):
        P={j:[1]};Z={}
        for i in reversed(below[j]):
            d=r[j]-r[i];s=[0]*(d+1);s[d]=1
            for k in below[j]:
                if k<=i or V[i]&V[k]!=V[i]:continue
                for a,b in enumerate(P[k]):s[r[k]-r[i]+a]+=b
            p=[s[d-a]-s[a] for a in range((d+1)//2)]
            P[i]=p
            for a,b in enumerate(p):s[a]+=b
            assert s==s[::-1]
            Z[i]=s
        d=r[j];y=[0]*(d+1)
        for i in below[j]:
            sign=(-1)**(d-r[i]+1)
            for k,a in enumerate(Y[i]):
                for l,b in enumerate(Z[i]):y[k+l]+=sign*a*b
        Y[j]=y
        assert y==y[::-1]
    return Y[N-1]

def formula(n,k,hs):
    assert sum(C(h,k-1) for h in hs)==C(n,k-1)
    y=[]
    for i in range(k//2+1):
        v=sum(Fraction((k-1)*C(k-2,i)*C(h,k-1)*(n-h),(n-i)*(h-i)) for h in hs)
        if k%2==0 and i==k//2:
            v+=sum(Fraction(C(k-1,i)*C(h,k-1)*(h-k+1),(h-i)*(h-i+1)) for h in hs)
        assert v.denominator==1
        y.append(v.numerator)
    return y+y[-2::-1] if k%2==0 else y+y[::-1]

def check(n,k,hs,y):
    assert len(y)==k+1 and y==y[::-1] and min(y)>0
    assert all(y[i]**2>y[i-1]*y[i+1] for i in range(1,k))
    assert all(y[i]**2*C(k,i-1)*C(k,i+1)>=y[i-1]*y[i+1]*C(k,i)**2 for i in range(1,(k-1)//2))
    if k%2==0:
        m=k//2
        A,B,D=y[m-2],y[m-1],y[m]-y[m-1]
        assert D==Fraction(C(k-1,m)*C(n,k-1)*(n-k+1),(n-m)*(n-m+1))
        assert B>=m*D and m*A<=(m-1)*B

def make(n,k,rng):
    large=[]
    for _ in range(5):
        if n==k:break
        h=rng.randrange(k,n)
        a=sum(1<<v for v in rng.sample(range(n),h))
        if all((a&b).bit_count()<=k-2 for b in large):large.append(a)
    hs=large+[a for a in masks(n,k-1) if not any(a&b==a for b in large)]
    V=[a for j in range(k-1) for a in masks(n,j)]+hs+[(1<<n)-1]
    r=[a.bit_count() for a in V[:len(V)-len(hs)-1]]+[k-1]*len(hs)+[k]
    return [a.bit_count() for a in hs],V,r

if __name__=='__main__':
    rng=Random(78);count=0
    for n in range(3,10):
        for k in range(3,n+1):
            for _ in range(6):
                hs,V,r=make(n,k,rng)
                y=formula(n,k,hs)
                check(n,k,hs,y)
                assert poly_from_lattice(V,r)==y,(n,k,hs,y)
                count+=1
    print('independent exact KLS lattice checks:',count)
    count=0
    for n in range(4,51):
        for k in range(3,n+1):
            for h in {k-1,k,n-1,rng.randrange(k-1,n)}:
                if h>=n:continue
                a=C(h,k-1);b=C(n,k-1)-a
                y=[]
                for i in range(k//2+1):
                    v=Fraction((k-1)*C(k-2,i),n-i)*(Fraction(a*(n-h),h-i)+Fraction(b*(n-k+1),k-1-i))
                    if k%2==0 and i==k//2:
                        v+=Fraction(C(k-1,i)*a*(h-k+1),(h-i)*(h-i+1))
                    assert v.denominator==1
                    y.append(v.numerator)
                y=y+y[-2::-1] if k%2==0 else y+y[::-1]
                check(n,k,[],y);count+=1
    print('large single-hyperplane exact formula checks:',count)
