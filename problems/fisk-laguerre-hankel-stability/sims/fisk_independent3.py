"""Independent exact A3 certificate for Fisk ordinary order four.
No imports from A92 or A95. Coefficients in ascending order, Python ints.
"""
from math import comb, factorial
from itertools import combinations
from fractions import Fraction

def clean(a):
    while len(a)>1 and a[-1]==0: a.pop()
    return a

def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i]+=x
    for i,x in enumerate(b): c[i]+=x
    return clean(c)

def sc(a,v):return clean([v*x for x in a])
def sub(a,b):return add(a,sc(b,-1))
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):c[i+j]+=x*y
    return clean(c)
def prod(*aa):
    z=[1]
    for a in aa:z=mul(z,a)
    return z

def deriv(a):return [i*a[i] for i in range(1,len(a))] or [0]
def shift(a,j=1):return clean([0]*j+a)
def signed(a):return [(-1)**k*v for k,v in enumerate(a)]
def lag(n):
    # p_n=n! L_n^(3)(-x); backward coefficient recurrence
    z=[1]
    for k in range(n,0,-1):
        num=z[-1]*k*(k+3)
        q,r=divmod(num,n-k+1);assert r==0
        z.append(q)
    return z[::-1]
def det4(m):
    # complementary 2-by-2 Laplace expansion, using first two rows
    def minor(r,i,j):return sub(mul(m[r][i],m[r+1][j]),mul(m[r][j],m[r+1][i]))
    z=[0]
    for i,j in combinations(range(4),2):
        k,l=(v for v in range(4) if v not in (i,j))
        z=add(z,sc(mul(minor(0,i,j),minor(2,k,l)),(-1)**(1+i+j)))
    return z

def wr4(N):
    q=[lag(j) for j in range(N-1,N+3)];m=[q]
    for _ in range(3):m.append([deriv(r) for r in m[-1]])
    return det4(m)

def density(N):
    r=lag(N)
    e=signed(r[::2]);o=signed(r[1::2]);P=add(mul(e,e),shift(mul(o,o)))
    assert len(P)==N+1 and all(v>0 for v in P)
    p1=deriv(P);p2=deriv(p1);p3=deriv(p2)
    Q=mul(P,P)
    C=sub(mul(P,p2),mul(p1,p1))
    D=add(sub(mul(Q,p3),sc(prod(P,p1,p2),3)),sc(prod(p1,p1,p1),2))
    W=add(add(mul(Q,p1),sc(shift(mul(P,C)),5)),sc(shift(D,2),2))
    assert W[0]>0 and all(v<=0 for v in W[1:]) and any(v<0 for v in W[1:]),N

def ratio(N):
    r=lag(N);p1=deriv(r);p2=deriv(p1);p3=deriv(p2)
    c=sub(mul(r,p2),mul(p1,p1))
    a=add(mul(r,p1),shift(c))
    b=sc(add(sc(mul(r,c),2),shift(add(sub(prod(r,r,p3),sc(prod(r,p1,p2),3)),sc(prod(p1,p1,p1),2)))),-1)
    W=wr4(N)
    assert len(W)==4*(N-1)+1 and W[-1]==12 and all(v>0 for v in W)
    z=prod(a,W,signed(b),signed(b));real=signed(z[::2])
    assert all(v>0 for v in real),N
    # Original Hankel itself: scaled by common factorial, no Wronskian reduction assumed.
    n=N-1; M=factorial(n+6)
    P=[[comb(k,j)*(M//factorial(j)) for j in range(k+1)] for k in range(n,n+7)]
    T=det4([[P[i+j] for j in range(4)] for i in range(4)])
    den=prod_int(factorial(n+3+j) for j in range(4))
    assert sc(T,den)==sc(shift(W,12),M**4),N

def prod_int(a):
    t=1
    for v in a:t*=v
    return t

def grid():
    def f(a,b):
        A=a**4;B=b**4
        return Fraction(A*(3*B-A)*B,(A+B)**3)
    worst=Fraction(100);n=0
    for i in range(10,100):
        for k in range(35,53):
            v=Fraction(0)
            for j in range(40):
                b=(i+1)*(400+5*j*(k+1))
                if 10*b<=13*40000:
                    a=i*(100+j*k);assert 0<a*4<=b and b**4<3*40000**4
                    v+=min(f(a,10000),f(b,40000))
            margin=v-Fraction(670,i*k)-Fraction(56,1000)
            assert margin>0
            worst=min(worst,margin);n+=1
    print('exact unrounded grid',n,'min margin',float(worst),flush=True)

if __name__=='__main__':
    grid()
    for N in range(1,100):density(N)
    print('independent exact density signs N=1..99 PASS',flush=True)
    for N in range(1,51):ratio(N)
    print('independent exact winding signs and ORIGINAL Hankel-Wronskian equality N=1..50 PASS',flush=True)
