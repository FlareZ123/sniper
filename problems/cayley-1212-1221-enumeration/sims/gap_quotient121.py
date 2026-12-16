#!/usr/bin/env python3
"""Rank-free positive gap-rectangle quotient for saturated 1221 diagrams.
No external dependencies. State = (base count, free endpoint mask as tuple,
root-gap flags, left bounds, right bounds).  The unweighted option omits
free endpoint flags.  Reverse symmetry is exact; use --no-mirror to disable.
"""
from collections import Counter
from fractions import Fraction
from math import factorial
import argparse


def reverse(s):
    p,free,root,L,R=s
    N=len(L)-1
    return p,free[::-1],root[::-1],tuple(N-r for r in R[::-1]),tuple(N-l for l in L[::-1])


def canonical(s):
    return min(s,reverse(s))


def successor(s,i,j,k):
    p,free,root,L,R=s
    a,b,c=i+1,j+2,k+3
    N=len(L)-1
    ll=[];rr=[];gg=[]
    for g in range(N+4):
        if a<=g<c:
            ll.append(a);rr.append(c-1);gg.append(0)
        else:
            h=g-(a<=g)-(b<=g)-(c<=g)
            lo=L[h]+(i<L[h])+(j<L[h])+(k<L[h])
            hi=R[h]+(i<=R[h])+(j<=R[h])+(k<=R[h])
            if g<a:hi=min(hi,b-1)
            else:lo=max(lo,b)
            ll.append(lo);rr.append(hi);gg.append(root[h])
    ff=[]
    if free is not None and len(free)==N:
        for g in range(N+3):
            if g+1==a or g+1==c:ff.append(1)
            elif g+1==b:ff.append(0)
            else:
                h=g+1-(a<g+1)-(b<g+1)-(c<g+1)
                ff.append(int(free[h-1] and not i<h<=k))
    else:
        ff=[2]
    return p+root[j],tuple(ff),tuple(gg),tuple(ll),tuple(rr)


def step(states,mirror=True):
    out=Counter()
    for s,weight in states.items():
        _,_,_,L,R=s
        for j in range(len(L)):
            for i in range(L[j],j+1):
                for k in range(j,R[j]+1):
                    t=successor(s,i,j,k)
                    if mirror:t=canonical(t)
                    out[t]+=weight
    return out


def totals(states,n,weighted):
    out=Counter()
    for (p,free,*_),w in states.items():
        e=2*n-sum(free) if weighted else 0
        out[p,n-p,e]+=w
    return out


def convolution(a,b):
    out=Counter()
    for (p,q,e),v in a.items():
        for (r,s,f),w in b.items():out[p+r,q+s,e+f]+=v*w
    return out


def renewal_inverse(full,unit,n,weighted):
    # F=U+(1+t)FU; homogeneous degree n.
    v=Counter({x:Fraction(y,factorial(n)) for x,y in full[n].items()})
    for r in range(1,n):
        f=Counter({x:Fraction(y,factorial(r)) for x,y in full[r].items()})
        prod=convolution(f,unit[n-r])
        for (p,q,e),c in prod.items():
            v[p,q,e]-=c
            v[p,q,e+(1 if weighted else 0)]-=c
    assert all(c>=0 for c in v.values())
    return Counter({x:c for x,c in v.items() if c})


def run(nmax,weighted,mirror,literal):
    states=Counter({(0,() if weighted else (2,), (1,),(0,),(0,)):1})
    words=[()]
    full={};unit={}
    for n in range(nmax+1):
        full[n]=totals(states,n,weighted)
        if n>0:unit[n]=renewal_inverse(full,unit,n,weighted)
        print(n,len(states),sum(states.values()),flush=True)
        if n>0:print('unit', sorted(unit[n].items()),flush=True)
        if literal and n<=literal:
            from minimum_insert121 import describe,rectangles,build,insertions,connected
            chk=Counter(); uh=Counter()
            for w in words:
                d=describe(w);L,R=[],[]
                for l,j,r,b in rectangles(d):L.append(l);R.append(r)
                free=tuple(b-a for a,b in zip(d[7],d[7][1:])) if weighted else (2,)
                s=(len(d[8]),free,tuple(int(b==n) for b in d[6]),tuple(L),tuple(R))
                chk[canonical(s) if mirror else s]+=1
                if connected(d):uh[len(d[8]),len(d[9]),2*n-d[7][-1] if weighted else 0]+=Fraction(1,factorial(n))
            assert chk==states,(n,len(chk),len(states))
            if n>0:assert uh==unit[n],(n,uh,unit[n])
            if n<literal:words=[build(w,i,j,k) for w in words for i,j,k,b in insertions(describe(w))]
        if n<nmax:states=step(states,mirror)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--nmax',type=int,default=5);ap.add_argument('--unweighted',action='store_true');ap.add_argument('--no-mirror',action='store_true');ap.add_argument('--literal',type=int,default=4);a=ap.parse_args()
    run(a.nmax,not a.unweighted,not a.no_mirror,a.literal)
