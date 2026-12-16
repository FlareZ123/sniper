#!/usr/bin/env python3
"""Exact terminal-interval classifier for subcritical literal PLRS.

Given the nonterminal prefix, classify every terminal 1 <= N < 2*r_m
which passes 2L-1 but subsequently fails. No floating roots or enumeration
of the terminal interval. Uses the A45 3L+O(sqrt L) subcritical horizon.
All polynomial arithmetic uses Python integers.
"""
from math import comb
from random import Random
import argparse


def peval(p, x):
    z = 0
    for a in reversed(p):
        z = z*x+a
    return z


def trim(p):
    p = list(p)
    while len(p)>1 and not p[-1]:
        p.pop()
    return p


def diff(p):
    # p(x+1)-p(x), lower degree than p.
    return trim([sum(p[j]*comb(j,i) for j in range(i+1,len(p)))
                 for i in range(len(p)-1)] or [0])


def append_run(out,a,b,sign):
    if a>b:
        return
    if out and out[-1][2]==sign and out[-1][1]+1==a:
        out[-1]=(out[-1][0],b,sign)
    else:
        out.append((a,b,sign))


def sgn(x):
    return (x>0)-(x<0)


def sign_runs(p, lo, hi):
    """Return disjoint consecutive maximal integer sign runs covering [lo,hi].

    Recurse on the forward difference, whose sign gives monotone p-values.
    A constant-sign difference interval [a,b] gives monotone p on [a,b+1].
    Use [a,b] for each part except the last, extended through hi. This gives
    disjoint coverage, avoiding repeated endpoints. Each monotone segment
    needs two binary searches for the thresholds 0 and 1 (integers).
    """
    if lo>hi:
        return []
    p=trim(p)
    if len(p)==1 or lo==hi:
        return [(lo,hi,sgn(peval(p,lo)))]
    dr=sign_runs(diff(p),lo,hi-1)
    out=[]
    for i,(a,b,ds) in enumerate(dr):
        if i==len(dr)-1:
            b+=1
        if ds==0:
            append_run(out,a,b,sgn(peval(p,a)))
            continue
        # ds*p is increasing. Locate first ds*p >= threshold.
        def first(threshold):
            l,r=a,b+1
            while l<r:
                m=(l+r)//2
                if ds*peval(p,m)>=threshold:r=m
                else:l=m+1
            return l
        u,v=first(0),first(1)
        append_run(out,a,u-1,-ds)
        append_run(out,u,v-1,0)
        append_run(out,v,b,ds)
    return out


def intersect(a,b):
    out=[];i=j=0
    while i<len(a) and j<len(b):
        lo=max(a[i][0],b[j][0]);hi=min(a[i][1],b[j][1])
        if lo<=hi:out.append((lo,hi))
        if a[i][1]<b[j][1]:i+=1
        else:j+=1
    return out


def merge_intervals(x):
    out=[]
    for a,b in sorted(x):
        if out and a<=out[-1][1]+1:
            out[-1]=(out[-1][0],max(out[-1][1],b))
        else:out.append((a,b))
    return out


def polynomials(prefix):
    """Return critical terminal, initial gaps, and all gap polynomials
    through the A45 one-based subcritical horizon (degree <=3)."""
    m=len(prefix);L=m+1
    if m<1 or prefix[0]!=1 or min(prefix)<0:
        raise ValueError('literal prefix with c1=1 required')
    r=1
    for ci in prefix:
        r=2*r-ci
        if r<1:return 0,[],[]
    q=2*r
    t=0
    while (t+1)*(t+2)//2<L:t+=1
    H=3*L+t+1
    h=[1];b=[0];T=2
    for n in range(1,L):
        h.append(1+sum(prefix[i-1]*h[n-i] for i in range(1,n+1)))
        b.append(T-h[-1]);T+=h[-1]
    if min(b)<0:return q,b,[]
    p=[[x,0,0,0] for x in b]
    e=sum(prefix)-m
    for n in range(L,H):
        a=[2-e,-1,0,0]
        for i,ci in enumerate(prefix,1):
            for k in range(4):a[k]+=ci*p[n-i][k]
        if p[n-L][3]:raise AssertionError('degree exceeds 3')
        for k in range(1,4):a[k]+=p[n-L][k-1]
        p.append(a)
    return q,b,p


def classify(prefix):
    """Return (passing terminal intervals, delayed-failure intervals)."""
    q,b,p=polynomials(prefix)
    if q<=1 or not p:return [],[]
    L=len(prefix)+1
    passing=[(1,q-1)]
    for f in p[L:2*L-1]:
        allowed=[(a,b) for a,b,s in sign_runs(f,1,q-1) if s>=0]
        passing=intersect(passing,allowed)
        if not passing:return [],[]
    delayed=[]
    for f in p[2*L-1:]:
        negative=[(a,b) for a,b,s in sign_runs(f,1,q-1) if s<0]
        delayed.extend(intersect(passing,negative))
    return passing,merge_intervals(delayed)


def selftest():
    rng=Random(131313)
    # Exhaustive comparisons of sign runs, including degenerate roots.
    for degree in range(4):
        for _ in range(2500):
            p=[rng.randint(-30,30) for _ in range(degree+1)]
            a=rng.randint(-100,0);b=rng.randint(0,100)
            got=[(x,s) for l,r,s in sign_runs(p,a,b) for x in range(l,r+1)]
            want=[(x,sgn(peval(p,x))) for x in range(a,b+1)]
            assert got==want,(p,got,want)
    ncases=0;nterms=0
    # Compare interval output against direct literal h recurrence.
    for _ in range(5000):
        m=rng.randint(2,9);prefix=[1];h=[1,2];T=4;r=1
        for j in range(2,m+1):
            base=1+sum(prefix[i-1]*h[j-i] for i in range(1,j))
            hi=min(T-base,2*r-1)
            if hi<0:break
            ci=rng.randint(0,hi);prefix.append(ci);r=2*r-ci
            h.append(base+ci);T+=h[-1]
        if len(prefix)!=m:continue
        pp,dd=classify(prefix)
        gpass={x for a,b in pp for x in range(a,b+1)}
        gdelay={x for a,b in dd for x in range(a,b+1)}
        q,b,p=polynomials(prefix);L=m+1;wp=set();wd=set()
        for N in range(1,q):
            c=prefix+[N];H=[1];gaps=[0];S=2
            for n in range(1,len(p)):
                H.append((n<L)+sum(c[i-1]*H[n-i] for i in range(1,min(n,L)+1)))
                gaps.append(S-H[-1]);S+=H[-1]
            assert gaps==[peval(f,N) for f in p]
            if min(gaps[:2*L-1])>=0:
                wp.add(N)
                if min(gaps)<0:wd.add(N)
            nterms+=1
        assert (gpass,gdelay)==(wp,wd),(prefix,pp,dd,wp,wd)
        ncases+=1
    print('sign tests=10000, literal-prefix tests=%d, terminal tests=%d, all exact matches'%(ncases,nterms))


if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('prefix',nargs='*',type=int);a.add_argument('--selftest',action='store_true');args=a.parse_args()
    if args.selftest:selftest()
    else:print(classify(args.prefix))
