#!/usr/bin/env python3
"""Finite scalar and character majorants for active cyclic least-primary.
The manuscript supplies all unbounded regions and monotone cutoffs.
No subset-family or full incidence-vector enumeration.
"""
from itertools import product
from math import gcd, lcm, prod
from mixed_rank_high41 import C, values, factors, partitions, term_bound
from mixed_rank_inactive41 import ratC, primes_upto, V


def eligible(p,g):
    fs=factors(g)
    return bool(fs) and fs[0][0]>=p and any(q>p and e>=2 for q,e in fs)


def cutoff(p,s,safe,start):
    L=start|1
    lo=L
    if safe(p,s,L):return L,L
    hi=lo
    while not safe(p,s,hi):
        hi=2*hi+1
    while hi-lo>2:
        mid=((lo+hi)//2)|1
        if safe(p,s,mid):hi=mid
        else:lo=mid
    assert safe(p,s,hi)
    return L,hi


def nsafe(p,s,g):
    v=s-1-s//p
    return C(g,v)>16*g*p*(p-1)*(s+1)


def wsafe(p,j,g):
    v=j-j//p
    return g>=3*j+1 and ratC((p-1)*g-2*p,p,v)>36*p*g*(2*j+1)


def zabs(p):
    return (p-1)//4 if p%4==1 else (p+1)//4


def nonweak():
    count=0;bad=[];intervals=[]
    for p in (3,5,7,11,13):
        for s in range(max(p,4),15):
            L,H=cutoff(p,s,nsafe,max((p+2)**2,s+1))
            if H>L:intervals.append((p,s,L,H))
            for g in range(L,H,2):
                if not eligible(p,g):continue
                B=C(2*g//p,s//p);E=C(g-1,s//2);Cm=C(2*g-2,s-1)
                for r in range(1+(s%2==0),p+1,2):
                    k=p*s+r
                    if k>=p*g-1:continue
                    count+=1
                    if Cm<=4*E+8*g*k*(p-1)*B:bad.append((p,g,s,r))
    assert (len(intervals),max(x[-1] for x in intervals),count)==(5,963,53)
    assert bad==[(3,g,4,2) for g in (25,49,75)]
    print('nonweak:',len(intervals),'intervals, max cutoff',max(x[-1] for x in intervals),
          '; profiles',count,'; residuals',len(bad))
    return bad,intervals


def weak():
    count=0;bad=[];intervals=[]
    for p in primes_upto(23):
        for j in range(p,25):
            L,H=cutoff(p,j,wsafe,max((p+2)**2,2*j+3))
            if H>L:intervals.append((p,j,L,H))
            for g in range(L,H,2):
                if not eligible(p,g):continue
                B=C(g//p,j//p);A=C(g-2,j)-C(g-2,j-1);k=(2*j+1)*p-1
                count+=1
                if p*zabs(p)*A<=(p*k*k+2*(p-1)*p*g*k)*B:bad.append((p,g,j))
    assert (len(intervals),max(x[-1] for x in intervals),count)==(31,3411,178)
    assert bad==[(3,g,3) for g in (25,49,75,121,125,147,169,175)] + [(3,25,j) for j in (4,5,6,7,9,10,11)]
    print('weak:',len(intervals),'intervals, max cutoff',max(x[-1] for x in intervals),
          '; profiles',count,'; residuals',len(bad))
    return bad,intervals


def rank1types(m,p):
    fs=factors(m);assert fs[0][0]==p
    for ps in product(*(list(partitions(e)) if q!=p else [(e,)] for q,e in fs)):
        if not any(len(part)>1 for part in ps[1:]):continue
        yield tuple(q**j for (q,e),part in zip(fs,ps) for j in part)


def divisors(n):
    fs=factors(n)
    return sorted(prod(q**j for (q,e),j in zip(fs,js))
                  for js in product(*(range(e+1) for q,e in fs)))


def ordercounts(ds):
    Q=lcm(*ds);N={}
    for q in divisors(Q):
        N[q]=prod(gcd(q,d) for d in ds)-sum(x for d,x in N.items() if q%d==0)
    assert sum(N.values())==prod(ds)
    return N


def signed_bound(m,k,q,h):
    if h>k:return 0
    if 2*q>k:return k-h+1
    return q*C(m//q-2,(k-h)//(2*q))


def tail(ds,p,k,signed=False):
    N=ordercounts(ds);m=prod(ds);L=0
    for q,n in N.items():
        if q<=p or q%p:continue
        assert n%(p-1)==0
        for u in range(1,p):
            h=(q//p)*u
            if signed and h%2==0:h+=q
            L+=(n//(p-1))*(signed_bound(m,k,q,h) if signed else term_bound(m,k,q,h))
    return L


def maxsigned(ds,k):
    Q=lcm(*ds);m=prod(ds)
    return sum(signed_bound(m,k,Q,h) for h in range(1,min(2*Q,k+1),2) if gcd(h,Q)==1)


def terminal_active(ns,ws):
    cn=cw=0
    for p,g,s,r in ns:
        k=p*s+r
        for ds in rank1types(p*g,p):
            L=tail(ds,p,k)
            cm=C(2*g-2,s-1);E=C(g-1,s//2)
            cn+=1
            assert p*cm>4*p*E+4*(p-1)*L
            print('nonweak terminal',ds,k,L,'margin',p*cm-4*p*E-4*(p-1)*L)
    for p,g,j in ws:
        k=(2*j+1)*p-1;A=C(g-2,j)-C(g-2,j-1)
        for ds in rank1types(p*g,p):
            L=tail(ds,p,k,True);J=maxsigned(ds,k);cw+=1
            assert p*zabs(p)*A>2*(p-1)*L+2*p*J
            print('weak terminal',ds,k,L,J,'margin',p*zabs(p)*A-2*(p-1)*L-2*p*J)
    assert (cn,cw)==(3,16)
    print('PASS all',cn+cw,'terminal high group/size majorants')


def low_exception():
    # Analytic low-band reduction leaves C_p x C_q^d and k=3p-1.
    # For these base d values and every larger d the scalar margin increases.
    for p,q,d in [(3,5,2),(3,7,3),(5,11,2)]:
        g=p*q**(d-1);k=3*p-1;s,r=divmod(k-1,q);r+=1
        O,E=values(q,g,s,r)
        assert min(abs(O+E),abs(O-E))>(p-1)*V(p,k)+k*(k+3)//2
        print('low exceptional family',p,q,'d>=',d,'margin',min(abs(O+E),abs(O-E)))
    # Last cell C3 x C7^2, k=8, b=t=(1,0,0) in odd coordinates.
    # Store coefficients of 1,z,z^2 for z^3=1, z!=1, then reduce.
    O,E=values(7,21,1,1);assert (O,E)==(-8,4)
    for e in (-1,1):
        L=[O+e*E,0,0];J=[0,0,0]
        for h in (3,6):
            for a in (1,2):
                for i in range(8-h+1):L[((i-1)*a)%3]+=1+e*(-1)**i
        for h in range(1,9):
            if gcd(h,21)==1:
                a=pow(h,-1,3)
                for i in range(8-h+1):J[((i-1)*a)%3]+=1+e*(-1)**i
        A=(L[0]-L[2],L[1]-L[2]);B=(J[0]-J[2],J[1]-J[2])
        assert A==(-8,0) and B==((4,0) if e==-1 else (-4,2)) and A!=B
        print('final low cell sign',e,'eta',A,'max',B)


if __name__=='__main__':
    ns,_=nonweak();ws,_=weak();terminal_active(ns,ws);low_exception()
