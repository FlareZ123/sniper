#!/usr/bin/env python3
from itertools import product
from collections import defaultdict
from math import comb, isqrt
from fractions import Fraction
from functools import lru_cache

# Integer polynomials in p, ascending coefficients.
def norm(a):
    a=list(a)
    while len(a)>1 and a[-1]==0:a.pop()
    return tuple(a)
def add(a,b):return norm([(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))])
def neg(a):return tuple(-v for v in a)
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return norm(c)
def compose(a,b):
    c=(0,)
    for x in reversed(a):c=add(mul(c,b),(x,))
    return c
@lru_cache(None)
def power(n):return (0,)*n+(1,)
def shift(a,k):return norm([sum(a[j]*comb(j,i)*k**(j-i) for j in range(i,len(a))) for i in range(len(a))])
def positive(a,k):
    t=shift(a,k);return t[0]>0 and min(t)>=0

def R(n,d=(1,)):return n,d
def ra(a,b):return add(mul(a[0],b[1]),mul(b[0],a[1])),mul(a[1],b[1])
def rn(a):return neg(a[0]),a[1]
def rs(a,b):return ra(a,rn(b))
def rd(a,b):return mul(a[0],b[1]),mul(a[1],b[0])
def rc(a,b):return compose(a[0],b),compose(a[1],b)
Z=R((1,),power(1));C=R(power(1),(-1,1));ZERO=R((0,))
def mark(n):return R((1,),power(n))
def tail(m,g):
    if g>=m:return R(power(g-m),sub(power(g),(1,)))
    return R((1,),mul(power(m-g),sub(power(g),(1,))))
def U(A,B):return rd(rs(C,B),rs(B,A))
def strict_lt(A,B,cut):
    # all interval denominators are positive by construction on p>=cut
    return positive(sub(mul(B[0],A[1]),mul(A[0],B[1])),cut)

def words(N):
    def walk(t,marks,g):
        if t>N:
            yield tuple(marks);return
        yield from walk(t+1,marks,g)
        if not marks or t-marks[-1]>=g:
            yield from walk(t+1,marks+[t],t+1 if not marks else t-marks[-1])
    yield from walk(1,[],1)

def pairs(h,N):
    A=defaultdict(list);B=defaultdict(list)
    for w in words(N):
        k=tuple(m for m in w if m<h)
        (B if h in w else A)[k].append(w)
    for k in B:
        yield from product(A[k],B[k])

def coeff(A,B,h,n):
    N=[1-(i in B) for i in range(n+1)]
    E=[(i+h in B)-(i+h in A) for i in range(n+1)]
    assert E[0]==1
    H=[]
    for i in range(n+1):H.append(N[i]-sum(E[j]*H[i-j] for j in range(1,i+1)))
    return tuple(H)

@lru_cache(None)
def wb(w,N):
    S=ZERO
    for m in w:S=ra(S,mark(m))
    n=N+1
    if len(w)>=2:n=max(n,2*w[-1]-w[-2]);g=n-w[-1]
    elif len(w)==1:n=max(n,2*w[-1]+1);g=n-w[-1]
    else:g=n+1
    return S,ra(S,tail(n,g))

def ub(A,B,N):
    a0,a1=wb(A,N);b0,b1=wb(B,N)
    return U(a0,b1),U(a1,b0)

q0=[(U(ZERO,tail(1,2)),U(tail(3,4),Z))]
q1=[(U(mark(2),tail(1,2)),U(tail(2,3),ra(Z,mark(3)))),(U(mark(2),ra(Z,tail(4,3))),U(tail(2,3),Z))]

def main(cut=37,N=11):
    ct=0;skips=0;tested=0;fails=[]
    for a,b in pairs(3,N):
        ct+=1;H=coeff(a,b,3,3);T=tuple(reversed(H));c=1-(sum(T)%2);q=sub(T,(c,))
        if q[0]==0:skips+=1;continue
        l,h=ub(a,b,N)
        for L,H in (q1 if c else q0):
            L,H=rc(L,q),rc(H,q);tested+=1
            if not (strict_lt(h,L,cut) or strict_lt(H,l,cut)):
                fails.append((a,b,q,c))
    assert (ct,skips,tested)==(531,253,444)
    print('cut',cut,'N',N,'pairs',ct,'divisibility skips',skips,'interval checks',tested,'fails',len(fails),fails[:5]);return fails
q0refined=[(U(a0,b1),U(a1,b0))
           for a0,a1 in ((mark(3),tail(3,4)),(ZERO,tail(4,5)))
           for b0,b1 in ((ra(Z,mark(3)),tail(1,2)),(Z,ra(Z,tail(4,3))))]

def ev(a,x):
    n=0
    for v in reversed(a):n=n*x+v
    return n

def er(a,x):return Fraction(ev(a[0],x),ev(a[1],x))

@lru_cache(None)
def prime(n):return n>=2 and all(n%d for d in range(2,isqrt(n)+1))

@lru_cache(None)
def numeric_q(q,c,refine):
    bs=q1 if c else q0refined if refine else q0
    return [(er(l,q),er(h,q)) for l,h in bs]

def small(p,N=11):
    checks=0;surv=[]
    for a,b in pairs(3,N):
        l,h=(er(v,p) for v in ub(a,b,N))
        for T in range(l.numerator//l.denominator,h.numerator//h.denominator+1):
            c=1-(T%2);q=T-c
            if q<=p or not prime(q):continue
            for i,(L,H) in enumerate(numeric_q(q,c,p==3)):
                checks+=1
                if not (h<L or H<l):surv.append((a,b,q,c,i))
    return checks,surv

# h_q=2: floor bands from the mark-index-two proof, strengthened at q>=37.
Q2=[(U(mark(3),tail(2,3)),U(tail(3,4),mark(2))),
    (U(mark(4),tail(2,3)),U(tail(4,5),mark(2))),
    (U(ZERO,tail(2,3)),U(tail(5,6),mark(2)))]
T2=[(2,2,1),(1,1,1),(0,1,1)]

def large_k2_certificate():
    half=R((1,),(0,2));four=R((4,),(0,1))
    for i,(l,h) in enumerate(Q2):
        assert strict_lt(h,ra(R(T2[i]),four),37)
        if i<2:assert strict_lt(ra(R(T2[i]),half),l,37)
    for L in (U(ZERO,ra(mark(2),tail(6,4))),U(mark(5),tail(2,3))):
        assert strict_lt(ra(R(T2[2]),half),L,37)
    assert strict_lt(U(tail(6,7),ra(mark(2),mark(5))),ra(R(T2[2]),R((2,),power(2))),37)
    pairs8=list(pairs(3,8));assert len(pairs8)==74
    H=[coeff(a,b,3,5) for a,b in pairs8]
    assert max(abs(h[5]) for h in H if h[4]==0)==2
    assert {h[:4] for h in H if h[4:]==(0,0)}=={(1,0,0,0),(1,0,1,0),(1,1,1,0)}
    print('PASS 8 uniform q2 inequalities and',len(H),'formal-prefix cases')

@lru_cache(None)
def numeric_q2(q):return [(er(l,q),er(h,q)) for l,h in Q2]

def small_k2(p,N=11):
    checks=0;surv=[]
    for a,b in pairs(3,N):
        l,h=(er(v,p) for v in ub(a,b,N))
        # q^2 < U < (q+2)^2 for q>=5, so this interval includes every q.
        for q in range(max(p+1,isqrt(l.numerator//l.denominator)-2),isqrt(h.numerator//h.denominator)+1):
            if not prime(q):continue
            for i,(L,H) in enumerate(numeric_q2(q)):
                checks+=1
                if not (h<L or H<l):surv.append((p,a,b,q,i))
    return checks,surv

if __name__=='__main__':
    assert not main()
    count=0
    for p in (5,7,11,13,17,19,23,29,31):
        n,s=small(p);assert not s,(p,s);count+=n
    assert count==1266,count
    n,s=small(3)
    assert n==712 and set(s)=={((6,),(3,10),41,0,2),((4,9),(3,8),59,0,2)},(n,s)
    print('PASS',count,'small-prime checks; p=3:',n,'checks, residual prefixes',s)

    large_k2_certificate()
    count=0;residual=[]
    for p in range(3,257):
        if not prime(p):continue
        n,s=small_k2(p);count+=n;residual+=s
    assert count==42327,count
    assert len(residual)==69 and {(p,q,i) for p,a,b,q,i in residual}=={(3,5,1),(3,5,2)}
    print('PASS',count,'small-prime h_q=2 checks; 69 residual prefix bands, all (p,q)=(3,5)')
