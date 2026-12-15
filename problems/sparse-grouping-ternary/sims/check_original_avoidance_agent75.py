#!/usr/bin/env python3
"""Exact finite diagnostics for the original m-grouping length theorem.

Not the proof: all-length arguments are in the manuscript. No floating point.
"""
from fractions import Fraction as F
from itertools import accumulate
from random import Random


def groups(prefix, m, k, h=0):
    return [prefix[h+(i+1)*k]-prefix[h+i*k] for i in range(m)]


def avoids(b, e):
    m, s = len(b), sum(b)
    return sum(x*m*e.denominator >= e.numerator*s for x in b)*e.denominator > e.numerator*m


def all_avoid(a, m, e):
    p = [0, *accumulate(a)]
    return all(avoids(groups(p,m,k,h),e)
               for k in range(1,len(a)//m+1)
               for h in range(len(a)-m*k+1))


def mass_partitions(prefix, cuts):
    return [prefix[y]-prefix[x] for x,y in zip(cuts,cuts[1:])]


def check_coarse(prefix,m,t,cuts):
    n,s=len(prefix)-1,prefix[-1]
    k,r=divmod(n,m)
    assert k*t>=1 and m*t>=1 and len(cuts)-1<=t*m/2
    a=groups(prefix,m,k)
    b=groups(prefix,m,k,r)
    if not (avoids(a,1-t) and avoids(b,1-t)):
        return False
    assert F(s-prefix[m*k],s)<=4*t
    sa=sum(a)
    for v in (a,b):
        sv=sum(v)
        assert sum(abs(F(x,sv)-F(1,m)) for x in v)<=4*t
    # Independently integrate the piecewise uniform surrogate in fine cells.
    q=[]
    for x,y in zip(cuts,cuts[1:]):
        q.append(sum(F(a[j],s*k)*max(0,min(y,(j+1)*k)-max(x,j*k))
                     for j in range(m)))
    p=[F(x,s) for x in mass_partitions(prefix,cuts)]
    u=[F(y-x,n) for x,y in zip(cuts,cuts[1:])]
    assert sum(abs(x-y) for x,y in zip(p,q))<=2*F(len(p),m)+8*t
    assert sum(abs(x-y) for x,y in zip(q,u))<=10*t
    assert sum(abs(x-y) for x,y in zip(p,u))<=20*t
    return True


def check_tree(x,w):
    n=len(x)
    assert n and n&(n-1)==0 and len(w)==n
    def data(i,j):
        s=sum(w[i:j]); mu=sum(a*b for a,b in zip(x[i:j],w[i:j]))/s
        osc=sum(b*abs(a-mu) for a,b in zip(x[i:j],w[i:j]))/s/mu
        var=sum(b*(a-mu)**2 for a,b in zip(x[i:j],w[i:j]))/s
        return s,mu,osc,var
    nodes=[]
    l=1
    while l<=n:
        nodes.extend((i,i+l) for i in range(0,n,l));l*=2
    M=max(data(i,j)[2] for i,j in nodes)
    if not 0<M<=F(1,32):
        return False
    for i,j in nodes:
        s,mu,_,var=data(i,j)
        assert var<=64*M*M*mu*mu
        bad=[]
        def walk(a,b):
            v,z,_,_=data(a,b)
            if abs(z-mu)>4*M*mu:
                bad.append((a,b));assert abs(z-mu)<=8*M*mu
            elif b-a>1:
                c=(a+b)//2;walk(a,c);walk(c,b)
        if j-i>1:
            h=(i+j)//2;walk(i,h);walk(h,j)
        assert sum(data(a,b)[0] for a,b in bad)*4<=s
    return True


def main():
    rng=Random(750615)
    base=coarse=tree=0
    for m in range(2,15):
        for k in range(1,m):
            for rem in range(m):
                n=m*k+rem
                if n>=m*m:continue
                # The two partitions of an exact m*k window have the claimed
                # incidence bound, independently of any choice of weights.
                for j in range(k):
                    overlap=sum(max(i*k,j*m)<min((i+1)*k,(j+1)*m) for i in range(m))
                    assert overlap*k<=m+2*k<=3*m
                for _ in range(3):
                    e=rng.choice([F(1,5),F(1,2),F(3,4),F(9,10)])
                    roots=[rng.randrange(10,13) if _==0 else rng.randrange(1,20) for _i in range(n)]
                    a=[x*x for x in roots]
                    if all_avoid(a,m,e):
                        assert F(sum(roots)**2,n*sum(a))>=e**6/12
                        base+=1
    # Coarse rounding: independent first/last grouping checks, arbitrary cuts.
    for _ in range(500):
        t=rng.choice([F(1,8),F(1,12),F(1,20),F(1,30)])
        m=rng.randrange(4*t.denominator,9*t.denominator)
        k=rng.randrange(t.denominator,2*t.denominator)
        n=m*k+rng.randrange(m)
        a=[rng.randrange(100,103) for _i in range(n)]
        # Individual cells can have spikes; they need not be internally flat.
        for _i in range(max(1,n//100)):
            a[rng.randrange(n)] += rng.randrange(50,150)
        r=rng.randrange(2,int(t*m/2)+1)
        cuts=[0,*sorted(rng.sample(range(1,n),r-1)),n]
        coarse+=check_coarse([0,*accumulate(a)],m,t,cuts)
    # Near-flat weighted dyadic arrays and nested rare deviations. Child
    # length weights are in [L,L+1], so each dyadic split has ratio >=1/3.
    for _ in range(500):
        n=2**rng.randrange(2,7)
        w=[F(rng.randrange(9,11)) for _i in range(n)]
        if _%2:
            x=[F(rng.randrange(9900,10101),10000) for _i in range(n)]
        else:
            x=[F(1) for _i in range(n)]
            for l in range(1,n):
                if l&(l-1)==0:
                    j=rng.randrange(0,n//l)*l
                    for i in range(j,j+l):x[i]*=F(100+rng.randrange(-2,3),100)
        tree+=check_tree(x,w)
    assert base>100 and coarse>100 and tree>100
    print(f'PASS: {base} all-offset base cases, {coarse} two-window coarse checks, {tree} weighted stopping trees')

if __name__=='__main__':
    main()
