#!/usr/bin/env python3
"""Exact scalar certificate for the chronological-gap mark-budget theorem.
No external libraries. No moment samples are used.
"""
from fractions import Fraction as F
from itertools import permutations
from math import factorial, comb
from functools import lru_cache
from collections import Counter
from itertools import product


def avg(k, special, t):
    """Mean of the per-mark factors over all orders of k distinct marks."""
    return sum((prod(1+(l-special)*t[p[l-1]] for l in range(1,k+1))
                for p in permutations(range(k))), F(0))/(factorial(k)*factorial(k+1-special))


def prod(it):
    a=1
    for x in it: a*=x
    return a


# For 1 <= k <= 6 compute rank-only average, distant-mark average, and
# maximum derivative in a coordinate other than the first, exactly.
DATA={}
for special in (0,1):
    for k in range(1,7):
        t=[F(1,j) for j in range(1,k+1)]
        c=avg(k,special,t)
        f=avg(k,special,[F(1)]+[F(0)]*(k-1))
        derivatives=[]
        for j in range(1,k):
            v=t.copy(); v[j]=0
            w=t.copy(); w[j]=1
            derivatives.append(avg(k,special,w)-avg(k,special,v))
        DATA[k,special]=(c,f,max(derivatives,default=F(0)))


@lru_cache(None)
def harmonic_upper(n):
    scale=10**6
    return F(sum((scale+j-1)//j for j in range(2,n+1)),scale)


def interval_bound(c,M,l,v,corrected):
    """Upper bound valid simultaneously for d>=M and l<=s/d<=v."""
    q=(1+v)/c
    assert q<1
    # Ordered pair distance bound, expressed as an unordered pair sum.
    b=(4*harmonic_upper(M)/M+(1-l)**2/4)/c**2
    # min of geometric and improved decomposition. All terms individually
    # monotone in the variables used for their interval upper bounds.
    U=[]; V=[]
    for k in range(1,7):
        t=k*(k-1)*b*q**(k-2)
        for special, dest in [(0,U),(1,V)]:
            C,A,D=DATA[k,special]
            dest.append(min(C*q**k,A*q**k+D*t))
    c7=F(8**6,factorial(7)**2)
    d7=F(7**7,factorial(7)**2)
    ordinary_tail=c7*q**7/(1-F(3,8)*q)
    special_tail=d7*q**7
    # Old repeated mark bound and new decomposition into base+excess slots.
    r1=(1-l+F(1,M))*(1-l+F(2,M))/(c**2*(1-q)**3)
    r2=(1-l)**2/(c**2*(1-2*v/c)**2*(1-q))
    r2+=min(F(4),6*(1-l))/(M*c**2*(1-q)**3)
    repeat=min(r1,r2)
    penalty=max([F(0),special_tail]+[y-x for x,y in zip(U,V)]) if corrected else F(0)
    return min(q/(1-q),sum(U)+ordinary_tail+repeat+penalty)


def verify(c,M,N,corrected):
    # cache the harmonic computation once per threshold
    vals=[interval_bound(c,M,F(i,N),F(i+1,N),corrected) for i in range(N)]
    assert max(vals)<1,(c,M,N,corrected,float(max(vals)))
    print('corrected',corrected,'slope',c,'threshold',M,'intervals',N,'max <=',float(max(vals)))


def finite_bound(d,s,G,corrected):
    H=G+1; A=d+s; X=d-s; q=F(A,H)
    hs=harmonic_upper(s)+1
    p=(4*((s+1)*hs-2*s)+4*X*(hs-1)+F(X*X,4))/H**2
    U=[]; V=[]
    for k in range(1,min(6,s)+1):
        T=prod(range(s-k+1,s+1))*F(A,s*H)**k
        t=k*(k-1)*p*q**(k-2)
        for special, dest in [(0,U),(1,V)]:
            C,A0,D=DATA[k,special]
            dest.append(min(C*T,A0*T+D*t))
    if s>=7:
        tail=F(8**6,factorial(7)**2)*q**7/(1-F(3,8)*q)
        stail=F(7**7,factorial(7)**2)*q**7
    else: tail=stail=F(0)
    B=0 if s==d else (X+1)*(X+2)
    r1=F(B,H**2)/(1-q)**3
    r2=F(X*X,H**2)/(1-F(2*s,H))**2/(1-q)+F(min(4*d,6*X),H**2)/(1-q)**3
    penalty=max([F(0),stail]+[y-x for x,y in zip(U,V)]) if corrected else F(0)
    return min(q/(1-q),sum(U)+tail+min(r1,r2)+penalty)


def compositions(d):
    if d==0: yield ()
    else:
        for v in range(1,d+1):
            for tail in compositions(d-v): yield (v,)+tail


@lru_cache(None)
def perm(qs,G,special):
    """Permanent of the exact per-mark charge matrix; repeated qs are labeled."""
    k=len(qs)
    if k==0: return F(1)
    H=G+1
    ans=F(0)
    for q,m in Counter(qs).items():
        i=qs.index(q)
        ans+=m*F(k+q-special,(k+1-special)*(k-special+H*q))*perm(qs[:i]+qs[i+1:],G,special)
    return ans


def composition_bound(e,G,corrected):
    d=sum(e); A=[F(0)]*(d+1); B=A.copy()
    for marks in product(*(range(v+1) for v in e)):
        k=sum(marks)
        if not k: continue
        j0=next(i for i,v in enumerate(marks) if v)
        qs=tuple(i-j0+1 for i,v in enumerate(marks) for _ in range(v))
        w=prod(comb(v+1,j) for v,j in zip(e,marks))
        A[k]+=w*perm(qs,G,0)
        if corrected: B[k]+=w*perm(qs,G,1)
    return sum(A)+(max(b-a for a,b in zip(A,B)) if corrected else 0)


def finite_checks():
    for d,ordinary,corrected in [(3,7,7),(4,10,11),(5,13,14),(6,16,17),(7,19,20),(8,22,24),(9,25,27)]:
        for G,sp in [(ordinary,False),(corrected,True)]:
            b=max(composition_bound(e,G,sp) for e in compositions(d))
            assert b<=1,(d,G,sp,b)
            print('composition',d,G,sp,'max <=',float(b),flush=True)
        perm.cache_clear()
    for sp,lo,hi,c in [(False,10,300,F(3)),(True,10,500,F(13,4))]:
        m=F(0)
        for d in range(lo,hi):
            G=(c.numerator*d+c.denominator-1)//c.denominator
            for s in range(1,d+1):
                b=finite_bound(d,s,G,sp)
                assert b<=1,(d,s,G,sp,b)
                m=max(m,b)
        print('finite shapes',sp,lo,hi-1,'max <=',float(m),flush=True)


if __name__=='__main__':
    for cfg in [(F(3),300,200,False),(F(29,10),500,400,False),
                (F(14,5),5000,1000,False),(F(16,5),500,400,True),
                (F(63,20),1500,500,True),(F(31,10),30000,5000,True)]:
        verify(*cfg)
    finite_checks()
