#!/usr/bin/env python3
"""Exact lower certificate for a pure redistribution template.
Integer mass data. At each split [i,a,b], old private i allocates a,b
and its remainder to the new internal overlap. A bin is a flat list of
(edge, mass-to-left, mass-to-right) triples. Drain all terminal overlaps.
Only the proposal for a grid point uses float; all bounds use integers.
"""
from fractions import Fraction as Q
from pathlib import Path
from math import exp, isqrt
import argparse,json
# Directed interval arithmetic: endpoints in units of 2^-112.
# Log range reduction / atanh series as in A36's exact certificate.
S=1<<112
N=80

def ceil(a,b):return -((-a)//b)
def iv(x):
    x=Q(x);n=x.numerator*S;d=x.denominator
    return n//d,ceil(n,d)
def plus(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return plus(a,neg(b))
def mul(a,b):
    z=[x*y for x in a for y in b];return min(z)//S,ceil(max(z),S)
def scale(a,q):
    q=Q(q)
    if q<0:return neg(scale(a,-q))
    return a[0]*q.numerator//q.denominator,ceil(a[1]*q.numerator,q.denominator)
def unit_log(x):
    assert 1<=x<=2
    y=iv((x-1)/(x+1));y2=mul(y,y);p=y;r=iv(0)
    for k in range(N):
        r=plus(r,scale(p,Q(2,2*k+1)));p=mul(p,y2)
    # Remainder <= (9/4)*3^(-161) < 1/S.
    assert 9*S<4*3**(2*N+1)
    return r[0],r[1]+1
LOG2=unit_log(Q(2))
def logq(x):
    x=Q(x);assert x>0
    e=x.numerator.bit_length()-x.denominator.bit_length()
    r=x/(Q(2)**e)
    if r<1:e-=1;r*=2
    assert 1<=r<2
    return plus(unit_log(r),scale(LOG2,e))
def xlog(x):return scale(logq(x),x) if x else iv(0)
def logmean(d,delta):
    assert d>=0 and delta>0
    return sub(scale(sub(xlog(d+delta),xlog(d)),1/delta),iv(1))
def total(a):
    z=iv(0)
    for x in a:z=plus(z,x)
    return z
M=10**12

def v_lower(d,delta,x,y,D):
    if not x or not y or not d+delta:return 0
    lm=logmean(Q(d,D),Q(delta,D)) if delta else logq(Q(d,D))
    ell=lm[0]+logq(Q(x,D))[0]+logq(Q(y,D))[0]
    # V=exp((integral log d + log x + log y)/3). Propose a grid point;
    # a failed proposal is decreased or replaced by exact bisection.
    v=min(M,max(0,int(exp(ell/(3*S))*M)-2))
    def good(n):return not n or 3*logq(Q(n,M))[1]<=ell
    if not good(v):
        lo,hi=0,v
        while hi-lo>1:
            mid=(lo+hi)//2
            if good(mid):lo=mid
            else:hi=mid
        v=lo
    assert good(v)
    return v

def triples(row):
    assert len(row)%3==0 and all(type(x)==int and x>=0 for x in row)
    return zip(row[::3],row[1::3],row[2::3])

def cert(z):
    D=z['D'];assert type(D)==int and D>0
    d=[0,D,0];o={};P=0;counts=0
    for e,(split,bins) in enumerate(z['epochs']):
        if e:
            assert len(split)==3 and all(type(x)==int for x in split)
            i,a,b=split;assert 1<=i<len(d)-1
            c=d[i]-a-b;assert min(a,b,c)>=0
            d=d[:i]+[a,b]+d[i+1:]
            o={j+(j>=i):v for j,v in o.items()};assert i not in o;o[i]=c
        else:assert split==[]
        q=len(d)-2
        for row in bins:
            x=[0]*(q+1);y=[0]*(q+1);seen=set()
            for j,a,b in triples(row):
                assert j in o and j not in seen;seen.add(j)
                x[j]=a;y[j]=b;o[j]-=a+b;assert o[j]>=0
            delta=[a+b for a,b in zip(x+[0],[0]+y)]
            v=sum(v_lower(d[h],delta[h],x[h-1],y[h],D) for h in range(2,q))
            # (sum V_h)^1.5 >= sqrt(v^3/M)/M.
            P+=isqrt(v**3//M);counts+=1
            d=[a+b for a,b in zip(d,delta)]
            assert sum(d)+sum(o.values())==D and d[0]==d[-1]==0
    for j,a,b in triples(z['drain']):
        assert j in o and a+b==o[j];o[j]=0;d[j]+=a;d[j+1]+=b
    assert not sum(o.values()) and sum(d)==D and d[0]==d[-1]==0
    H=neg(total(xlog(Q(a,D)) for a in d if a))
    assert H[0]>0 and P>0
    return Q(P,M),Q(H[1],S),counts,len(d)-2

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('profile');ap.add_argument('--lower',default='1.675');args=ap.parse_args()
    p,h,n,q=cert(json.loads(Path(args.profile).read_text()))
    G=27*(p/h)**2
    assert G>Q(args.lower)
    print('EXACT lower:',args.lower,'; roots',q,'bins',n)
    print('Rational P lower',p,'; entropy upper',h)
    print('Diagnostic certified lower',float(G))
