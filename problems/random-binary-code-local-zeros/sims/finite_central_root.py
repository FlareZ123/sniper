#!/usr/bin/env python3
"""Exact central-zero probabilities for iid systematic binary generator [I_k,A]."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import comb
import argparse


def subspaces(n):
    for d in range(n+1):
        for piv in combinations(range(n),d):
            free=[(i,j) for i,p in enumerate(piv) for j in range(p+1,n) if j not in piv]
            for v in range(1<<len(free)):
                rows=[1<<p for p in piv]
                for bit,(i,j) in enumerate(free):
                    if v>>bit&1: rows[i]|=1<<j
                yield rows


def rank(rows):
    rows=rows[:]; r=0
    for j in range(len(rows)):
        i=next((i for i in range(r,len(rows)) if rows[i]>>j&1),None)
        if i is None: continue
        rows[r],rows[i]=rows[i],rows[r]
        for i in range(r+1,len(rows)):
            if rows[i]>>j&1: rows[i]^=rows[r]
        r+=1
    return r


PHASE={(1,0):0,(1,1):1,(0,1):2,(-1,1):3,(-1,0):4,(-1,-1):5,(0,-1):6,(1,-1):7,(0,0):-1}

def sgn(x): return (x>0)-(x<0)


def hist(n):
    b=Counter(); q=Counter()
    for rows in subspaces(n):
        d=len(rows)
        gram=[sum(((x&y).bit_count()%2)<<j for j,y in enumerate(rows)) for x in rows]
        r=rank(gram); alt=all(x.bit_count()%2==0 for x in rows)
        bt=(d,r,alt); b[bt]+=1
        span=[0]
        for x in rows: span += [x^y for y in span]
        a=[0]*4
        for x in span: a[x.bit_count()%4]+=1
        p=PHASE[sgn(a[0]-a[2]),sgn(a[1]-a[3])]
        q[bt+(p,)]+=1
    return b,q


def gl(h):
    p=1
    for i in range(h): p*=2**h-2**i
    return p


def sp(r):
    assert r%2==0
    p=2**((r//2)**2)
    for j in range(1,r//2+1): p*=2**(2*j)-1
    return p


def aut_b(d,r,alt):
    h=d-r
    if alt: o=sp(r)
    elif r%2: o=sp(r-1)
    else: o=2**(r-1)*sp(r-2)
    return gl(h)*2**(h*r)*o


def aut_q(d,r,alt,p):
    h=d-r
    if p==-1: num=(2**h-1)*2**r
    elif alt:
        assert p in (0,4)
        num=1 if r==0 else (2**r+(1 if p==0 else -1)*2**(r//2))//2
    else: num=sum(comb(r,j) for j in range(r+1) if (r-2*j)%8==p)
    a=aut_b(d,r,alt)
    assert num and a%num==0
    return a//num


def neg(t):
    return t[:-1]+((-t[-1])%8 if t[-1]>=0 else -1,)


def moments(k,m,Hk,Hm,qflag):
    result=[0]*(k+1)
    for t,count in Hk.items():
        d=t[0]
        if d>m: continue
        if qflag: other=neg(t); a=aut_q(*t)
        else: other=t; a=aut_b(*t)
        result[d]+=count*Hm.get(other,0)*a*2**((k-d)*(m-d))
    return result


def gb(n,d):
    if not 0<=d<=n: return 0
    a=b=1
    for j in range(d): a*=2**n-2**j; b*=2**d-2**j
    assert a%b==0
    return a//b


def distribution(mom):
    out=[0]*len(mom)
    for d in reversed(range(len(mom))):
        out[d]=mom[d]-sum(gb(h,d)*out[h] for h in range(d+1,len(mom)))
        assert out[d]>=0
    assert sum(out)==mom[0]
    return out


def solve(k,m,Hk,Hm):
    D=distribution(moments(k,m,Hk[0],Hm[0],False))
    E=distribution(moments(k,m,Hk[1],Hm[1],True))
    # z_d=# matrices with dim R=d and nonzero radical character.
    # E[d]=D[d]-z_d+z_{d+1}.
    z=[0]*(k+2)
    for d in reversed(range(k+1)):
        z[d]=D[d]-E[d]+z[d+1]
        assert 0<=z[d]<=D[d]
    assert z[0]==0
    return D,E,z[:-1],Fraction(sum(z),2**(k*m))


def brute(k,m):
    D=Counter(); E=Counter(); z=Counter()
    for mask in range(1<<(k*m)):
        rows=[(mask>>(i*m))&((1<<m)-1) for i in range(k)]
        gram=[sum((((x&y).bit_count()+(i==j))%2)<<j for j,y in enumerate(rows)) for i,x in enumerate(rows)]
        r=rank(gram); d=k-r
        span=[0]
        for x in rows: span += [x^y for y in span]
        zz=any(all((u&g).bit_count()%2==0 for g in gram) and (u.bit_count()+v.bit_count())%4!=0 for u,v in enumerate(span))
        counts=[0]*4
        for u,v in enumerate(span): counts[(u.bit_count()+v.bit_count())%4]+=1
        assert zz==(counts[0]==counts[2] and counts[1]==counts[3])
        D[d]+=1; E[d-int(zz)]+=1; z[d]+=zz
    return tuple([h[i] for i in range(k+1)] for h in (D,E,z))


def main():
    p=argparse.ArgumentParser();p.add_argument('--max',type=int,default=8);a=p.parse_args()
    H={}
    for n in range(1,a.max+1):
        H[n]=hist(n)
        assert sum(H[n][0].values())==sum(gb(n,d) for d in range(n+1))
        assert sum(H[n][0].values())==sum(H[n][1].values())
        D,E,z,prob=solve(n,n,H[n],H[n]);print(f'k=m={n} P0={prob} ({float(prob):.12f}) z={z}',flush=True)
        if n<=3: assert (D,E,z)==brute(n,n)
    for k in range(1,min(3,a.max)+1):
        for m in range(1,min(4,a.max)+1):
            if k*m<=12: assert solve(k,m,H[k],H[m])[:3]==brute(k,m)
    print('All small rectangular exhaustive comparisons passed.')
    if a.max>=8:
        D,E,z,p=solve(8,8,H[8],H[8]);print('k=m=8 radical counts:',D);print('k=m=8 radical-kernel counts:',E);print('k=m=8 central-root counts by radical dimension:',z)


if __name__=='__main__': main()
