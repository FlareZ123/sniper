#!/usr/bin/env python3
"""Exact scalar certificate for the binary-rank-three greedy extraction theorem.
All inequalities use integers; no group enumeration, floating point or heuristic pruning.
"""
from math import isqrt
from collections import Counter
F=lambda m:1+(m+1)**2//4

def Q(c,L):
    assert c>=0 and L>=1
    a,r=divmod(c,L)
    return 1+(L-r)*(F(a)-1)+r*(F(a+1)-1)

def origin_cap(z):
    return isqrt(4*z-1)-1 if z>=1 else -1

def tri(n):
    return 3+n*(n-1)//2 if n>=2 else n+1

def grow(z,c,j,faith=None):
    # Olson: lambda >= min(ceil((|A|+1)/2),ceil((|C U -C|+2)/4)).
    # The elementary average lambda over distinct C is a second valid bound.
    for i in range(j):
        x=c-i
        assert x>0
        step=min((z+2)//2,(x+5)//4)
        avg=max(0,(z*(x-z+1)+x-1)//x)
        extra=0
        if faith is not None:
            g=faith[x]
            if g>=2:
                den=(4*z+g-2)**2
                extra=(8*g*z*z+den-1)//den
        z+=max(step,avg,extra)
    return z

def paired_seed(m,v,k=0,self_allowed=True):
    # s=self-opposite full bins (<=1), t=opposite 3-term blocks,
    # n=opposite 4-term blocks. At most k triple directions have order 3.
    d=(m-v)//2
    ns=[]
    for s in range(1+int(self_allowed)):
        for t in range(v+1):
            if d-s-t>=0 and (d-s-t)%2==0:
                n=(d-s-t)//2
                ns.append(n+t-min(t,k))
    return min(ns) if ns else -1

def paired_range(m,v):
    d=(m-v)//2
    D=(2*m-3-v*v)//4
    if D<1 or d<1:return 1,0
    lo=max(104,8*((F(m-1)+8)//8),8*(d+v+1))
    hi=min(8*((F(m)-1+D)//8),8*((F(m)-1)//7),
           8*(2*(F(m)-F(d-1)-F(d+v-1))//8))
    return lo,hi

def exponent3(M):
    k=0
    while M%3==0:k+=1;M//=3
    return k

def maxexp3(lo,hi):
    p=3;k=0
    while (lo//8+p-1)//p<=hi//8//p:
        k+=1;p*=3
    return k

def divisors(M):
    a=[]
    for h in range(1,isqrt(M)+1):
        if M%h==0:
            a.append(h)
            if h*h!=M:a.append(M//h)
    return sorted(a)

def lifts(m,M,e):
    """All possible proper period lifts.  p2 is a lower bound for |P[2]|."""
    ans=[]
    for h in divisors(M):
        if h%(2*e) or h==M:continue
        q=M//h;p2=max(2*e,8//(q & -q))
        if h%p2:continue
        L=e*h//p2
        amax=min(L-e,origin_cap(min(h-1,(F(m)-1)//q)))
        if amax>=0:ans.append((h,q,p2,L,amax))
    return ans

def cert(m,M,e,v,n,j,ls):
    """Can no affine 2e-coset be extracted by this selection scheme?"""
    b=n+j+(2 if e==2 else 0)
    if b>=m:return False
    a2=origin_cap((F(m)-1)//2)
    if e==1:
        if m-b<=a2:return False
    elif j+1>=(m-a2+1)//2:return False
    D=max(1,M-F(m)+1)
    for h,q,p2,L,amax in ls:
        for a in range(amax+1):
            c=max(0,m-b-a)
            if e==1:
                z=Q(c,L)
            else:
                r=max(0,v+n-j-a)
                c=max(c,r);r+=(c-r)%2
                z=Q((c+r)//2,L//2)+Q((c-r)//2,L//2)-1
            baseline=max(F(a),h-h//p2)
            if z>=q or h*z+(q-z)*baseline>=F(m) or (q-z)*h//p2<D:continue
            return False
    return True

def maxextra(m,M,e,v,n,ls):
    a2=origin_cap((F(m)-1)//2)
    hi=m-n-a2 if e==1 else (m-a2+1)//2-1
    lo=-1
    while hi-lo>1:
        j=(hi+lo)//2
        if cert(m,M,e,v,n,j,ls):lo=j
        else:hi=j
    return lo

def faithful_table(m,M,e):
    # D=C union -C union {0}; for a period of jD in G/E of order h,
    # its preimage has order e*h and origin occupancy at most a.
    # d=|D|-1 >= x.  Kneser gives |jD|-1 >= j*g(x).
    # We use only lower bounds on |D+P|-|P|: it is >=h (generation)
    # and at least d-2a (all nonzero directions outside P).
    hh=[]
    for h in divisors(M//e):
        if h==1 or h==M//e:continue
        q=M//(e*h);p2=max(e,8//(q & -q))
        if (e*h)%p2:continue
        a=min(e*(e*h)//p2-e,origin_cap(min(e*h-1,(F(m)-1)//q)))
        if a>=0:hh.append((h,a))
    ans=[0]
    for x in range(1,m+1):
        g=x
        for h,a in hh:g=min(g,h*max(1,(x-2*a+h-1)//h))
        ans.append(g)
    return ans

def exact(m,M,e,v=0):
    q=M//8;ls=lifts(m,M,e);faith=faithful_table(m,M,e)
    if e==1:
        for n in range(0,m):
            j=maxextra(m,M,e,v,n,ls)
            if j<0:break
            if grow(F(n),m-n,j,faith)>q:return True
        return False
    d=(m-v)//2
    nmax=paired_seed(m,v,0,M%16==0)
    if nmax<0:return True
    assert nmax<d
    for n in range(nmax,-1,-1):
        j=maxextra(m,M,e,v,n,ls)
        if j<0:continue
        if grow(tri(n),d+v-1,j,faith)>q:return True
    j=maxextra(m,M,e,v,0,ls)
    if j>=0:
        for n in range(min(j,d+v-1)+1):
            if grow(F(n),d+v-1-n,j-n,faith)>q:return True
    return False

def aggregate_cert(m,v,n,j,Mmin,Mmax):
    b=n+j+2
    r=v+n-j
    u=m-b
    A2=origin_cap((F(m)-1)//2)
    if j+1 >= (m-A2+1)//2 or u<=0:return False
    A3=origin_cap((F(m)-1)//3)
    hmax=Mmax//3
    while True:
        amax=min(A3,origin_cap(hmax-1))
        hh=min(hmax,Mmax//(max(0,u-amax)+2))
        if hh==hmax:break
        hmax=hh
    for h in range(4,hmax+1,4):
        qlo=max(3,(Mmin+h-1)//h)
        qhi=Mmax//h
        if h%8:
            qlo+=qlo%2;qhi-=qhi%2
        if qlo>qhi:continue
        a=min(h//2-2,origin_cap(min(h-1,(F(m)-1)//qlo)))
        if a<0:continue
        c=max(0,u-a,r-a)
        vv=max(0,r-a);vv+=(c-vv)%2
        z=Q((c+vv)//2,h//4)+Q((c-vv)//2,h//4)-1
        if z>=qhi or h*z>=F(m) or h*(3*qlo+z)>=4*F(m):continue
        return False
    return True

def agg(m,v,lo,hi):
    d=(m-v)//2;nmax=paired_seed(m,v,0,lo//16*16+16*(lo%16!=0)<=hi)
    if nmax<0:return True
    for n in (nmax,0):
        jl=-1;jh=(m-origin_cap((F(m)-1)//2)+1)//2-1
        while jh-jl>1:
            j=(jh+jl)//2
            if aggregate_cert(m,v,n,j,lo,hi):jl=j
            else:jh=j
        if jl>=0 and grow(tri(n),d+v-1,jl)>hi//8:return True
    return False

def run():
    totals=Counter();res=[]
    for m in range(14,2000):
        # Collision-free: at most one element per nonzero T-coset.
        lo=max(104,8*((F(m-1)+8)//8),8*(m+1));hi=8*((F(m)-1)//7)
        if lo<=hi:
            b=2*m//7;n=isqrt(m)
            if m>=110 and grow(F(n),m-n,b-n)>hi//8:
                totals['collision-free aggregate']+=1
            else:
                for M in range(lo,hi+1,8):
                    totals['collision-free exact']+=1
                    if not exact(m,M,1):res.append((m,M,1,0))
        for v in range(m%2,isqrt(2*m-7)+1,2):
            lo,hi=paired_range(m,v)
            if lo>hi:continue
            b=2*m//7;d=(m-v)//2;n=min(paired_seed(m,v,0,lo//16*16+16*(lo%16!=0)<=hi),b-2)
            if n<0:
                totals['infeasible block parity']+=1
                continue
            assert n<d
            if m>=110 and grow(tri(n),d+v-1,b-n-2)>hi//8:
                totals['paired cheap aggregate']+=1
                continue
            if agg(m,v,lo,hi):
                totals['paired improved aggregate']+=1
                continue
            for M in range(lo,hi+1,8):
                totals['paired exact']+=1
                if not exact(m,M,2,v):res.append((m,M,2,v))
        if m%100==0:print('at',m,dict(totals),'res',len(res),flush=True)
    print(dict(totals));print('residual rows',len(res),'max m',max((r[0] for r in res),default=0),'max M',max((r[1] for r in res),default=0))
    print(res)
    return totals,res
if __name__=='__main__':run()
