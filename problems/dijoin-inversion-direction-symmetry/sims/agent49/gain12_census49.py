#!/usr/bin/env python3
"""All-size universal gains +/-1 and +/-2 in the marked matching census.
See joint-spectral-descent-agent49.md, section 8.
Exact raw inversion or conservative post-sieve short-moment capacities.
"""
from functools import lru_cache as cache
from math import comb,factorial
from fractions import Fraction

@cache(None)
def component_weight(s,C,G):
    if not (0<G<=C<=s and (s-C)%2==0 and (C-G)%2==0):return Fraction(0)
    q=(s-C)//2
    if not q:return Fraction(int(G==s),s)
    u=(C-G)//2;v=(C+G)//2
    return Fraction(comb(q+u-1,u)*comb(q+v-1,v),q)

@cache(None)
def deleted_count(N,h1,h2,M):
    A=h1+2*h2
    if A==0:return int(M==0)
    if not A<=M<N or (M-A)%2:return 0
    k=(M-A)//2
    num=factorial(N-1)//factorial(N-1-M)*comb(k+A-1,k)
    den=2**h2*factorial(h1)*factorial(h2)
    assert num%den==0
    return num//den

def limits(l,o,cat):
    marks={'se':(1,0),'so':(0,1),'ee':(2,0),'eo':(1,1),'oo':(0,2)}
    e,a=marks[cat]
    return l-o-e,o-a

@cache(None)
def gain_moment(N,l,o,cat,C,q,kind,h,max_l=48):
    from marked_inactive117 import distribution
    base=distribution(N,l,o,cat,C,q,kind,max_l)
    if not base or h==0:return base
    out=[0]*len(base)
    he,ho=limits(l,o,cat)
    for h1 in range(max(0,h-he),min(h,ho)+1):
        h2=h-h1;A=h1+2*h2
        if A>C:continue
        for M in range(A,N,2):
            # Leave at least one A-edge per unselected component.
            if N-M<l-h:break
            num=deleted_count(N,h1,h2,M)
            rest=distribution(N-M,l-h,o-h1,cat,C-A,q,kind,max_l)
            for J,v in enumerate(rest):
                if v:
                    assert J<len(out)
                    out[J]+=num*v
    return tuple(out)

def mom_vectors(N,l,o,cat,C,q,kind,hmax,max_l):
    base=gain_moment(N,l,o,cat,C,q,kind,0,max_l)
    if not base:return ()
    ans=[base]
    for h in range(1,hmax+1):
        row=gain_moment(N,l,o,cat,C,q,kind,h,max_l)
        ans.append(tuple(row[j] if j<len(row) else 0 for j in range(len(base))))
    return tuple(ans)

@cache(None)
def exact_distribution(N,l,o,cat,C,q,kind,max_l=48):
    he,ho=limits(l,o,cat)
    hmax=min(he+ho,C)
    M=mom_vectors(N,l,o,cat,C,q,kind,max(0,hmax),max_l)
    if not M:return ((),(),())
    zero=[];one=[];tail=[]
    for J,T in enumerate(M[0]):
        a=sum((-1)**h*row[J] for h,row in enumerate(M))
        b=sum((-1)**(h-1)*h*row[J] for h,row in enumerate(M) if h)
        z=T-a-b
        assert min(a,b,z)>=0,(N,l,o,cat,C,q,kind,J,a,b,z)
        zero.append(a);one.append(b);tail.append(z)
    return tuple(map(tuple,(zero,one,tail)))

def capacities(T,M1,M2,M3):
    """Cumulative upper capacities for H=0,H<=1,all H."""
    u01=min(T,max(0,T-M2+2*M3))
    u0=min(u01,max(0,T-M1+M2))
    return u0,u01,T

def sieved_bins(cumulative,ratio,mult=1):
    """Sieve CUMULATIVE capacities, not differences (avoids floor loss)."""
    vals=[mult*v*ratio.numerator//ratio.denominator for v in cumulative]
    return vals[0],vals[1]-vals[0],vals[2]-vals[1]

def _raw_classes(N,l,o,cat,C,q,kind,max_l,exact):
    """(J,special,cumulative raw capacities), special and complement separate."""
    if exact:
        rows=exact_distribution(N,l,o,cat,C,q,kind,max_l)
        sp=exact_distribution(N,l,o,cat,C,q,'special',max_l) if kind=='cross' else ((),(),())
        for J in range(len(rows[0])):
            a=[row[J] for row in rows]
            b=[row[J] if J<len(row) else 0 for row in sp]
            assert all(x>=y for x,y in zip(a,b))
            for special,vec in ((False,[x-y for x,y in zip(a,b)]),(True,b)):
                if sum(vec):yield J,special,(vec[0],vec[0]+vec[1],sum(vec))
    else:
        rows=mom_vectors(N,l,o,cat,C,q,kind,3,max_l)
        if not rows:return
        sp=mom_vectors(N,l,o,cat,C,q,'special',3,max_l) if kind=='cross' else ()
        for J in range(len(rows[0])):
            a=[row[J] for row in rows]
            b=[row[J] if J<len(row) else 0 for row in sp] if sp else [0]*4
            assert all(x>=y for x,y in zip(a,b))
            for special,vec in ((False,[x-y for x,y in zip(a,b)]),(True,b)):
                if vec[0]:yield J,special,capacities(*vec)

def records(N,l,o,cat,C,cross,d,max_l,ratio=None,exact=False):
    """A6 records with universal gain caps and correct signed-order capacities.

    ratio=None requires exact=True; returns literal raw signed-order counts
    for use as a drop-in replacement of marked_gain49.refined_records.
    ratio=Fraction(...) returns *already sieved* capacities; do not sieve twice.
    """
    if ratio is None:
        assert exact
        ratio=Fraction(1)
    from tight import rank_even_kernel
    n=N//2;a0=n-C//2
    compat=(o==0 and cat=='se') or (o==2 and cat=='oo')
    if d not in ((N-l,N-l+1) if compat else (N-l+2,)):return ()
    kind='cross' if cross else 'same';out=[]
    for q in range(3):
        K=max(0,l-(N-d)-(q if cat in ('ee','eo','oo') else 0))
        for J,special,cumulative in _raw_classes(N,l,o,cat,C,q,kind,max_l,exact):
            s=J-q;assert s>=0
            mult=2 if not compat and not cross else 1
            for H,num in enumerate(sieved_bins(cumulative,ratio,mult)):
                if not num:continue
                kap=max(0,K-H)
                if not compat:
                    r=N-d-rank_even_kernel(o,cat)
                    out.append((r,True,a0,a0,s,s,kap,num))
                    if cross:out.append((r,True,a0+1,a0+1,s+int(special),s+int(special),kap,num))
                else:
                    r=N-d;low=d==N-l;ex=not low
                    if r>d:
                        if not low or r-2>d:continue
                        r-=2;ex=True
                    if cross:out.append((r,ex,a0,a0+1,s,s+int(low)+int(special),kap,num))
                    else:out.append((r,ex,a0,a0,s,s+int(low),kap,num))
    return tuple(out)

def raw_records(N,l,o,cat,C,cross,d,max_l,use_double=True):
    """Exact raw replacement for marked_gain49.refined_records."""
    return records(N,l,o,cat,C,cross,d,max_l,exact=True)
