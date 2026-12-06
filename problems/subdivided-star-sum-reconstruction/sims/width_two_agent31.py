#!/usr/bin/env python3
"""Exact diagnostics for width-two reconstruction and arithmetic sharpness.
No finite computation is a premise of the analytic theorem."""
from collections import Counter
from itertools import product
from math import gcd, isqrt
from random import Random


def moments(a, b, root, leaf):
    m = len(a)
    pa = [0]
    pb = [0]
    for x, y in zip(a, b):
        pa.append(pa[-1] + x)
        pb.append(pb[-1] + y)
    out = [0] * (2*m+3)
    out[1] += leaf**2
    for p in (pa, pb):
        for i in range(m):
            for j in range(i+1, m+1):
                out[j-i] += (p[j]-p[i])**2
    for i, j in product(range(m+1), repeat=2):
        for e in (0, 1):
            out[1+i+j+e] += (root+pa[i]+pb[j]+e*leaf)**2
    return out, [x-y for x, y in zip(pa, pb)]


def covariance(d, e):
    m = len(d)-1
    assert len(e) == m+1 and all((x-y)%2 == 0 for x,y in zip(d,e))
    a = [(x+y)//2 for x,y in zip(d,e)]
    b = [(x-y)//2 for x,y in zip(d,e)]
    R = [0] * (2*m+3)
    K = [0] * (2*m+3)
    for i in range(m+1):
        for j in range(i+1,m+1):
            v = (a[j]-a[i])*(b[j]-b[i])
            R[j-i] += v
            K[i+j] += v
    out = R[:]
    for i,k in enumerate(K[:-2]):
        out[i+1] += k
        out[i+2] += k
    return R,K,out


def spectrum(a,b,root=0,leaf=0):
    p = [0]
    q = [0]
    for x,y in zip(a,b):
        p.append(p[-1]+x); q.append(q[-1]+y)
    m=len(a)
    out=Counter({(1,leaf):1})
    for z in (p,q):
        for i in range(m):
            for j in range(i+1,m+1):
                out[j-i,z[j]-z[i]]+=1
    for i,j in product(range(m+1),repeat=2):
        for e in (0,1):
            out[1+i+j+e,root+p[i]+q[j]+e*leaf]+=1
    return out


def divisors(M):
    return [(g,M//g) for g in range(2,isqrt(M)+1) if M%g==0]


def allocate(M,u,v):
    a=gcd(M,u)
    b=M//a
    assert u%a==v%b==0 and a>=2 and b>=2
    return a,b


def run():
    rng=Random(3112026)
    bridge=0
    for _ in range(2000):
        m=rng.randrange(2,31)
        a=[rng.randrange(2) for _ in range(m)]
        b=[rng.randrange(2) for _ in range(m)]
        c,d=a[:],b[:]
        for i in range(m):
            if rng.randrange(2): c[i],d[i]=d[i],c[i]
        z,p=rng.randrange(2),rng.randrange(2)
        u,x=moments(a,b,z,p);v,y=moments(c,d,z,p)
        _,_,F=covariance(x,y)
        assert [i-j for i,j in zip(u,v)]==[2*i for i in F]
        bridge+=1
    # Arithmetic factorization lower bound, including all possible quadratic
    # residue alternatives in this finite diagnostic range.
    cases=0
    for M in range(3,401):
        ds=divisors(M)
        D=min((a+b-2 for a,b in ds),default=None)
        for v in range(1,M//2+1):
            for u in range(v,M-v+1):
                if u*v%M:continue
                a,b=allocate(M,u,v)
                r=u*v//M
                assert D is not None and u+v-2*r>=a+b-2>=D
                # The sharp local inequality follows from the minimum
                # quadratic defect and the parity of the normalized sum.
                h=u+v-2*r;s=u-v
                assert (h+2)**2-s*s>=4*M
                cases+=1
    # Direct literal full-spectrum collisions, both parity types of block.
    examples=0
    for g in range(3,20):
        delta=1 if g%2 else 2
        B=[0]*(g-1); B[(g-1-delta)//2]=1
        C=B[::-1]
        for k in range(2,9):
            a=[];b=[]
            for i in range(k):
                if i:
                    a.append(0);b.append(int(i==k-1))
                a+=B;b+=C
            A=a[:];D=b[:];i=(k-1)*g-1
            A[i],D[i]=D[i],A[i]
            assert (a,b)!=(A,D) and (a,b)!=(D,A)
            for root,leaf in product(range(2),repeat=2):
                assert spectrum(a,b,root,leaf)==spectrum(A,D,root,leaf)
            _,x=moments(a,b,0,0)
            assert min(x)==-1 and max(x)==1
            h=sum(t!=0 for t in x);s=sum(x);M=k*g
            assert h==delta*(k-1)+g-delta and s==delta*k-g
            if delta==1: assert (h+2)**2-s*s==4*M
            examples+=1
    # If two centered profiles attain the same pointwise minimum, the
    # highest-degree term forbids a nontrivial second-moment collision.
    pointwise=0
    for _ in range(2000):
        M=rng.randrange(3,101)
        x=[rng.randrange(-1,2) for _ in range(M)]
        y=[v*rng.choice((-1,1)) for v in x]
        if x==y or x==[-v for v in y]:continue
        R,K,F=covariance(x,y)
        assert any(F)
        deg=lambda a:max((i for i,x in enumerate(a) if x),default=-1)
        assert deg(K)+2>deg(R)
        pointwise+=1
    print('PASS literal moment bridges',bridge,'factor allocations',cases,
          'literal sharp/block collisions',examples,'pointwise degree obstructions',pointwise)


if __name__=='__main__':run()
