#!/usr/bin/env python3
"""Exact rational certificate for all low-p cycle minimizers.
Uses only the Python standard library. See low-p-cycle-minima-agent2.md.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial, gcd, isqrt

S=10**50
K=100
M=10**16
P,Q=21064340443043752,72581768084223025

def ceil(a,b):
    return -((-a)//b)

def rat(a,b=1):
    assert b>0
    return a*S//b,ceil(a*S,b)

def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    t=[x*y for x in a for y in b]
    return min(t)//S,ceil(max(t),S)
def scale(a,k):return (a[0]*k,a[1]*k) if k>=0 else (a[1]*k,a[0]*k)
def divi(a,k):
    assert k>0
    return a[0]//k,ceil(a[1],k)
def div(a,b):
    assert b[0]>0
    r=[F(x*S,y) for x in a for y in b]
    l,h=min(r),max(r)
    return l.numerator//l.denominator,ceil(h.numerator,h.denominator)
def absiv(a):
    assert not a[0]<=0<=a[1],a
    return neg(a) if a[1]<0 else a

# Alternating arctan series and Machin's formula. All arguments <= 1/2.
def atan(a):
    assert 0<=a[0]<=a[1]<=S//2
    t=a;z=mul(a,a);v=rat(0)
    for i in range(100):
        v=add(v,scale(divi(t,2*i+1),(-1)**i));t=mul(t,z)
    assert 2**201>S
    return v[0]-1,v[1]+1
PI=sub(scale(atan(rat(1,5)),16),scale(atan(rat(1,239)),4))
assert 3*S<PI[0]<PI[1]<4*S

def cos(a):
    assert 0<=a[0]<=a[1]<=4*S
    t=rat(1);v=t;z=mul(a,a)
    for i in range(1,51):
        t=divi(mul(t,z),(2*i-1)*(2*i))
        v=add(v,scale(t,(-1)**i))
    assert 4**102*S<factorial(102)
    return v[0]-1,v[1]+1

def small_log(a):
    assert S<=a[0]<=a[1]<=3*S
    t=div(sub(a,rat(1)),add(a,rat(1)))
    assert 0<=t[0]<=t[1]<=S//2+1
    z=mul(t,t);v=rat(0)
    for i in range(100):
        v=add(v,divi(t,2*i+1));t=mul(t,z)
    # True reduced argument <= 3, hence atanh parameter <= 1/2.
    assert 8*S<3*201*2**201
    v=scale(v,2)
    return v[0],v[1]+1
LOG2=small_log(rat(2))

def log(a):
    assert a[0]>0
    k=0
    while a[0]<S:a=scale(a,2);k-=1
    while a[0]>=2*S:a=divi(a,2);k+=1
    assert S<=a[0]<=a[1]<=3*S
    return add(small_log(a),scale(LOG2,k))

def verify_det():
    # beta = 1/4+atan(1/sqrt(15))/(2*pi)
    z=isqrt(15*S*S)
    beta=add(rat(1,4),div(atan(div(rat(1),(z,z+1))),scale(PI,2)))
    assert gcd(P,Q)==1 and M<Q<10**17
    e=sub(beta,rat(P,Q))
    assert max(abs(e[0]),abs(e[1]))*2*M*Q<S
    assert 4*20**2000>Q*Q*19**2000
    assert sub(log(rat(19,10)),divi(log(rat(5)),3))[0]>S//10
    r0,r1=2,-1;bad=[];eq=[];weak=[]
    for m in range(2,2000):
        r0,r1=r1,-r1-4*r0
        if m<3:continue
        d=2**(m+1)-r1;assert d>0
        if d**3<5**m:bad.append((m,d))
        if d**3==5**m:eq.append((m,d))
        if d*10**m<19**m:weak.append(m)
    assert bad==[(7,5),(31,937445)] and eq==[(3,5)]
    assert max(weak)==93
    # W(9)<8, thus a C4 or two C4s cost at most 8*beta_p.
    g=divi(scale(log(rat(25)),25),24)
    W9=sub(scale(g,8),scale(log(rat(9)),9))
    assert W9[1]<8*S
    print('determinant exceptions',bad,'equality',eq,'last weak 19/10 bound',max(weak),flush=True)

@lru_cache(None)
def moments(m):
    v=[rat(0) for _ in range(K+1)]
    for j in range(m//2+1):
        x=absiv(add(rat(1),scale(cos(divi(scale(PI,2*j),m)),4)))
        ell=scale(log(x),2)
        assert max(abs(ell[0]),abs(ell[1]))<20*S
        a=rat(1);w=1 if j==0 or 2*j==m else 2
        for k in range(K+1):
            v[k]=add(v[k],scale(a,w))
            if k<K:a=divi(mul(a,ell),k+1)
    return tuple(v)

# Difference of exact spectra, normalized by p(2-p), u=p/2.
# If D(0)=D(2)=0, D(2u)/(4u(1-u)) =
# -1/4 sum_{k>=2} A_k (1+u+...+u^{k-2}), A_k=sum c_i(2log x_i)^k/k!.
def comparison(m,repl):
    assert sum(repl)==m
    A=list(moments(m))
    for r in repl:A=[sub(a,b) for a,b in zip(A,moments(r))]
    # Bound Taylor tail uniformly (|2log x|<20, sum |c_i|<=2m).
    tail=F(2*m*100*20**101,3*factorial(101))
    assert tail<F(1,10**20)
    d=K-2;c=[0]*(d+1);v=rat(0)
    for j in range(d,-1,-1):
        v=add(v,divi(neg(A[j+2]),4));c[j]=v[0]
    # Convert lower power coefficient polynomial to exact Bernstein basis.
    b=[sum((F(c[j]*comb(i,j),comb(d,j)) for j in range(i+1)),F(0)) for i in range(d+1)]
    # Exact de Casteljau subdivision if needed.
    def cert(b,depth=0):
        if min(b)>tail*S:return 1,min(b)/S-tail
        assert depth<12,(m,repl,depth,min(b)/S)
        a=list(b);l=[a[0]];r=[a[-1]]
        while len(a)>1:
            a=[(x+y)/2 for x,y in zip(a,a[1:])];l.append(a[0]);r.append(a[-1])
        n,x=cert(l,depth+1);k,y=cert(r[::-1],depth+1)
        return n+k,min(x,y)
    return cert(b)

def verify_replacements():
    count=0;cells=0;least=F(10**9)
    for m in range(8,94):
        if m%3==0:continue # strict determinant gap suffices
        if m==8:r=[4,4]
        elif m==11:r=[4,7]
        elif m==31:r=[7]*4+[3]
        elif m%3==1:r=[7]+[3]*((m-7)//3)
        else:r=[7,7]+[3]*((m-14)//3)
        n,b=comparison(m,r);count+=1;cells+=n;least=min(least,b)
        print('replace',m,r,'cells',n,'margin>=',int(b*10**6),'/10^6',flush=True)
    assert count==57
    print('PASS comparisons',count,'Bernstein cells',cells,'minimum margin>=',int(least*10**6),'/10^6',flush=True)

if __name__=='__main__':
    verify_det();verify_replacements()
