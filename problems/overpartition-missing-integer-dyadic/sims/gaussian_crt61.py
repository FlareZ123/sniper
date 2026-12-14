#!/usr/bin/env python3
"""Exact Gaussian CRT interval formula for odd-ray S_(2k+1)/2.
No floating point. The proof is in gaussian-crt-top-layer-agent61.md.
"""
from math import isqrt, gcd


def ceildiv(a,b):
    return -((-a)//b)


def posquad(a,b,c):
    """Integer p with -a*p*p+b*p+c>0 (a>0), inclusive endpoints."""
    assert a>0
    D=b*b+4*a*c
    if D<=0:
        return None
    s=isqrt(D-1)
    lo=ceildiv(b-s,2*a); hi=(b+s)//(2*a)
    return (lo,hi) if lo<=hi else None


def meet(*intervals):
    if any(I is None for I in intervals):
        return None
    lo=max(I[0] for I in intervals); hi=min(I[1] for I in intervals)
    return (lo,hi) if lo<=hi else None


def sieve(M):
    spf=list(range(M+1))
    for p in range(2,isqrt(M)+1):
        if spf[p]==p:
            for j in range(p*p,M+1,p):
                if spf[j]==j: spf[j]=p
    return spf


def factors(m,spf):
    while m>1:
        p=spf[m]; q=1
        while m%p==0:
            q*=p;m//=p
        yield q


def roots(H,m,spf):
    """All residue classes p(H-p)=0 modulo odd m, no repetition."""
    rs=[0]; M=1
    for q in factors(m,spf):
        inv=pow(M,-1,q)
        rs=[r+M*((u-r)*inv%q) for r in rs for u in (0,H%q)]
        M*=q
    assert M==m
    return rs


def count_interval(I,rs,m,parity):
    if I is None: return 0
    lo,hi=I
    out=0
    for r in rs:
        if r%2!=parity: r+=m
        out+=(hi-r)//(2*m)-(lo-1-r)//(2*m)
    return out


def intervals(R,L,m):
    H=R//L; C=(L*m)**2
    I=posquad(1,H,-max(-C,C-R*m))
    if I is None: return (None,None,None)
    bad=posquad(1,H,1-C)
    ub=H//2-1
    if bad is not None: ub=min(ub,bad[0]-1)
    I=meet(I,(I[0],ub))
    if I is None: return (None,None,None)
    return (
        meet(I,posquad(3,3*H-2*L*m,L*m*H-C)),
        meet(I,posquad(3,3*H+2*L*m,-L*m*H-C)),
        meet(I,posquad(1,H-2*L*m,L*m*H-3*C)),
    )


def gaussian_layers(k,spf=None,brute=False):
    assert k>=3
    R=1<<k
    M=isqrt(2*R*R-1)
    if spf is None: spf=sieve(M)
    out=[]
    for i in range(k//2+1):
        L=1<<i; H=R//L; cap=M//(L*L)
        total=0
        for m in range(1,cap+1,2):
            Is=intervals(R,L,m)
            if all(I is None for I in Is):continue
            rs=roots(H,m,spf)
            val=sum(count_interval(I,rs,m,int(i>0)) for I in Is)
            total+=val
            if brute:
                C=(L*m)**2; v=0
                for p in range(-2*R,H//2):
                    if p%2!=int(i>0) or p*(H-p)%m:continue
                    P=p*(H-p); B=C-P; G=C+P; Y=L*m*(H-2*p)
                    if not (0<B<R*m and G>0 and Y>0): continue
                    v+=int(G+Y>2*B)+int(abs(G-Y)>2*B)
                assert val==v,(k,i,m,val,v)
        out.append(total)
    return out


def cf_count(k):
    """A27 independent continued-fraction identity, S_(2k+1)/2."""
    N=2*(1<<k)**2;x=isqrt(N);p=x;q=N-x*x;initial=(p,q);s=0
    while True:
        r=(x+p)//q
        if q%2:s+=r
        p=r*q-p;q=(N-p*p)//q
        if (p,q)==initial:break
    assert s%4==0
    return s//4


def literal_norm(k):
    N=2*(1<<k)**2;count=0
    for b in range(1,1<<k,2):
        for a in range(2*b+1,isqrt(N+2*b*b-1)+1,2):
            z=N+2*b*b-a*a
            if z>0 and isqrt(z)**2==z and isqrt(z)%2:count+=1
    return count


def top_closed(k):
    h=k//2; L=1<<h
    if k%2==0:return (L+3)//6
    s=isqrt(7*L*L)+1
    return L-(2*L+3-s)//6-(4*L+3-s)//6


if __name__=='__main__':
    import argparse,time
    p=argparse.ArgumentParser();p.add_argument('--max-k',type=int,default=16);p.add_argument('--brute-k',type=int,default=6);p.add_argument('--literal-k',type=int,default=8);a=p.parse_args()
    M=isqrt(2*(1<<a.max_k)**2-1);spf=sieve(M)
    for k in range(3,a.max_k+1):
        t=time.monotonic(); L=gaussian_layers(k,spf,k<=a.brute_k);c=cf_count(k)
        assert sum(L)==c,(k,L,c)
        assert L[-1]==top_closed(k),(k,L[-1],top_closed(k))
        if k<=a.literal_k:assert sum(L)==literal_norm(k)
        print(k,'layers',L,'total',c,'topmod4',L[-1]%4,'elapsed',round(time.monotonic()-t,3),flush=True)
    print('PASS',a.max_k-2,'complete layer sums, top formulas; literal and interval checks through',a.literal_k,a.brute_k)
