#!/usr/bin/env python3
"""Exact rational replay for triangle-free cycle-complement minima.
No floating point is used in acceptance tests. The infinite determinant tail
uses the explicit Baker--Wustholz bound stated in the accompanying proof.
"""
from fractions import Fraction as F
from math import factorial, comb, gcd, lcm, isqrt
from functools import lru_cache

S=10**24
N=64
M=14

def rat_interval(q):
    q=F(q)*S
    return (q.__floor__(),q.__ceil__())
def add(a,b):return a[0]+b[0],a[1]+b[1]
def sub(a,b):return a[0]-b[1],a[1]-b[0]
def scale(a,k):return (a[0]*k,a[1]*k) if k>=0 else (a[1]*k,a[0]*k)
def div(a,k):
    assert k>0
    return a[0]//k,-((-a[1])//k)
def mul(a,b):
    v=[x*y for x in a for y in b]
    return min(v)//S,-((-max(v))//S)
def divpos(a,b):
    assert b[0]>0
    v=[F(x*S,y) for x in a for y in b]
    return min(v).__floor__(),max(v).__ceil__()
def atan_bounds(z,n):
    t=sum((-1)**k*z**(2*k+1)/ (2*k+1) for k in range(n))
    u=t+(-1)**n*z**(2*n+1)/(2*n+1)
    return min(t,u),max(t,u)
a=atan_bounds(F(1,5),40);b=atan_bounds(F(1,239),20)
PI_Q=(16*a[0]-4*b[1],16*a[1]-4*b[0])
PI=(rat_interval(PI_Q[0])[0],rat_interval(PI_Q[1])[1])
assert F(314,100)<PI_Q[0]<PI_Q[1]<F(22,7)
assert F(4)**50/factorial(50)<F(1,S)
assert 2*F(7,20)**81/(81*(1-F(7,20)**2))<F(1,S)

@lru_cache(maxsize=None)
def mag(k,l):
    """k/l in [0,1/2], reduced; bound |1+4cos(2pi k/l)|."""
    th=div(scale(PI,2*k),l);th2=mul(th,th)
    term=(S,S); c=term
    for j in range(1,25):
        term=div(mul(term,th2),(2*j-1)*(2*j))
        c=add(c,term) if j%2==0 else sub(c,term)
    c=(c[0]-1,c[1]+1)
    x=add((S,S),scale(c,4))
    assert not x[0]<=0<=x[1], (k,l,x)
    if x[1]<0:x=scale(x,-1)
    return x

def ln_unit(y):
    assert S<=y[0]<=y[1]<=21*S//10
    z=divpos(sub(y,(S,S)),add(y,(S,S)))
    assert 0<=z[0]<=z[1]<=7*S//20
    zz=mul(z,z);term=z;v=z
    for j in range(1,40):
        term=mul(term,zz);v=add(v,div(term,2*j+1))
    v=scale(v,2)
    return v[0],v[1]+1
LN2=ln_unit((2*S,2*S))
def ln(x):
    assert x[0]>0
    y=x;k=0
    while y[0]<S:y=scale(y,2);k-=1
    while y[0]>=2*S:y=div(y,2);k+=1
    return add(ln_unit(y),scale(LN2,k))

@lru_cache(maxsize=None)
def spectrum(l):
    ans=[]
    for k in range(l//2+1):
        g=gcd(k,l);x=mag(k//g,l//g)
        L=ln(x)
        assert -M*S<=L[0]<=L[1]<=M*S,(l,k,L)
        ans.append((x,L,1 if k==0 or 2*k==l else 2))
    return tuple(ans)

@lru_cache(maxsize=None)
def coeff(l):
    """Intervals for Taylor coefficients of F_l(1+z) to degree N."""
    a=[(0,0)]*(N+1)
    for x,L,m in spectrum(l):
        t=scale(x,m)
        for k in range(N+1):
            a[k]=add(a[k],t)
            if k<N:t=div(mul(t,L),k+1)
    return tuple(a)

def poly_bernstein(r):
    """Integer Bernstein numerators on [-1,1], shared denominator."""
    d=len(r)-1
    a=[2**j*sum((-1)**(k-j)*comb(k,j)*r[k] for k in range(j,d+1)) for j in range(d+1)]
    C=[comb(d,j) for j in range(d+1)]
    den=lcm(*C)
    return [sum(a[j]*comb(i,j)*(den//C[j]) for j in range(i+1)) for i in range(d+1)],den

def bern_positive(b,den,err,depth=0):
    # b/(den*S) are Bernstein coefficients. Need lower bound > err.
    if min(b)*err.denominator>err.numerator*den*S:
        return depth
    assert depth<12,('Bernstein subdivision failed',depth,float(F(min(b),den*S)),float(err))
    # Midpoint de Casteljau; keep a common scaled denominator 2^d * den.
    d=len(b)-1;tri=[b]
    for j in range(d):tri.append([x+y for x,y in zip(tri[-1],tri[-1][1:])])
    left=[tri[j][0]*2**(d-j) for j in range(d+1)]
    right=[tri[d-j][-1]*2**j for j in range(d+1)]
    return max(bern_positive(left,den*2**d,err,depth+1),bern_positive(right,den*2**d,err,depth+1))

def positive(combination,extra=0):
    """Certify G(p)=sum m_l F_l(p)+extra*p*(2-p)>0 on (0,2).
    Must have sum m_l*l=0 and hence G(0)=G(2)=0 (second moment 9).
    """
    assert sum(l*m for l,m in combination.items())==0
    a=[(0,0)]*(N+1);size=0
    for l,m in combination.items():
        size+=abs(m)*l
        for k,v in enumerate(coeff(l)):a[k]=add(a[k],scale(v,m))
    a[0]=add(a[0],(extra*S,extra*S));a[2]=sub(a[2],(extra*S,extra*S))
    mid=[(x+y)//2 for x,y in a]
    err=F(sum(k*(k-1)*max(mid[k]-a[k][0],a[k][1]-mid[k]) for k in range(2,N+1)),S)
    err+=F(size*25*M**(N+1),factorial(N-1))
    # Subtract affine endpoint interpolant from midpoint Taylor polynomial;
    # divide by (1-z^2). Coefficients >=2 do not change under subtraction.
    r=[0]*(N+1)
    for k in range(N,1,-1):r[k-2]=r[k]-mid[k]
    r=r[:-2]
    b,den=poly_bernstein(r)
    return bern_positive(b,den,err/2)

def value_at_one(l):
    return sum(x[0]*m for x,_,m in spectrum(l)),sum(x[1]*m for x,_,m in spectrum(l))
def value_at_half(l):
    lo=hi=0
    for x,_,m in spectrum(l):
        a=isqrt(x[0]*S);b=isqrt(x[1]*S)+1
        lo+=m*a;hi+=m*b
    return lo,hi

def derivative_positive_to_half(l):
    """F_l'/l-F_7'/7 >0 on p in [0,1/2]. Taylor at p=0, p=t/2."""
    K=64; a=[(0,0)]*(K+1)
    for h,m in [(l,7),(7,-l)]:
        for _,L,count in spectrum(h):
            t=scale(L,m*count)
            for k in range(K+1):
                a[k]=add(a[k],t)
                if k<K:t=div(mul(t,L),2*(k+1))
    C=[comb(K,j) for j in range(K+1)];den=lcm(*C)
    b=[sum(a[j][0]*comb(i,j)*(den//C[j]) for j in range(i+1)) for i in range(K+1)]
    err=F(14*l*14*3**7*7**(K+1),factorial(K+1))
    return bern_positive(b,den,err)

def tail_check():
    P,Q=21064340443043752,72581768084223025
    B=10**16
    v=F(1,4)
    lo=sum(F(comb(2*k,k),4**k*(2*k+1))*v**(2*k+1) for k in range(40))
    hi=lo+v**81/(1-v*v)
    rr=(F(1,4)+lo/(2*PI_Q[1]),F(1,4)+hi/(2*PI_Q[0]))
    assert gcd(P,Q)==1 and Q>2*B
    assert max(abs(x-F(P,Q)) for x in rr)<F(1,2*Q*B)
    # l>=10000 to 10^16: 4*2^l/Q^2 > 4096*15^(l/4).
    assert 4**4*16**10000>4096**4*Q**8*15**10000
    # l>=10^16: explicit log-form bound gives det>2^l/[4*(2l)^(2*10^12)].
    assert F(B,64)>2*10**12*49+14
    assert F(1,64)>F(2*10**12,B)
    assert 18*factorial(3)*2**3*64**4*3*4<10**12

def main():
    tail_check()
    bad=[];per_vertex_bad=[];s0,s1=2,-1;p15=15
    for l in range(2,10001):
        s0,s1=s1,-s1-4*s0;p15*=15
        det=2**(l+1)-s1
        assert det>0
        if l>=5 and det**4<p15:per_vertex_bad.append(l)
        if l>=11 and det**4<4096**4*p15:bad.append(l)
    assert len(per_vertex_bad)==38 and per_vertex_bad[0]==7 and max(per_vertex_bad)==603
    assert len(bad)==507 and max(bad)==1206
    depths=[]
    for r in (5,6,7):depths.append(positive({4:r,r:-4},extra=16))
    depths.append(positive({8:1,4:-2}))
    # At most one cycle of the four special lengths can survive.
    for c in ({5:2,10:-1},{5:1,6:1,4:-1,7:-1},{5:1,9:1,7:-2},
              {5:1,10:1,4:-2,7:-1},{6:2,4:-3},{6:1,9:1,4:-2,7:-1},
              {6:1,10:1,4:-1,7:-1,5:-1},{9:2,4:-1,7:-2},
              {9:1,10:1,4:-3,7:-1},{10:2,7:-2,6:-1}):
        depths.append(positive(c))
    for l in bad:
        if l==12:combination={12:1,4:-3}
        else:
            h,b,r=max((h,(l-r-7*h)//4,r) for r in (0,5,6,9,10) for h in range((l-r)//7+1) if l-r-7*h>=0 and (l-r-7*h)%4==0)
            combination={l:1,4:-b,7:-h}
            if r:combination[r]=-1
        depths.append(positive(combination))
    for l in per_vertex_bad[1:]:
        assert 4*value_at_half(l)[0]>l*value_at_half(4)[1]
        depths.append(derivative_positive_to_half(l))
    assert 4*value_at_one(7)[1]<7*value_at_one(4)[0]
    def val(l,z):
        a=coeff(l);lo=sum(F(v[0],S)*z**k for k,v in enumerate(a));hi=sum(F(v[1],S)*z**k for k,v in enumerate(a))
        err=F(l*25*M**(N+1),factorial(N+1))*z**(N+1)
        return lo-err,hi+err
    lo=F(58083,10**6);hi=F(58084,10**6)
    assert 4*val(7,lo)[1]<7*val(4,lo)[0]
    assert 4*val(7,hi)[0]>7*val(4,hi)[1]
    print('38 per-vertex determinant exceptions; 37 strict half/derivative comparisons')
    print('507 determinant-exception replacements, 3 residual bounds, C8 exclusion, 10 special-pair eliminations')
    print('C7 crossover certified in (1.058083,1.058084); max Bernstein depth',max(depths))

if __name__=='__main__':main()
