#!/usr/bin/env python3
"""Exact diagnostics for mixed-parity spider theorems (no premise of proof).
Real test uses Fraction rational partial fractions. The p-adic test uses
integer truncated tail polynomials and x^d=p^b residue grouping; no floats.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import comb, gcd, ceil
import random


def mul(A,B,lim=None,mod=None):
    C={}
    for i,a in A.items():
        for j,b in B.items():
            if lim is None or i+j<lim:
                C[i+j]=C.get(i+j,0)+a*b
    if mod is not None: return {i:a%mod for i,a in C.items() if a%mod}
    return {i:a for i,a in C.items() if a}


def add(A,B,c=1,shift=0,lim=None,mod=None):
    for i,a in B.items():
        j=i+shift
        if 0<=j and (lim is None or j<lim): A[j]=A.get(j,0)+c*a
    if mod is not None:
        for i in list(A):
            A[i]%=mod
            if not A[i]: del A[i]
    return A


def suffix(arm):
    s=0; w=[]
    for a in reversed(arm):
        s+=a; w.append(s)
    return w


def real_test(arms,w0,n,x):
    M=w0+sum(map(sum,arms)); a=x**(M*n); z=1/a
    # independent branch partial fractions, each Q_i(k) as an exponential polynomial.
    full={0:Q(1)}; lows=[]
    for arm in arms:
        bs=[M*(n-1)+w for w in suffix(arm)]; u={b:x**b for b in bs}
        norm={0:Q(1)}
        for b in bs:
            c=Q(1)
            for d in bs:
                if b!=d: c*=(1-u[d])/(1-u[d]/u[b])
            norm[b]=-u[b]*c
        full=mul(full,norm)
        R=Q(1)
        for b in bs: R*=(1-u[b])/(1-z*u[b])
        assert (1-z)*sum(c/(1-z*x**b) for b,c in norm.items())==R
        lows.append(R)
    C=(1-z)*sum(c/(1-z*x**b) for b,c in full.items())
    lengths=sorted(map(len,arms),reverse=True)
    # Exact upper bound obtained by dropping the positive geometric defect.
    ub=sum(lows)-sum(a**L for L in lengths[1:])
    assert C<=ub
    if a>=4**n and max(map(sum,arms))*3<=M and (lengths[0]%2 or lengths[0]==lengths[1]):
        assert ub<0 and C<0
        return 1
    return 0


def vp(a,p):
    if not a: return 10**9
    a=abs(a); v=0
    while a%p==0: a//=p; v+=1
    return v


def residue_valuation(poly,p,f,M):
    g=gcd(f,M); d=M//g; b=f//g
    C={}
    for i,a in poly.items():
        q,r=divmod(i,d)
        C[r]=C.get(r,0)+a*p**(b*q)
    return min((Q(vp(a,p))+Q(b*r,d) for r,a in C.items() if a),default=Q(10**9))


def arm_R(arm,M,n,T,mod):
    R={0:1}
    for w in suffix(arm):
        s=M-w; B=M*(n-1)+w
        # -x^s(1-x^B)/(1-x^s)
        A={i:-1 for i in range(s,T,s)}
        add(A,{i:1 for i in range(s,T,s)},shift=B,lim=T,mod=mod)
        R=mul(R,A,T,mod)
    return R


def ypoly(arm,k,M,n,lim,mod):
    # Tail Y=prod(1-u_j) * sum_{total d>=k+1} prod u_j^d.
    # At total d>=k+1, minimum exponent is (k+1)min B.
    bs=[M*(n-1)+w for w in suffix(arm)]
    H=[{0:1}]+[{} for _ in range((lim-1)//min(bs))]
    # complete homogeneous coefficients for all exact totals, in the u_j.
    for B in bs:
        for t in range(1,len(H)):
            add(H[t],H[t-1],shift=B,lim=lim,mod=mod)
    Y={}
    for h in H[k+1:]: add(Y,h,lim=lim,mod=mod)
    for B in bs:
        Y=mul(Y,{0:1,B:-1},lim,mod)
    return Y


def padic_test(groups,w0,n,p,f,precision):
    """groups: (tuple of positive arm masses, count). Computes C mod valuation precision.
    Truncate series by exponent T, coefficient modulus p^precision. The expensive
    shifted high tail is evaluated by factoring x^((k+1)Mr) from each Y.
    """
    h=sum(c for _,c in groups); M=w0+sum(sum(a)*c for a,c in groups)
    T=ceil(Q(precision*M,f)); mod=p**precision
    C={0:1-h}
    for arm,c in groups: add(C,arm_R(arm,M,n,T,mod),c,lim=T,mod=mod)
    leafmin=min(a[-1] for a,c in groups); gap=M*(n-2)+2*leafmin
    # for every k, factor common x^((k+1)Mr) out of each Y. Enumerate
    # total selected arms j; after (1-z)z^k, remaining shift is
    # (k+1)M(jr-n), nonnegative for j>=2.
    for k in range((T-1)//gap):
        k1=k+1; B0=k1*M*(n-1)
        Jmax=min(h, (T-1+k1*M*n)//(B0+k1*leafmin))
        if Jmax<2: continue
        D=[{0:1}]+[{} for _ in range(Jmax)]
        for arm,c in groups:
            Y=ypoly(arm,k,M,n,T+B0,mod)
            Y={i-B0:v for i,v in Y.items() if i>=B0 and i-B0<T}
            assert all(i>=k1*arm[-1] for i in Y)
            powers=[{0:1}]
            for j in range(1,min(c,Jmax)+1): powers.append(mul(powers[-1],Y,T,mod))
            new=[{} for _ in D]
            for j in range(Jmax+1):
                for t in range(min(c,Jmax-j)+1):
                    add(new[j+t],mul(D[j],powers[t],T,mod),comb(c,t)*(-1)**t,lim=T,mod=mod)
            D=new
        for j in range(2,Jmax+1):
            shift=k1*M*(j*(n-1)-n)
            add(C,D[j],-1,shift,T,mod)
            add(C,D[j],1,shift+M*n,T,mod)
    return residue_valuation(C,p,f,M)


def main():
    rng=random.Random(4081); real=0; criterion=0
    for _ in range(80):
        h=rng.randint(3,6); arms=[tuple(rng.randint(1,3) for _ in range(rng.randint(1,4))) for _ in range(h)]
        w0=max(1,3*max(map(sum,arms))-sum(map(sum,arms)))
        real+=1;criterion+=real_test(arms,w0,rng.randint(2,3),Q(5,4))
    # Congruent group theorem. Sample bounded h/weights; exact p-adic truncation.
    padic=0
    for p,n,f,h0,extra in [(2,2,1,3,[]),(2,2,1,5,[]),(2,2,1,3,[4]),(2,3,2,3,[2]),(2,4,1,5,[4]),(3,2,1,4,[3]),(3,2,2,4,[]),(3,3,1,10,[]),(5,2,1,6,[])]:
        for trial in range(3):
            arm=tuple(rng.randint(1,3) for _ in range(rng.randint(1,3)))
            groups=[(arm,h0)]+[(tuple(rng.randint(1,3) for _ in range(rng.randint(1,3))),c) for c in extra]
            a=vp(sum(c for _,c in groups)-1,p)
            val=padic_test(groups,1,n,p,f,a+1)
            assert val<a+1, (groups,n,p,f,val,a)
            padic+=1
    # Validate the binomial coefficient bound for all small grouped selection sizes.
    arithmetic=0
    for p in (2,3,5,7):
        for a in range(1,5):
            P=p**a
            if P>300: continue
            for c in (P,P+1,2*P,2*P+1):
                for j in range(2,min(c,60)+1):
                    log=0;t=j
                    while t>=p: t//=p;log+=1
                    assert vp(comb(c,j),p)>=a-log
                    if j>=3: assert log<=j-2
                    arithmetic+=1
    # Unweighted low-valuation theorem: arbitrary lengths, prime q, odd p;
    # p=2 when the count vector is one type modulo 2 or h=3 mod 4.
    prime_cases=0; highrank_cases=0; pair_cases=0
    for p in (2,3,5,7):
        for a in (1,2):
            h=p**a+1
            if h>28: continue
            for trial in range(6):
                lengths=[rng.randint(1,4) for _ in range(h)]
                if p==2 and trial%2==0:
                    lengths=[rng.randint(1,4)]
                    for i in range((h-1)//2): lengths += [rng.randint(1,4)]*2
                counts=Counter(lengths); groups=[((1,)*L,c) for L,c in counts.items()]
                if p!=2 or a==1 or sum(c%2 for c in counts.values())==1:
                    val=padic_test(groups,1,2,p,1,a+1)
                    assert val<=a,(p,a,lengths,val)
                    prime_cases+=1
                n=2+a
                val=padic_test(groups,1,n,p,1,a+1)
                assert val<=a,(p,a,n,lengths,val)
                highrank_cases+=1
    # Exhaustively validate the cumulative-count leading-degree arithmetic
    # without evaluating the entire zeta function.
    for _ in range(3000):
        p=rng.choice((2,3,5,7)); h=rng.choice((1,2,3))*p**rng.choice((1,2))+1
        if h>100: continue
        lengths=[rng.randint(1,8) for _ in range(h)]; M=1+sum(lengths)
        N=[0]+[sum(L>=s for L in lengths) for s in range(1,max(lengths)+1)]
        c=Counter(lengths); a=vp(h-1,p)
        b=0; L0=None
        for k in range(1,a+1):
            r=[L for L,z in c.items() if z%(p**k)!=0]
            if len(r)==1 and c[r[0]]%(p**k)==1: b=k; L0=r[0]
            else: break
        coeff={}
        for s in range(1,len(N)):
            for t in range(s,len(N)):
                z=comb(N[s],2) if s==t else (N[s]-1)*N[t]
                coeff[s+t]=coeff.get(s+t,0)+z
        if p==2 and b>=1:
            s0=next(s for s in range(1,len(N)) if vp(N[s]-int(s<=L0),p)==b)
            pred=(b-1,2*s0)
        elif p!=2 and b<a:
            if b==0:
                s0=next(s for s in range(1,len(N)) if N[s]%p!=1)
                t0=s0 if N[s0]%p!=0 else next(t for t in range(s0+1,len(N)) if N[t]%p!=0)
                pred=(0,s0+t0)
            else:
                s0=next(s for s in range(1,len(N)) if vp(N[s]-int(s<=L0),p)==b)
                pred=(b,2*s0 if s0<=L0 else L0+1+s0)
        else: continue
        # degree is bounded by the mass of two distinct arms, so valuation
        # order is lexicographic in (coefficient valuation, exponent).
        actual=min((vp(v,p),e) for e,v in coeff.items() if v)
        assert actual==pred,(p,b,L0,N,actual,pred)
        assert pred[1]<=M-h+1
        pair_cases+=1
    print(f'PASS {real} exact real evaluations ({criterion} balanced-longest signs), {padic} p-adic grouped cases, {arithmetic} binomial valuation inequalities, {prime_cases} unweighted prime-rank-two cases, {highrank_cases} high-rank cases, {pair_cases} cumulative-count leading-degree checks')
if __name__=='__main__': main()
