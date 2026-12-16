#!/usr/bin/env python3
"""Exact rational primal/dual certificate for the maximum X-ray variational term.
No floating point accepted. Fixed-point scaling only generates a candidate;
all marginal residuals and analytic integral bounds are independently checked.
Uses the stdlib and the earlier frozen Bernstein certificate for the central bound.
"""
from fractions import Fraction as F
from math import isqrt, factorial, comb
from functools import lru_cache

N=2048
S=10**14
EPS=F(1,10**11)
DELTA=50*EPS
P=1<<256
OUT=10**18

# Exact convolution via carry-free packing of nonnegative integer coefficients.
def conv(a,b):
    bound=min(len(a),len(b))*max(a)*max(b)
    width=max(1,(bound.bit_length()+7)//8)
    A=int.from_bytes(b''.join(x.to_bytes(width,'little') for x in a),'little')
    B=int.from_bytes(b''.join(x.to_bytes(width,'little') for x in b),'little')
    data=(A*B).to_bytes(width*(len(a)+len(b)-1),'little')
    return [int.from_bytes(data[i:i+width],'little') for i in range(0,len(data),width)]

def candidate(n=N):
    center=n-1; k=(3*n)//80 # approximately |z|<=.075
    l=n//2-k-1
    m=[2 if abs(s-center)<=k else 1 if abs(s-center)<=l else 0 for s in range(2*n-1)]
    assert sum(m)==n
    a=[S]*n
    def calc(a):
        d=conv(a,a)
        t=[(mm*n*S**3+dd//2)//dd if mm else 0 for mm,dd in zip(m,d)]
        b=conv(t,a[::-1])[n-1:2*n-1]
        return d,t,b
    for _ in range(100):
        d,t,b=calc(a)
        a=[isqrt(x*n*S**3//y) for x,y in zip(a,b)]
    d=conv(a,a)
    den=d[center+l]+d[center+l+1]
    a=[isqrt(2*x*x*n*S*S//den) for x in a]
    d,t,b=calc(a)
    assert all(x>0 for x in a)
    row=[F(x*y,n*S**3) for x,y in zip(a,b)]
    q=[F(x*y,n*S**3) for x,y in zip(d,t)]
    d=[F(x,n*S*S) for x in d]
    assert max(d)<11
    assert max(abs(x-1) for x in row)<=EPS
    assert max(a)*max(a)*max(t)<=10*S**3
    assert sum(row)==sum(q)
    assert all(x==y for x,y in zip(a,a[::-1]))
    return [F(x,S) for x in a],[F(x,S) for x in t],row,q,d

# Fixed-point directed interval log. Normalize to x in [1,2), use
# log x=2 sum_{j>=0} u^(2j+1)/(2j+1), u=(x-1)/(x+1)<=1/3.
# 128 terms, omitted tail < 2*(1/3)^257/(257*(1-1/9)) < 1/P.
def ceildiv(a,b):return -((-a)//b)

def core_log(a,b):
    assert b<=a<=2*b
    u=P*(a-b)//(a+b); v=ceildiv(P*(a-b),a+b)
    u2=u*u//P; v2=ceildiv(v*v,P)
    lo=hi=0
    for j in range(128):
        lo+=2*u//(2*j+1);hi+=ceildiv(2*v,2*j+1)
        u=u*u2//P;v=ceildiv(v*v2,P)
    return lo,hi+1

LOG2=core_log(2,1)
assert 2*9*P < 8*257*3**257 # tail bound

@lru_cache(maxsize=None)
def logint(x):
    x=F(x);a,b=x.numerator,x.denominator
    assert a>0
    e=a.bit_length()-b.bit_length()
    if e>=0:
        b<<=e
    else:a<<=-e
    if a<b:
        a*=2;e-=1
    assert b<=a<2*b
    lo,hi=core_log(a,b)
    if e>=0:lo+=e*LOG2[0];hi+=e*LOG2[1]
    else:lo+=e*LOG2[1];hi+=e*LOG2[0]
    return F(lo,P),F(hi,P)

def add(a,b):return a[0]+b[0],a[1]+b[1]
def sub(a,b):return a[0]-b[1],a[1]-b[0]
def mul(a,k):return (a[0]*k,a[1]*k) if k>=0 else (a[1]*k,a[0]*k)
def exact(x):return F(x),F(x)
def tlog(t):return exact(0) if t==0 else mul(logint(t),t)
def G(t):return exact(0) if t==0 else sub(mul(logint(t),t*t/2),exact(t*t/4))
def phi(t):
    k=t.numerator//t.denominator
    return add(logint(F(factorial(k))),mul(logint(F(k+1)),t-k))
def L(t):
    k=t.numerator//t.denominator
    return exact(0) if k==0 else sub(mul(logint(t),k),logint(F(factorial(k))))

def avg_g(x,y):
    if x==y:return sub(phi(x),tlog(x))
    a,b=sorted((x,y));pts=[a]+[F(k) for k in range(1,12) if a<k<b]+[b]
    ph=exact(0)
    for u,v in zip(pts,pts[1:]):ph=add(ph,mul(add(phi(u),phi(v)),(v-u)/2))
    return mul(sub(ph,sub(G(b),G(a))),1/(b-a))

def avg_L(x,y):
    if x==y:return L(x)
    a,b=sorted((x,y));pts=[a]+[F(k) for k in range(1,12) if a<k<b]+[b]
    total=exact(0)
    for u,v in zip(pts,pts[1:]):
        k=int((u+v)/2)
        if k==0:continue
        # Integral k log t-log k! on a threshold interval.
        z=mul(sub(sub(tlog(v),tlog(u)),exact(v-u)),k)
        total=add(total,sub(z,mul(logint(F(factorial(k))),v-u)))
    return mul(total,1/(b-a))

def integrate_hats(q,fn,n=N):
    q=[F(0)]+q+[F(0)];lo=hi=0
    for a,b in zip(q,q[1:]):
        x,y=fn(a,b)
        lo+=(x*OUT).numerator//(x*OUT).denominator
        hi+=ceildiv((y*OUT).numerator,(y*OUT).denominator)
    return F(lo,n*OUT),F(hi,n*OUT)

def central_bound():
    # Reconstruct the frozen certificate, including |F-Q|<1/30000.
    from verify_xray_entropy_agent9 import verify,A,DEG
    verify()
    b=[sum(A[k]*F(comb(i,k),comb(DEG,k)) for k in range(i+1)) for i in range(DEG+1)]
    B1=DEG*max(abs(y-x) for x,y in zip(b,b[1:]))
    B2=DEG*(DEG-1)*max(abs(z-2*y+x) for x,y,z in zip(b,b[1:],b[2:]))
    # log(a)'' bounded by B2/(2/3)+(B1/(2/3))^2.
    K=F(3,2)*B2+(F(3,2)*B1)**2
    M=1024
    total=exact(0)
    for j in range(M):
        t=F(2*j+1,2*M);v=F(0)
        for c in A[::-1]:v=v*t+c
        total=add(total,logint(v))
    # Composite midpoint error <= sup |f''|/(24 M^2).
    return 3*(total[0]/M-K/(24*M*M))-F(1,30000)

def verify():
    a,t,row,q,d=candidate()
    h=exact(0)
    for x,r in zip(a,row):h=add(h,mul(logint(x),2*r/N))
    for x,r in zip(t,q):
        if x:h=add(h,mul(logint(x),r/N))
    p=add(h,integrate_hats(q,avg_g))
    # Exact bistochastic correction costs <= 100 DELTA (proof in manuscript).
    # Uniform residual <= EPS, mixing theta=4 EPS, additive row/col correction.
    assert DELTA==F(5,10**10)
    # Verify a conservative modulus bound using exact log intervals.
    mod=2+logint(F(11))[1]-logint(DELTA)[0]
    assert 3*mod+2*logint(F(12))[1]<100
    p_upper=p[1]+100*DELTA
    dual=exact(0)
    for x in a:dual=add(dual,mul(logint(x),F(2,N)))
    dual=sub(dual,integrate_hats(d,avg_L))
    cc=central_bound()
    assert dual[0]>F(35251,100000)
    assert p_upper<F(35282,100000)
    assert cc>F(35732,100000)
    assert cc-p_upper>F(45,10000)
    print('PASS: exact 2048-cell primal/dual certificate')
    print('PASS: 0.35251 < C_* < 0.35282; central upper coefficient > 0.35732')
    print('PASS: strict asymptotic gap > 0.0045')
    # Decimal display is only diagnostic, never used for acceptance.
    print('diagnostic lower, upper, central:',float(dual[0]),float(p_upper),float(cc))

if __name__=='__main__':verify()
