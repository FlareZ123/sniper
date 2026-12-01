#!/usr/bin/env python3
"""Exact diagnostics for the analytic third Newton-support theorem."""
from fractions import Fraction as Q
from itertools import permutations, product
from math import comb, factorial, lcm, prod
import random

def choose(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def mul(a,b,h):
    out=[0]*(h+1)
    for i,x in enumerate(a[:h+1]):
        if x:
            for j,y in enumerate(b[:h+1-i]):
                if y: out[i+j]+=x*y
    return out

def inverse(a,h):
    assert a[0]==1
    out=[1]+[0]*h
    for k in range(1,h+1):
        out[k]=-sum(a[j]*out[k-j] for j in range(1,k+1))
    return out

def moments(N,h,A,B):
    fs=[]
    for n in range(N+1):
        f=[1]+[0]*h
        for i in range(1,n):
            v=[1]+[(1+A-B)*choose(i,j)+B*choose(n,j) for j in range(1,h+1)]
            f=mul(f,v,h)
        fs.append(f)
    return fs

def params(A,B):
    return (1+A+B,1+A+3*B+A*B,
            4*A*A*B+3*A*A+4*A*B*B+12*A*B+5*A+9*B*B+5*B+2)

def symbolic_logs():
    import sympy as s
    A,B,n,i=s.symbols('A B n i', integer=True)
    C,E,K=params(A,B)
    U=1+A-B
    f1=U*i+B*n
    f2=U*i*(i-1)/2+B*n*(n-1)/2
    f3=U*i*(i-1)*(i-2)/6+B*n*(n-1)*(n-2)/6
    g1=s.summation(f1,(i,1,n-1))
    g2=s.summation(f2-f1**2/2,(i,1,n-1))+C**2*s.summation(i**2,(i,0,n-1))/2
    g3=s.expand(s.summation(f3-f1*f2+f1**3/3,(i,1,n-1))-C**3*s.summation(i**3,(i,0,n-1))/3)
    assert s.expand(g1-C*n*(n-1)/2)==0
    assert s.expand(g2-B*n*(n-1)/2-E*n*(n-1)*(n-2)/6)==0
    assert s.expand(24*g3.coeff(n,4)+K)==0
    for p in (4*E*C-K,4*C*C-E,8*E*C*C-K*C-E*E,K*C-3*E*C*C+3*E*E):
        assert all(x>=0 for x in s.Poly(s.expand(p),A,B).coeffs())
    print('symbolic log and coefficient-cone checks: PASS')

def central_table(M=7):
    count=0
    h=M+2
    for A,B in [(0,0),(1,0),(0,1),(1,1),(2,3),(3,2),(-2,3),(2,-1)]:
        C,E,K=params(A,B)
        assert C
        F=moments(2*M,h,A,B)
        inv=[inverse(x,h) for x in F[:M+1]]
        grid=[[mul(mul(F[i+j],inv[i],h),inv[j],h) for j in range(M+1)] for i in range(M+1)]
        for axis in (0,1):
            for p in range(1,M+1):
                for i in range(M,p-1,-1):
                    for j in range(M+1):
                        u,v=(i,j) if axis==0 else (j,i)
                        u0,v0=(i-1,j) if axis==0 else (j,i-1)
                        grid[u][v]=[x-y for x,y in zip(grid[u][v],grid[u0][v0])]
        for u,v in product(range(M+1),repeat=2):
            k=min(u,v); gap=abs(u-v); e=factorial(k)*C**k
            want=[Q(0)]*(h+1)
            if gap==0:
                want[k]=e
                R=(Q(B*k,C)+Q(2*E*k*(k-1),C)-Q(K*k*(k-1),4*C*C)+Q(E*E*k*(k-1)*(k-2),4*C**3))
                want[k+1]=e*(R-C*choose(k,2))
            elif gap==1:
                want[k+1]=e*Q(E*choose(k+1,2),C)
            elif gap==2:
                want[k+2]=e*(E*k*choose(k+2,2)-Q(K*choose(k+2,3),C)+Q(3*E*E*choose(k+2,4),C*C))
            for r in range(min(h,(u+v+2)//2)+1):
                assert grid[u][v][r]==want[r],(A,B,u,v,r,grid[u][v][r],want[r])
                count+=1
    print('independent bi-Newton kernel coefficients:',count,'PASS')

def V(seq):
    return prod(seq[j]-seq[i] for j in range(len(seq)) for i in range(j))

def lists(w,m):
    I=[0]; J=[w[0]]
    for k in range(m-1):
        I.append(I[-1]+1+w[k+1]); J.append(J[-1]+1+w[m+k])
    return I,J

def stencil(alpha,m):
    for w in product(*(range(k+1) for k in alpha)):
        I,J=lists(w,m)
        weight=(-1)**(sum(alpha)-sum(w))*prod(comb(k,x) for k,x in zip(alpha,w))
        yield I,J,weight,V(I)*V(J)

def detcoef(F,I,J,d):
    val=0;m=len(I)
    for p in permutations(range(m)):
        z=[1]+[0]*d
        for i,j in enumerate(p): z=mul(z,F[I[i]+J[j]],d)
        sign=(-1)**sum(p[i]>p[j] for j in range(m) for i in range(j))
        val+=sign*z[d]
    return val

def packed_check(m,d,alpha):
    st=list(stencil(alpha,m)); L=lcm(*(v for _,_,_,v in st))
    N=max(I[-1]+J[-1] for I,J,_,_ in st)
    cap=prod(2**i+2**N-1 for i in range(1,N))
    bound=factorial(m)*L*(1<<sum(alpha))*cap**m
    base=1<<(bound.bit_length()+2)
    A=base**(d+1);B=base
    F=moments(N,d,A,B)
    val=sum(w*(L//v)*detcoef(F,I,J,d) for I,J,w,v in st)
    nonzero=0
    for i in range((d+1)**2):
        val,x=divmod(val,base)
        if x>base//2: x-=base;val+=1
        assert abs(x)<=bound
        assert x>=0,(m,d,alpha,i,x)
        if i//(d+1)+i%(d+1)>d: assert x==0
        nonzero+=bool(x)
    assert val==0
    return nonzero,len(st)

def newton_samples():
    rng=random.Random(4101193)
    cases=[]
    for m in range(1,5):
        c=comb(m,2)
        for inc in (1,2,3):
            d=c+inc;D=2*inc
            for level in (D-2,D-1,D):
                alpha=[0]*(2*m-1)
                for _ in range(level): alpha[rng.randrange(len(alpha))]+=1
                cases.append((m,d,tuple(alpha)))
    z=nodes=0
    for m,d,alpha in cases:
        p,n=packed_check(m,d,alpha);z+=p;nodes+=n
    print('exact joint Newton samples:',len(cases),'stencil nodes:',nodes,'nonzero coefficients:',z,'PASS')

def group_inequality():
    n=0
    for m in range(2,101):
        for b in range(1,m+1):
            fixed=sum(a-1 for a in range(b,m+1))
            for t in range(1,m-b+2):
                extra=1+(m==2 and t==2)
                assert 3*(fixed+extra)>=4*t
                n+=1
    print('label-group inequality cases:',n,'PASS')

if __name__=='__main__':
    symbolic_logs();central_table();group_inequality();newton_samples()
