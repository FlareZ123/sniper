"""Exact Fourier-Gram sign certificate (Python standard library only).

Nonnegative group-ring coefficients are packed into fixed-width integer blocks.
A priori bounds guarantee no carries. Cosine intervals use rational Machin/Taylor
bounds, not numerical root finding or floating-point signs.
"""
from fractions import Fraction as F
from math import factorial
from time import perf_counter


def arctan_bounds(x, terms=80):
    s=sum(((-1)**k*x**(2*k+1)/F(2*k+1) for k in range(terms)),F(0))
    t=s+(-1)**terms*x**(2*terms+1)/F(2*terms+1)
    return min(s,t),max(s,t)


def pi_bounds():
    a,b=arctan_bounds(F(1,5)); c,d=arctan_bounds(F(1,239))
    lo,hi=16*a-4*d,16*b-4*c
    den=1<<200
    return F(lo.numerator*den//lo.denominator,den), F(-((-hi.numerator*den)//hi.denominator),den)


def cos_bounds(x,terms=64):
    # The omitted tail alternates with decreasing magnitude from this index;
    # the argument is in [0,pi] (in fact below pi for our odd n).
    assert 0<=x<=4
    s=sum(((-1)**k*x**(2*k)/factorial(2*k) for k in range(terms)),F(0))
    t=s+(-1)**terms*x**(2*terms)/factorial(2*terms)
    return min(s,t),max(s,t)


def integer_cos_bounds(n,bits=144):
    lo,hi=pi_bounds(); scale=1<<bits
    ans=[]
    for j in range(n):
        k=min(j,n-j)
        a,b=2*lo*k/n,2*hi*k/n
        # cos decreasing on [0,pi]; n odd or even, k<=n/2.
        # For even n at k=n/2 the exact value is -1.
        if 2*k==n: ans.append((-scale,-scale)); continue
        l=cos_bounds(b)[0]; u=cos_bounds(a)[1]
        ans.append((l.numerator*scale//l.denominator,-((-u.numerator*scale)//u.denominator)))
    return ans,scale


def certificate(n,w):
    r=len(w); assert n>=r and all(isinstance(x,int) and x>0 for x in w)
    W=sum(w)
    # Bound total mass for every path/cycle polynomial by (n-1)! W^n.
    # This also bounds each coefficient of each *unreduced* product, so
    # packed multiplication and reduction never cause inter-block carries.
    bound=factorial(n-1)*W**n
    width=bound.bit_length()+1; limb=(1<<width)-1; groupbits=n*width; mask=(1<<groupbits)-1
    assert bound < (1<<width)
    def mul(a,b):
        c=a*b
        return (c&mask)+(c>>groupbits)
    K=[]
    for d in range(n):
        K.append(sum(v<<(width*((a*d)%n)) for a,v in enumerate(w)))
    C,scale=integer_cos_bounds(n)
    def evalbounds(p):
        l=u=0
        for a,b in C:
            x=p&limb; p>>=width
            l+=x*a; u+=x*b
        assert p==0
        return l,u
    m=n-1; end=1<<m; full=end-1
    # D[S,j] = sum over paths from 0, visiting precisely vertices in S,
    # ending at j+1 (j in S), as a polynomial modulo X^n-1.
    dp=[[0]*m for _ in range(end)]
    min_scaled=None; max_full=None; worst=None
    for S in range(1,end):
        s=S; total=0
        while s:
            bit=s&-s; s-=bit; j=bit.bit_length()-1; T=S^bit
            if not T: a=K[j+1]
            else:
                a=0;t=T
                while t:
                    b=t&-t;t-=b;i=b.bit_length()-1
                    a+=mul(dp[T][i],K[(j-i)%n])
            dp[S][j]=a
            total+=mul(a,K[-j-1])
        l,u=evalbounds(total)
        k=S.bit_count()+1
        den=scale*factorial(k-1)*W**k
        if S<full:
            assert l>0,(n,w,S,l,u)
            v=F(l,den)
            if min_scaled is None or v<min_scaled:min_scaled=v;worst=S
        else:
            assert u<0,(n,w,S,l,u)
            max_full=F(u,den)
    # Translation invariance: every nonempty support has a translate
    # containing 0. Singletons have positive diagonal W.
    assert min_scaled is not None and max_full is not None
    D=10**30
    print(f'r={r} n={n} weights={w} proper={full-1} worst_mask={worst} min_lower={min_scaled.numerator*D//min_scaled.denominator}/{D} full_upper={-((-max_full.numerator*D)//max_full.denominator)}/{D}',flush=True)
    return min_scaled,max_full


if __name__=='__main__':
    t=perf_counter()
    certificate(15,[3051050,2429839,1874225,1346112,851066,403753,43954])
    print('PASS elapsed seconds',perf_counter()-t)
