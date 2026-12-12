#!/usr/bin/env python3
"""Independent integer/rational checks of A94's gcd(M,6)=1 reduction.
No imports from A94. Verify every finite exceptional row with a direct search.
"""
from fractions import Fraction as R
from math import isqrt, gcd

def F(m):
    assert m >= 0
    return 1+(m+1)**2//4

def g(m): return F(m)-1

def Q(c,b):
    assert c >= 0 and b >= 1
    t,r=divmod(c,b)
    return 1+b*g(t)+r*(g(t+1)-g(t))

def prime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def lp(n):
    return next((d for d in range(2,isqrt(n)+1) if n%d==0),n)
def cap(h): return isqrt(4*h-5)
def feasible(M):
    for m in range(max(1,isqrt(2*M-2)-1),isqrt(4*M-5)+1):
        if 2*F(m)>M+1 and F(m-1)<M: yield m

def amax(M,h,m):
    return isqrt(4*min(h-1,(F(m)-1)//(M//h))-1)-1

def extraction_defect(h,L,d,m):
    return 4*h*L+h*(m-d)**2+2*h*L*(m-d)-L*(m*m+2*m+4)

def finite_prime_caps():
    # Independent stronger reduction: L=h and d=b simultaneously are
    # worst for the continuous expression. For h>=49, analytic tail.
    checked=0; raw_gaps=[]; repaired_gaps=[]; exceptions=[]
    for h in range(5,49):
        if not prime(h):continue
        b=cap(h)+1
        m0=isqrt(10*h-2)
        for a in range(b-1):
            for L in range(b,h+1):
                j=next(j for j in range(1,L//2+1) if j*(L-j)+F(a)>=h)
                d=a+2*j
                assert d<=b<=h-1 and d<=m0
                # This expression's successive difference is nonnegative
                # for m>=d, so checking until first positive is exhaustive.
                if h==L==5 and a==2:
                    assert j==1
                    for m in range(6,16):
                        c=m-d
                        gap=h*Q(c,L)-F(m)
                        assert gap==(-2 if m%10==4 else gap)
                        repaired=gap+5*(m%10==4)
                        assert repaired>=0
                        assert h*Q(c+10,L)-F(m+10)==gap
                        repaired_gaps.append(repaired)
                    continue
                m=m0
                while extraction_defect(h,L,d,m)<=0:
                    gap=h*Q(m-d,L)-F(m)
                    assert gap>=0,(h,L,a,m,gap)
                    raw_gaps.append(gap); exceptions.append((h,L,a,m))
                    m+=1
                checked+=1
    # Adaptive cap h=5 (origin size 2, outside bin size 3).
    m=6
    while extraction_defect(5,3,4,m)<=0:
        assert 5*Q(m-4,3)>=F(m)
        m+=1
    print('prime triples',checked+1,'finite nonperiodic exceptions',len(raw_gaps),'min gap',min(raw_gaps),'periodic repaired min gap',min(repaired_gaps))
    # Uniform h>=49 tail: use h,L=h,d<=2sqrt(h)+1 and
    # m0>=sqrt(10h-2)-1>3sqrt(h)-1. With m0<=sqrt(10h),
    # 4h+(m0-d)^2+2h(m0-d)-m0^2-2m0-4
    # >= 2h sqrt(h)-10h-2sqrt(10h)-4, positive for sqrt(h)>=7.
    # 2sqrt(10h)<7sqrt(h), and 2r^3-10r^2-7r-4 increases for r>=7.
    assert 2*7**3-10*7**2-7*7-4>0
    assert 6*7**2-20*7-7>0

def composite_caps():
    gaps=[]
    for h in range(25,169):
        if gcd(h,6)!=1 or prime(h):continue
        for l in range(5,h):
            if not (h%l==0 and prime(l)):continue
            b=cap(l)+1; w=2*(b//2); d=cap(h)-1+w
            assert d<h-1
            m=isqrt(10*h-2)
            assert m>=d
            while extraction_defect(h,h,d,m)<=0:
                for q in range(5,(2*F(m)-2)//h+1):
                    if gcd(q,6)!=1 or F(m-1)>=h*q:continue
                    gap=h*Q(m-amax(h*q,h,m)-w,h)-F(m)
                    assert gap>=0,(h,l,q,m,gap)
                    gaps.append(gap)
                m+=1
    assert gaps and min(gaps)>=0
    assert R(1)-R(31,130)-R(17,20)+R(31,130)*R(17,20)/2-R(1,169)>0
    print('composite lift exceptions',len(gaps),'min gap',min(gaps))

def tail(a,H,z,beta):
    f=lambda t:a*(beta-t)**2+H*t*(beta-t)-1-R(8,5)*t/H
    assert H>a and f(R(0))>0 and f(z)>0
    return min(f(0),f(z))

def budgets():
    # Exact rational checks, then enumerate by (h,q,m), rather than
    # dependent on the author's generated cases.
    z=R(9,20); beta=R(4,5)
    assert z*z>R(1,5)
    endpoints=[tail(R(5,3),R(7),z,beta),tail(R(29,10),R(53,10),z,beta),tail(R(5,3),R(591,100),z,beta)]
    gaps=[]
    for h,r in [(5,25),(7,12),(11,6),(13,4),(17,3),(19,3),(23,3),(25,3)]:
        l=lp(h); L=h//l*cap(l); H=R(isqrt(h*10000),100)
        endpoints.append(tail(R(h,L),H,R(1,r),beta))
        for q in range(5,r*r):
            if gcd(q,6)!=1:continue
            for m in feasible(h*q):
                a=amax(h*q,h,m)
                # Verify all feasible actual origin occupancies independently.
                for aa in range(a+1):
                    gap=h*Q(m-aa-m//5,L)-F(m)
                    assert gap>=0,(h,q,m,aa,gap)
                    gaps.append(gap)
    print('one-fifth origin-expanded rows',len(gaps),'min gap',min(gaps))
    beta=R(3,4)
    endpoints.extend(tail(a,H,z,beta) for a,H in [(R(25,8),R(7)),(R(4),R(7)),(R(11,6),R(11)),(R(37,11),R(608,100))])
    gaps=[]
    for h,r in [(11,26),(13,6),(17,4),(19,4),(23,4),(29,3),(31,3),(25,3),(35,3)]:
        l=lp(h); L=h//5+3 if h%5==0 else cap(h)
        H=R(isqrt(h*10000),100)
        endpoints.append(tail(R(h,L),H,R(1,r),beta))
        for q in range(5,r*r):
            if gcd(q,6)!=1:continue
            for m in feasible(h*q):
                if m<60:continue
                for a in range(amax(h*q,h,m)+1):
                    gap=h*Q(m-a-m//4,L)-F(m)
                    assert gap>=0,(h,q,m,a,gap)
                    gaps.append(gap)
    print('large-m quarter origin-expanded rows',len(gaps),'min gap',min(gaps))
    # Small-m proof: all h,q satisfying 5<=h,q and M<=1800.
    gaps=[]; repairs={5:0,7:0}
    for h in range(5,361):
        if gcd(h,6)!=1:continue
        l=lp(h); L=h//l*cap(l)
        for q in range(5,1801//h+1):
            if gcd(q,6)!=1:continue
            M=h*q
            for m in feasible(M):
                if m>=60:continue
                for a in range(amax(M,h,m)+1):
                    c=m-a-m//4
                    z0=Q(c,L)
                    if h%5==0 and m>=40:
                        if h==5:
                            e=min(3,c); z0=max(z0,Q(c-e,1)+e)
                        else:z0=max(z0,Q(c,h//5+3))
                    if h*z0<F(m) and h==5 and a==2:
                        z0=max(z0,Q(c,2)); repairs[5]+=1
                    if h*z0<F(m):
                        assert h==7 and a==3 and m==56
                        # An origin of size 3 has >=5 support points;
                        # two collisions or a triple outside fill H using <=4 more.
                        assert 3+4<=m//5
                        z0=max(z0,Q(c-1,1)+1); repairs[7]+=1
                    gap=h*z0-F(m)
                    assert gap>=0,(h,q,m,a,gap)
                    gaps.append(gap)
    print('small-m quarter origin-expanded rows',len(gaps),'repairs',repairs,'min gap',min(gaps))
    print('tail polynomial smallest rational endpoint margin',min(endpoints))

def endpoint_census(M,k):
    mask=(1<<M)-1; half=M//2; capsum=k*(k+1)//2; capdouble=4*k+5
    def rot(x,t):
        t%=M
        return ((x<<t)|(x>>(M-t)))&mask if t else x
    weak=[]; hits=0; nodes=[0]*(k+1)
    def dfs(cand,start,W,A,AA,S):
        nonlocal hits
        j=len(W); nodes[j]+=1
        if j==k:
            hits+=1
            if S.bit_count()==capsum:
                # Reconstruct the sets from the raw representative list.
                E={0}|set(W)|{(-x)%M for x in W}
                assert len(E)==2*k+1 and {i for i in range(M) if A>>i&1}==E
                assert AA.bit_count()==len({(a+b)%M for a in E for b in E})
                sums={0}
                for x in W:sums|={(y+x)%M for y in sums}
                assert sums=={i for i in range(M) if S>>i&1}
                q=M//5; maxocc=max(sum(x%q==r for x in E) for r in range(1,q))
                weak.append((tuple(W),maxocc))
            return
        for p in range(start,len(cand)-(k-j)+1):
            x=cand[p]; A1=A|(1<<x)|(1<<(M-x))
            AA1=AA|rot(A,x)|rot(A,-x)|(1<<(2*x%M))|(1<<((-2*x)%M))
            if AA1.bit_count()>capdouble:continue
            S1=S|rot(S,x)
            if S1.bit_count()>capsum:continue
            dfs(cand,p+1,W+[x],A1,AA1,S1)
    dfs(list(range(2,half+1)),0,[1],1|2|(1<<(M-1)),1|2|4|(1<<(M-1))|(1<<(M-2)),3)
    dfs([x for x in range(1,half+1) if gcd(x,M)>1],0,[],1,1,1)
    print('endpoint',M,'nodes',nodes,'hits',hits,'weak',weak)
    assert all(occ>3 for _,occ in weak)

if __name__=='__main__':
    finite_prime_caps(); composite_caps(); budgets(); endpoint_census(65,8); endpoint_census(145,12)
    print('PASS')
