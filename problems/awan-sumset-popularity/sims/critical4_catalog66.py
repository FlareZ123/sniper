#!/usr/bin/env python3
"""Exact four-row certificate for q0(h,4)/h^2. No dependencies or search.
Optional: provide path to compiled critical4_simplex66 to rerun both integrals.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import comb, isqrt, lcm, prod
import subprocess
import sys

# D, distinct unordered offsets a,b with B(a)+B(b)=D, B(t)=C(t+3,3).
# The four-pair identity is from OEIS A334013; the triples are direct identities.
CATALOG = (
    (43322844421220, ((33759,60499),(47681,53310),(17422,63382),(15789,63494))),
    (39361240064640, ((29807,59407),(34795,57891),(39317,55973))),
    (52521088094199, ((746,68048),(48666,58464),(50786,56888))),
    (1378265355236, ((10163,19325),(10707,19165),(12729,18375))),
)
SMALL = (2,3,5,7,11,13)
MOD = prod(SMALL)
BASE_I, BASE_P, LOSS = Q(123,125), Q(983,1000), Q(167,10000)
# Depth-3 exact simplex lower sums, rounded down for arithmetic below.
INTEGRALS = {
    Q(13,5): (16521283395840,773583667200,60397977600,Q(547,2),Q(64,5)),
    Q(3): (4651623097728,216550268928,12079595520,Q(385),Q(179,10)),
}

def prime_factors(n):
    assert n > 0
    out=[]; p=2
    while p*p <= n:
        if n%p == 0:
            out.append(p)
            while n%p == 0: n//=p
        p+=1
    if n>1: out.append(n)
    return out

def check_tail_constants():
    # Exact finite products and sum; all further primes bounded by integers.
    N=10000
    sieve=bytearray(b'\x01')*(N+1); sieve[0]=sieve[1]=0
    for p in range(2,1+isqrt(N)):
        if sieve[p]:
            sieve[p*p:N+1:p]=bytes((N-p*p)//p+1)
    ps=[p for p in range(14,N+1) if sieve[p]]
    bi=prod(Q(p**3-p+1,p**3) for p in ps)*Q(N-1,N)
    bp=prod(Q(p*p-1,p*p) for p in ps)*Q(N-1,N)
    c=sum(Q(p,p**3-p+1) for p in ps)+Q(1,N)
    assert bi>BASE_I and bp>BASE_P and c<LOSS

def row_data(row):
    D,pairs=row
    offsets=[a for ab in pairs for a in ab]
    assert len(set(offsets))==len(offsets) and all(0<=a<b for a,b in pairs)
    assert all(comb(a+3,3)+comb(b+3,3)==D for a,b in pairs)
    lo=0; hi=1
    while comb(hi+3,3)<D: hi*=2
    while hi-lo>1:
        m=(hi+lo)//2
        if comb(m+3,3)<D:lo=m
        else:hi=m
    assert comb(lo+3,3)<D<comb(hi+3,3)
    exceptional=sorted({p for a,b in combinations(offsets,2)
                        for p in prime_factors(abs(a-b)) if p>13})
    igroups=[]; pgroups=[]
    for p in exceptional:
        g={}; t={}
        for i,(a,b) in enumerate(pairs):
            for x in (a,b): g.setdefault(x%p,[]).append(i)
            if (a-b)%p==0: t.setdefault(a%p,[]).append(i)
        igroups.append((p,tuple(tuple(v) for v in g.values() if len(v)>1)))
        if t:pgroups.append((p,tuple(tuple(v) for v in t.values())))
    li=lcm(LOSS.denominator,*(p**3-p+1 for p,g in igroups))
    lp=lcm(*(p for p,g in pgroups))
    ci=int(li*LOSS)
    ig=[(li*p//(p**3-p+1),g) for p,g in igroups]
    pg=[(lp//p,g) for p,g in pgroups]
    print('D',D,'bracket',lo,hi,'exceptional',exceptional)
    return pairs,li,lp,ci,ig,pg

def small_weights(pairs,h):
    wi=[]; wp=[]
    for a,b in pairs:
        u=v=1
        for p in SMALL:
            z=int((h-a)%p==0)+int((h-b)%p==0)
            u*=(p**3-p+1,p**3-2*p+1,p**3-3*p+2)[z]
            v*=(p*p-1)*(p-1 if z==2 else p)
        wi.append(u);wp.append(v)
    return wi,wp

def weighted_sums(data,h):
    pairs,li,lp,ci,ig,pg=data
    wi,wp=small_weights(pairs,h)
    mx=max(wi)
    si=li*sum(wi)-ci*mx
    for coeff,groups in ig:
        m=max([mx]+[sum(wi[j] for j in g) for g in groups])
        si-=coeff*(m-mx)
    sp=lp*sum(wp)
    for coeff,groups in pg:
        sp-=coeff*max(sum(wp[j] for j in g) for g in groups)
    assert si>0 and sp>0
    return si,sp

def score_data(data,lam):
    ji,jp=INTEGRALS[lam][-2:]
    li,lp=data[1:3]
    a=BASE_I*ji/li; b=BASE_P*jp/lp
    den=lcm(a.denominator,b.denominator)
    return int(a*den),int(b*den),den*96*MOD**3

def check_integrals(exe=None):
    for lam,(i,p,d,ji,jp) in INTEGRALS.items():
        assert Q(i,d)>ji and Q(p,d)>jp
        if exe:
            s=subprocess.check_output([exe,'3',str(lam.numerator),str(lam.denominator)],text=True)
            assert f'I_ind lower numerator {i} denom {d} ' in s
            assert f'I_parallel lower numerator {p} denom {d} ' in s
            print(s,end='')

def main():
    check_tail_constants();check_integrals(sys.argv[1] if len(sys.argv)>1 else None)
    data=[row_data(row) for row in CATALOG]
    lam=Q(13,5)
    factors=[score_data(r,lam) for r in data]
    target=lam**3/3
    minimum=None;argmin=None;winners=[0]*len(data)
    for h in range(MOD):
        best=None; winner=None
        for j,r in enumerate(data):
            si,sp=weighted_sums(r,h)
            a,b,d=factors[j];s=a*si+b*sp
            q=Q(s,d)
            if best is None or q>best:best=q;winner=j
        assert best>target,(h,best,target)
        if minimum is None or best<minimum:minimum=best;argmin=h
        winners[winner]+=1
    assert minimum > Q(5863,1000)
    print('uniform',lam,'residues',MOD,'minimum > 5863/1000 at',argmin,
          'approx',float(minimum),'target',target,'margin',float(minimum-target),
          'winner counts',winners)
    lam=Q(3);h=115
    si,sp=weighted_sums(data[2],h);a,b,d=score_data(data[2],lam)
    q=Q(a*si+b*sp,d)
    assert q>Q(9275,1000)>lam**3/3
    print('subsequence',lam,'h mod',MOD,'=',h,'score > 9275/1000','approx',float(q),'target',lam**3/3)

if __name__=='__main__':main()
