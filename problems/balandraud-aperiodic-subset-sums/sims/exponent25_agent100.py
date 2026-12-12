#!/usr/bin/env python3
"""Exact BGGH exponent-25 minimum-counterexample reduction.
No external dependencies. All decisions use integers/Fraction; asserts required.
See exponent25-reduction-agent100.md for additive and Fourier justification.
"""
from collections import Counter, defaultdict
from fractions import Fraction as R
from functools import lru_cache
from math import isqrt, factorial

SCALE=10**8
EXP_SCALE=10**36

def F(m): return 1+(m+1)**2//4

def Q(c,L):
    q,s=divmod(max(c,0),L)
    return 1+(L-s)*(F(q)-1)+s*(F(q+1)-1)

def origin(M,N,m):
    B=min(N-1,(F(m)-1)//(M//N))
    return -1 if B<1 else isqrt(4*B-1)-1

def rows():
    for D in range(3,10):
        M=5**D
        for m in range(1,isqrt(4*M-1)+1):
            if 2*F(m)>M: yield D,M,m

def transpose(counts):
    return 1+sum(F(sum(counts[j-1:]))-1 for j in range(1,len(counts)+1))

def lift_test(D,M,m,a,b,L,qs=None,B=5):
    """All lifted periods for a partial line interval extraction."""
    T=min(M,F(m));q=Q(m-a-b,L) if qs is None else qs
    if B*q<T or B*M//5<T:return False
    for j in range(2,D):
        N=5**j
        if B*(N//5)*Q(m-origin(M,N,m)-b,N)<T:return False
    return True

def line_structure():
    stage=Counter();fallback=partial=0
    for D,M,m in rows():
        for a in range(origin(M,5,m)+1):
            # Rule out n=5 with k0=1; if the balanced bound misses,
            # the selected bin retains exactly 3 copies, hence unequal
            # transpose layer lengths. The only exceptions have c=0 mod 10.
            q=Q(m-a-2,5)
            if 5*q<min(M,F(m)):
                c=m-a-2
                assert a==2 and c%10==0
                q+=1;stage['nonuniform']+=1
            assert lift_test(D,M,m,a,2,5,qs=q),(D,m,a,5)
            stage[5]+=1
            # With cap 4, every bin of size 4 yields full line extraction.
            k=next(k for k in (1,2) if k*(4-k)>=5-F(a))
            assert lift_test(D,M,m,a,2*k,4),(D,m,a,4)
            stage[4]+=1
            # If origin contains two terms, cap 2 follows.
            if a==2:
                assert lift_test(D,M,m,a,2,3),(D,m,a,3)
                stage[3]+=1
            # Claim sum of outside bin weights <=4-F(a).
            b=2*(5-F(a));L=2 if a==2 else 3
            if lift_test(D,M,m,a,b,L):
                stage['weight-direct']+=1;continue
            # Small fallback profiles. Try all complete bins; a triple
            # selection retains one virtual copy, a double retains none.
            assert D==3,(D,m,a,'fallback rank')
            for n3 in range((m-a)//3+1 if L==3 else 1):
                for n2 in range((m-a-3*n3)//2+1):
                    n1=m-a-3*n3-2*n2
                    if n2+2*n3<5-F(a):continue
                    fallback+=1;found=False;full=False
                    for k3 in range(n3+1):
                        for k2 in range(n2+1):
                            b=2*(k2+k3);B=min(5,F(a)+k2+2*k3)
                            q=transpose((n1+k3,n2-k2,n3-k3))
                            if lift_test(D,M,m,a,b,L,qs=q,B=B):
                                found=True;full|=(B==5)
                    assert found,(D,m,a,n1,n2,n3)
                    partial+=not full
    return stage,fallback,partial

@lru_cache(None)
def cap(N,h,C):
    """Upper bound on a coset of an order-N subgroup with h elements of
    order dividing 5, assuming at most C ordered collisions in every line."""
    L=N//h;budget=C*(h-1)//4
    def pairs(n):
        q,s=divmod(n,L);return L*q*(q-1)+2*s*q
    lo,hi=0,N+1
    while lo+1<hi:
        m=(lo+hi)//2
        if pairs(m)<=budget:lo=m
        else:hi=m
    return lo

@lru_cache(None)
def subgroup_cap(j,C):
    N=5**j
    return max(cap(N,5**k,C) for k in range((j+1)//2,j+1))

def profiles(M,m):
    for a in range(origin(M,5,m)+1):
        for n3 in range(2 if a<2 else 1):
            for n2 in range(4):
                n1=m-a-3*n3-2*n2
                if n1>=0 and 2*n3+n2<=4-F(a):yield a,n1,n2,n3

def remove_profile(D,M,m,prof,C):
    a,n1,n2,n3=prof;T=min(M,F(m))
    for k2 in range(n2+1):
        for k3 in range(n3+1):
            B=min(5,F(a)+k2+2*k3);b=2*(k2+k3)
            q=transpose((n1+k3,n2-k2,n3-k3))
            if B*q<T or B*M//5<T:continue
            for j in range(2,D):
                N=5**j;c=m-origin(M,N,m)-b
                if B*(N//5)*Q(c,subgroup_cap(j,C))<T:break
            else:return True
    return False

def adaptive(D,M,m):
    pp=list(profiles(M,m));C=8;steps=0
    while True:
        rr=[p for p in pp if not remove_profile(D,M,m,p,C)]
        if not rr:return None,steps
        c=max(a*(a-1)+2*n2+6*n3 for a,n1,n2,n3 in rr)
        assert c<=C
        if c==C:
            e=max(max(0,a-1)+n2+2*n3 for a,n1,n2,n3 in rr)
            return (C,e,max(a for a,*_ in rr)),steps
        C=c;pp=rr;steps+=1

def center(j,r):return (j+r//2)%r-r//2

def costs(r):
    """Integer costs <= SCALE * (-2 log cos(pi*j/r))."""
    out=[];P=10**16
    for j in range(r):
        x=R(223,71)*abs(center(j,r))/r
        y=sum((-1)**k*x**(2*k)/factorial(2*k) for k in range(7))
        assert 0<y<=1
        z=(1-y)/(1+y);z0=z.numerator*P//z.denominator
        odd=z0;z2=z0*z0//P;s=0
        for k in range(150):
            s+=4*odd//(2*k+1)
            odd=odd*z2//P
        out.append(s*SCALE//P)
    assert out[0]==0 and all(out[j]>0 for j in range(1,r))
    return out

def ceildiv(a,b):return -(-a//b)

@lru_cache(None)
def exp_upper(x2):
    """EXP_SCALE times upper bound on exp(-x2/(2*SCALE))."""
    q=min(10**6,x2*10000//(2*SCALE));den=10000*2**16
    v=ceildiv(EXP_SCALE*(2*den*den-2*q*den+q*q),2*den*den)
    for _ in range(16):v=ceildiv(v*v,EXP_SCALE)
    return v

def types(D,u):
    M=5**D;K=5**(D-u)
    for r,h,num in ((5,K,5**u-1),(5,K//5,K-5**u),(25,K//5,M-K)):
        if num:yield r,h,num

def weighted(m,A,cost):
    if A*len(cost)<m*m:return None
    sc=sorted(cost);s=t=0;best=0;test=set(sc)
    for k,c in enumerate(sc,1):
        s+=c;t+=c*c
        if A*k>m*m:
            root=isqrt(m*m*(k*t-s*s)//(A*k-m*m))
            U=(s+root)//k
            test.update((U,U+1))
    for U in test:
        if U>=0:
            W=sum(max(0,U-c)**2 for c in cost)
            best=max(best,m*U-isqrt(A*W))
    return best

def pack(M,m,r,cost,e):
    C=M//(r*5);a=min(origin(M,M//r,m),C+e,m)
    if a<0:return None
    cs=sorted(cost[1:]);n=m-a;ex=max(0,e-max(0,a-C))
    b=min(n,ex)*cs[0];n=max(0,n-ex);q,t=divmod(n,C)
    if q>len(cs) or (q==len(cs) and t):return None
    return b+C*sum(cs[:q])+(t*cs[q] if t else 0)

def lower(M,m,r,h,C,e,cost):
    assert M%(r*h)==0
    A=(M//(r*h))*(m+C*(h-1)//4)
    w=weighted(m,A,cost);p=pack(M,m,r,cost,e)
    if w is None or p is None:return None
    a=origin(M,M//r,m)
    return max(w,p,(m-a)*min(cost[1:]))

def orbit(M,m,r,h,C,e,cost,lb):
    if lb is None:return 0
    P=[]
    for t in range(1,(r+1)//2):
        if t%5==0:continue
        ct=[cost[j]+cost[t*j%r] for j in range(r)]
        l=lower(M,m,r,h,C,e,ct)
        if l is None:return 0
        P.append(max(2*lb,l))
    return max(2*sum(exp_upper(max(x2,2*p-x2)) for p in P)
               for x2 in [2*lb]+[p for p in P if p>=2*lb])

def sieve():
    cs={r:costs(r) for r in (5,25)};left=[];counts=Counter();hist=defaultdict(Counter)
    for D,M,m in rows():
        data,steps=adaptive(D,M,m)
        hist[D][data]+=1
        if data is None:continue
        C,e,a=data;d=min(F(m)-1,M-1)
        for u in range(1,D//2+1):
            lbs=[(r,h,num,lower(M,m,r,h,C,e,cs[r])) for r,h,num in types(D,u)]
            def max_excluded(L):
                if L is None:return True
                v=exp_upper(2*L)
                return (v*(M-1)**2<EXP_SCALE or
                        v*d*(M-1)<EXP_SCALE*(M-d))
            if all(max_excluded(L) for r,h,num,L in lbs):
                counts[D,'maximum']+=1;continue
            V=sum(num//(r-r//5)*orbit(M,m,r,h,C,e,cs[r],L) for r,h,num,L in lbs)
            if V*d<EXP_SCALE*(M-d):counts[D,'orbit']+=1;continue
            assert all(max_excluded(L) for r,h,num,L in lbs if r==5)
            left.append((D,u,m,C,e))
    return counts,hist,left

def partitions(n,cap=5,slots=24):
 def rec(k,n,slots,tail):
  if k==1:
   if 0<=n<=slots:yield (n,)+tail
   return
  for x in range(min(n//k,slots)+1):
   yield from rec(k-1,n-k*x,slots-x,(x,)+tail)
 yield from rec(cap,n,slots,())

def cost_profile(counts,cs,e):
 c=sorted(cs[1:]);i=0;z=e*c[0]
 for k in range(len(counts),0,-1):
  a=counts[k-1];z+=k*sum(c[i:i+a]);i+=a
 return z

def bound_profile(m,a,e,counts,originL):
 T=min(625,F(m));qbase=origin(625,125,m);n=m-a-e
 # k=2,3,4,5 select intervals 1..n-1; for r4 allow fixed k=2 too.
 # enumerate group counts; for r4 split selected into two modes.
 # monotonic selection may be enough.
 best=0
 for k2 in range(counts[1]+1):
  for k3 in range(counts[2]+1):
   for k4 in range(counts[3]+1):
    for k4b in range(counts[3]-k4+1):
     for k5 in range(counts[4]+1):
      g=k2+2*k3+3*k4+4*k4b+4*k5
      loss=2*(k2+k3+k4+k5)+4*k4b
      B=min(25,F(a)+g,5*min(5,1+max(0,a-originL)+g))
      rs=(counts[0]+k3,counts[1]-k2+k4,counts[2]-k3+k5,counts[3]-k4-k4b,counts[4]-k5)
      q=transpose(rs)
      Z=min(25,q,5*min(5,1+max(0,m-qbase-e-loss)))
      v=B*Z
      best=max(best,v)
      if v>=T:return True,best
 return False,best


def cyclic_kernel_sieve(left):
    cs=costs(25);grand=Counter()
    for D,u,m,C,e in left:
        assert D==4 and u==2
        (C0,e0,aL),_=adaptive(4,625,m);assert (C,e)==(C0,e0)
        d=min(F(m)-1,624);A=origin(625,25,m)
        total=low=0
        for a in range(A+1):
            assert m-a>=e
            for counts in partitions(m-a-e):
                total+=1
                lb=cost_profile(counts,cs,e);v=exp_upper(2*lb)
                if v*624**2<EXP_SCALE or v*d*624<EXP_SCALE*(625-d):continue
                low+=1
                ok,b=bound_profile(m,a,e,counts,aL)
                assert ok,(m,a,counts,lb,b)
        print('cyclic kernel',m,'profiles',total,'low-cost',low,'survivors',0,flush=True)
        grand['profiles']+=total;grand['low-cost']+=low
    print('cyclic kernel totals',dict(grand))

if __name__=='__main__':
    assert R(223,71)**2>9
    assert sum(R(5,3)**k/factorial(k) for k in range(8))>5
    assert 24>R(5,3)*10
    stage,fallback,partial=line_structure()
    print('line structure',dict(stage),'fallback profiles',fallback,'partial-only',partial,flush=True)
    counts,hist,left=sieve()
    print('adaptive caps',[(D,dict(h)) for D,h in sorted(hist.items())])
    print('Fourier excluded',sorted(counts.items()))
    print('residual',left)
    assert [(D,u,m) for D,u,m,C,e in left]==[(4,2,m) for m in range(35,50)]
    cyclic_kernel_sieve(left)
    print('PASS: no exponent-25 residual rows')
