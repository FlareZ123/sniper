"""Exact checks for the pure-adjacent short-offset theorem (Python 3)."""
from fractions import Fraction as Q
from math import comb
from itertools import product


def mul(p,q):
    z=[Q(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): z[i+j]+=a*b
    return z


def F(l): return [Q(comb(l,j),2**(l-1)) if (l+j)%2 else Q(0) for j in range(l+1)]
def sigma(l): return (-1)**(l+1)
def T(ls):
    p=[Q(1)]
    for l in ls: p=mul(p,F(l))
    return p


def derivative(p): return [i*p[i] for i in range(1,len(p))]
def moment(p): return sum(a/Q(i+1) for i,a in enumerate(p))
def beta(n,h,p):
    # Independent binomial formula in X=(1-Y)/2.
    raw=[Q(1)]
    for k in range(len(p)-1): raw.append(raw[-1]*Q(h+1+k,n+2+k))
    return sum(a*sum(comb(j,k)*(-2)**k*raw[k] for k in range(j+1)) for j,a in enumerate(p))


def fold(ls):
    n=sum(ls); m=len(ls)
    for mask in range(1,(1<<m)-1):
        c=((1<<m)-1)^mask
        h=sum(ls[i] for i in range(m) if mask>>i&1)
        if h*2<n or (h*2==n and mask<c):
            yield h,(-1)**(h+mask.bit_count())


def parts(n,k,m):
    if k==1:
        if n>=m: yield (n,)
        return
    for a in range(m,n//k+1):
        for b in parts(n-a,k-1,a): yield (a,)+b


def identities():
    count=0
    for r,d,rho in product(range(4,8),range(3,10),[(),(2,),(3,),(2,2),(4,),(2,3,4)]):
        n=r*d; N=n-1; a=(d-1,)+(d,)*(r-1)
        if (N+len(a)+sum(rho)+len(rho))%2!=1: continue
        W=[Q(0)]+T(rho); Wp=derivative(W); U=beta(n,d,Wp)
        D=comb(N,d-1); eps=Q(0)
        for q in range(2,r//2+1):
            w=1 if 2*q==r else 2
            eps+=w*sigma(d)**(q-1)*Q(comb(r,q)*D,comb(n,q*d))*beta(n,q*d,Wp)/U
        for s in range(2,r-1):
            if s%2!=r%2: continue
            for b in parts(N,s,d+1):
                lhs=moment(mul(W,T(b)))-moment(mul(W,T(a)))
                S=sum(Q(sign*sigma(d-1)*D,comb(N,h))*beta(N,h,W) for h,sign in fold(b))
                rhs=Q(2*sigma(d-1),n*D)*(S-U*(2+eps)/(n+1))
                assert lhs==rhs,(r,d,rho,b,lhs,rhs)
                count+=1
    return count

# Truncated rational series in x=1/d.
K=3
one=[Q(1)]+[Q(0)]*K

def add(a,b): return [x+y for x,y in zip(a,b)]
def sc(a,c): return [x*c for x in a]
def times(a,b): return mul(a,b)[:K+1]
def inv(a):
    v=[1/a[0]]
    for n in range(1,K+1): v.append(-sum(a[j]*v[n-j] for j in range(1,n+1))/a[0])
    return v

def lin(a,b): return [Q(a),Q(b)]+[Q(0)]*(K-1)
def evalpoly(p,z): return sum(a*z**i for i,a in enumerate(p))
def beta_series(r,h,c,p):
    raw=[one]
    for i in range(len(p)-1): raw.append(times(raw[-1],times(lin(1,h+i),inv(lin(r,c+i)))))
    out=[Q(0)]*(K+1)
    for j,a in enumerate(p):
        for i in range(j+1): out=add(out,sc(raw[i],a*comb(j,i)*(-2)**i))
    return out

def coeff(r,j,W):
    b=r-1; z=Q(b-1,r); Wp=derivative(W)
    V=beta_series(r,j,1,W); U=beta_series(r,1,2,Wp)
    f=sc(times(times(lin(1,Q(1,r)),V),inv(U)),evalpoly(Wp,z)/evalpoly(W,z))
    for i in range(j): f=times(f,times(lin(1,i),inv(lin(1,-Q(i,b)))))
    assert f[0]==1
    return f

def series_checks():
    count=0
    for r,rho in product(range(4,10),[(),(2,),(3,),(2,3),(4,5)]):
        W=[Q(0)]+T(rho); a=Q(r,2*(r-1))
        rows=[coeff(r,j,W) for j in range(11)]
        for k,fact in [(1,1),(2,2),(3,6)]:
            v=[f[k] for f in rows]
            for i in range(2*k): v=[y-x for x,y in zip(v,v[1:])]
            assert all(x==a**k*Q(__import__('math').factorial(2*k),fact) for x in v)
            count+=len(v)
    return count

if __name__=='__main__':
    print('PASS exact signed folded derivative identities:',identities())
    print('PASS rational Taylor finite-difference diagnostics:',series_checks())
