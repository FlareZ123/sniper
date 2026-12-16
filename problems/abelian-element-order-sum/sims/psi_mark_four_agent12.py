#!/usr/bin/env python3
"""Exact certificate for all-exponent odd-prime h_p=4 exclusion."""
from psi_mark_three_agent12 import *
from collections import Counter

def k1_uniform(cut=71,N=12):
    n=skips=checks=0
    for a,b in pairs(4,N):
        n+=1; T=tuple(reversed(coeff(a,b,4,4)))
        c=1-(sum(T)%2); q=sub(T,(c,))
        if q[0]==0:skips+=1;continue
        l,h=ub(a,b,N)
        for L,H in (q1 if c else q0):
            L,H=rc(L,q),rc(H,q);checks+=1
            assert strict_lt(h,L,cut) or strict_lt(H,l,cut),(a,b,q,c)
    assert (n,skips,checks)==(220,41,299)
    print('PASS k=1 uniform:',n,skips,checks)

def k2_uniform(cut=71):
    stats=Counter();polys={coeff(A,B,4,4) for A,B in pairs(4,8)}
    for H in sorted(polys):
        Tp=tuple(reversed(H));h1,h2=H[1:3]
        S4=(4*h2-h1*h1,4*h1,8)
        assert positive(sub(S4,(1,)),cut)
        for b,a,_ in T2:
            D=add(mul((4,),Tp),(a*a-4*b,));D16=mul((16,),D)
            assert positive(sub(D16,mul(sub(S4,(1,)),sub(S4,(1,)))),cut)
            assert positive(sub(mul(add(S4,(1,)),add(S4,(1,))),D16),cut)
            if h1%2:stats['quarter']+=1;continue
            assert all(v%4==0 for v in S4)
            S=tuple(v//4 for v in S4);diff=sub(D,mul(S,S))
            if diff!=(0,):
                assert positive(diff,cut) or positive(neg(diff),cut)
                stats['nonidentity']+=1;continue
            assert sub(S,(a,))==(0,0,2)
            stats['identity']+=1
    assert len(polys)==18 and stats=={'quarter':21,'nonidentity':30,'identity':3}
    print('PASS k=2 uniform:',len(polys),dict(stats))

def k3_coefficients():
    P={coeff(a,b,4,9) for a,b in pairs(4,13)}
    Q={coeff(a,b,3,7) for a,b in pairs(3,10)}
    assert max(abs(h[6]) for h in P if h[5]==0)==2
    assert max(abs(h[7]) for h in P if h[5:7]==(0,0))==1
    assert max(abs(h[4]) for h in Q)==4
    assert max(abs(h[5]) for h in Q if h[4]==0)==2
    assert max(abs(h[6]) for h in Q if h[4:6]==(0,0))==2
    assert max(abs(h[7]) for h in Q if h[4:6]==(0,0))==4
    P0={h[:5] for h in P if h[5:8]==(0,0,0)}
    Q0={h[:4] for h in Q if h[4:6]==(0,0)}
    assert P0=={(1,0,1,0,0),(1,1,1,1,0),(1,1,2,2,1)}
    assert Q0=={(1,0,0,0),(1,0,1,0),(1,1,1,0)}
    assert {(h[8],h[9]) for h in P if h[:5]==(1,1,2,2,1) and h[5:8]==(0,0,0)}=={(2,4),(3,5),(3,6)}
    print('PASS k=3 coefficient vectors:',len(P),len(Q))

def iroot(n,k):
    l=0;h=1<<((n.bit_length()+k-1)//k)
    while l<h:
        m=(l+h+1)//2
        if m**k<=n:l=m
        else:h=m-1
    return l

@lru_cache(None)
def numeric_prefix(a,b,p,N):return tuple(er(v,p) for v in ub(a,b,N))

def small(p,N=12):
    counts=Counter()
    for a,b in pairs(4,N):
        l,h=numeric_prefix(a,b,p,N)
        for T in range(l.numerator//l.denominator,h.numerator//h.denominator+1):
            c=1-(T%2);q=T-c
            if q<=p or not prime(q):continue
            for L,H in numeric_q(q,c,False):
                counts[1]+=1
                assert h<L or H<l,(p,1,a,b,q)
        for q in range(max(p+1,isqrt(l.numerator//l.denominator)-2),isqrt(h.numerator//h.denominator)+1):
            if not prime(q):continue
            for L,H in numeric_q2(q):
                counts[2]+=1
                assert h<L or H<l,(p,2,a,b,q)
        for q in range(max(p+1,iroot(l.numerator//l.denominator,3)-2),iroot(h.numerator//h.denominator,3)+1):
            if not prime(q):continue
            for a2,b2 in pairs(3,10):
                L,H=numeric_prefix(a2,b2,q,10)
                counts[3]+=1
                assert h<L or H<l,(p,3,a,b,q,a2,b2)
    return counts

def integer_scan(lo=71,hi=1024):
    tp={tuple(reversed(coeff(a,b,4,4))) for a,b in pairs(4,8)}
    tq={tuple(reversed(coeff(a,b,3,3))) for a,b in pairs(3,6)}
    for Q in tq:
        assert Q==(0,0,0,1) or positive(sub(Q,(0,0,0,1)),5)
        assert positive(sub((8,12,6,1),Q),5)
    cnt=0
    for p in range(lo,hi):
        if not prime(p):continue
        for P in tp:
            T=ev(P,p);cnt+=1
            for q in range(max(p+1,iroot(T,3)-2),iroot(T+1,3)+1):
                if not prime(q):continue
                assert all(ev(Q,q)!=T for Q in tq),(p,q,P)
    assert cnt==2754
    print('PASS k=3 integer scan:',cnt)

if __name__=='__main__':
    k1_uniform();k2_uniform();k3_coefficients()
    counts=Counter()
    for p in range(3,71,2):
        if prime(p):counts.update(small(p))
    assert counts=={1:1198,2:4830,3:999075}
    print('PASS small-prime interval comparisons:',dict(counts))
    integer_scan()
