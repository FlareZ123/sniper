#!/usr/bin/env python3
"""General commensurate-index certificates; exact h=5,k=1,2 and h=6,k=2,3 refinements."""
from psi_mark_three_agent12 import *
from psi_mark_four_agent12 import iroot
from collections import Counter
from math import lcm,ceil
F=Fraction

@lru_cache(None)
def tpolys(h):return frozenset(tuple(reversed(coeff(a,b,h,h))) for a,b in pairs(h,2*h))

@lru_cache(None)
def cvecs(h,s):return frozenset(coeff(a,b,h,h+s) for a,b in pairs(h,2*h+s))

def polypart(P,Q):
    h=len(P)-1;k=len(Q)-1;assert h%k==0
    d=h//k;R=power(d)
    for i in range(1,d+1):
        e=sub(P,compose(Q,R));idx=h-i
        c=F(e[idx] if idx<len(e) else 0,k)
        R=add(R,(0,)*(d-i)+(c,))
    return R

def poscut(f):
    f=norm(f);assert f[-1]>0
    if len(f)==1:return 1
    return max(1,2+ceil(max(F(-x,f[-1]) for x in f[:-1])))

def poly_bound(h,k):
    d=h//k;P=tpolys(h);Q=tpolys(k);groups={}
    for p in P:
        lead=p[-d-1:];lo,hi=groups.get(lead,(list(p),list(p)))
        for i in range(h-d):lo[i]=min(lo[i],p[i]);hi[i]=max(hi[i],p[i])
        groups[lead]=(lo,hi)
    c1=c2=3+2**(h+1)+2**(k+1);ids=ct=0
    for q in Q:
        qcut=poscut(tuple(i*q[i] for i in range(1,len(q))))
        for lead,(lo,hi) in groups.items():
            R=polypart((0,)*(h-d)+lead,q);D=lcm(*(F(x).denominator for x in R));ct+=1
            delta=F(1,D);rlo=sub(R,(delta,));rhi=add(R,(delta,))
            c1=max(c1,poscut(sub(rlo,(qcut,))),poscut(sub(lo,compose(q,rlo))),poscut(sub(compose(q,rhi),hi)))
            C=compose(q,R);assert C[-d-1:]==lead
            M=F(0);eta=F(1)
            for j in range(h-d):
                v=F(C[j] if j<len(C) else 0);M=max(M,abs(v-lo[j]),abs(v-hi[j]))
                frac=v-v.numerator//v.denominator
                if frac:eta=min(eta,frac,1-frac)
            c2=max(c2,2+ceil(M/eta))
            if D==1 and C in P:
                assert R==power(d);ids+=1
    return ct,ids,max(c1,c2)

EXPECTED={(4,2):(15,3,43),(6,2):(48,0,771),(6,3):(84,4,1595),
    (8,2):(129,0,3644),(8,4):(126,5,2304),(9,3):(240,5,49826),
    (10,2):(285,0,13378),(10,5):(588,19,6103517),
    (12,2):(618,0,149526),(12,3):(504,0,229582515),(12,4):(324,0,8227),(12,6):(672,7,162767),
    (14,2):(1479,0,279624),(14,7):(2513,13,529861775665),
    (15,3):(1464,5,823268543),(15,5):(1680,8,11177219973),
    (16,2):(2775,0,2672535),(16,4):(774,0,168913),(16,8):(3493,52,2565527131479)}

def sharp_composition(h,k,cut):
    stats=Counter()
    for p,q in product(sorted(tpolys(h)),sorted(tpolys(k))):
        if sum(p)%2!=sum(q)%2:stats['parity']+=1;continue
        r=polypart(p,q);D=lcm(*(F(x).denominator for x in r))
        lo=sub(r,(F(1,D),));hi=add(r,(F(1,D),))
        assert positive(sub(lo,(1,)),cut)
        assert positive(tuple(i*q[i] for i in range(1,len(q))),1)
        assert positive(sub(p,compose(q,lo)),cut)
        assert positive(sub(compose(q,hi),p),cut)
        diff=sub(compose(q,r),p)
        if diff!=(0,):
            assert positive(diff,cut) or positive(neg(diff),cut);stats['nonidentity']+=1
        else:
            assert r==power(h//k);stats['identity']+=1
    return stats

@lru_cache(None)
def fwb(w,N,p):
    S=sum((F(1,p**m) for m in w),F(0));t=N+1
    if len(w)>=2:t=max(t,2*w[-1]-w[-2]);d=t-w[-1]
    elif len(w)==1:t=max(t,2*w[-1]+1);d=t-w[-1]
    else:d=t+1
    return S,S+F(p**d,p**t*(p**d-1))
@lru_cache(None)
def fub(a,b,N,p):
    a0,a1=fwb(a,N,p);b0,b1=fwb(b,N,p);C=F(p,p-1);assert b0>a1
    return (C-b1)/(b1-a0),(C-b0)/(b0-a1)

def ext(w,t):
    yield w
    if not w or t-w[-1]>=(w[-1]-w[-2] if len(w)>=2 else w[-1]+1):yield w+(t,)

def k1_uniform():
    ct=skips=checks=0;bad=set()
    for a,b in pairs(5,15):
        ct+=1;T=tuple(reversed(coeff(a,b,5,5)));c=1-(sum(T)%2);q=sub(T,(c,))
        if q[0]==0:skips+=1;continue
        l,u=ub(a,b,15)
        for L,H in (q1 if c else q0):
            L,H=rc(L,q),rc(H,q);checks+=1
            if not(strict_lt(u,L,137) or strict_lt(H,l,137)):bad.add((a,b,q,c))
    assert (ct,skips,checks)==(2300,681,2590)
    assert bad=={((1,3,7,11,15),(1,3,5,7,9,11,13),(-1,0,0,1,0,1),1)}
    n=0
    for a,b,q,c in bad:
        for A,B in product(ext(a,16),ext(b,16)):
            l,u=ub(A,B,16)
            for L,H in (q1 if c else q0):
                L,H=rc(L,q),rc(H,q);n+=1
                assert strict_lt(u,L,137) or strict_lt(H,l,137)
    assert n==4
    print('PASS h5 k1 uniform',ct,skips,checks,n,flush=True)

def k1_small():
    cnt=co=0;residual=set();P=list(pairs(5,15))
    for p in range(3,137,2):
        if not prime(p):continue
        S=set()
        for a,b in P:
            l,h=fub(a,b,15,p)
            for T in range(l.numerator//l.denominator,h.numerator//h.denominator+1):
                c=1-(T%2);q=T-c
                if q<=p:continue
                for L,H in numeric_q(q,c,False):
                    cnt+=1
                    if h<L or H<l:continue
                    if not prime(q):co+=1;continue
                    S.add((a,b,q,c))
        for N in range(16,19):
            S={(A,B,q,c) for a,b,q,c in S for A,B in product(ext(a,N),ext(b,N))
               if any(not(fub(A,B,N,p)[1]<L or H<fub(A,B,N,p)[0]) for L,H in numeric_q(q,c,False))}
        residual.update((p,q) for a,b,q,c in S)
    assert (cnt,co)==(107393,411)
    assert residual=={(5,4099)}
    print('PASS h5 k1 small',cnt,co,residual,flush=True)

def interval_scan(p,h,k,N,M,q_only=None):
    c=0;s=[];qs={};P=list(pairs(h,N));Q=list(pairs(k,M))
    for a,b in P:
        l,u=fub(a,b,N,p)
        qq=range(max(p+1,iroot(l.numerator//l.denominator,k)-2),iroot(u.numerator//u.denominator,k)+1) if q_only is None else (q_only,)
        for q in qq:
            if not prime(q):continue
            if q not in qs:qs[q]=[(A,B,*fub(A,B,M,q)) for A,B in Q]
            for A,B,L,H in qs[q]:
                c+=1
                if not(u<L or H<l):s.append((a,b,q,A,B))
    return c,s

def intscan(h,k,lo,hi):
    P=tpolys(h);Q=tpolys(k);c=0;s=[]
    upper=tuple(comb(k,i)*2**(k-i) for i in range(k+1))
    for T in Q:
        assert T==power(k) or positive(sub(T,power(k)),5)
        assert positive(sub(upper,T),5)
    for p in range(lo,hi):
        if not prime(p):continue
        for T in P:
            v=ev(T,p);c+=1
            for q in range(max(p+1,iroot(v,k)-2),iroot(v,k)+1):
                if not prime(q):continue
                for U0 in Q:
                    if ev(U0,q)==v:s.append((p,q,T,U0))
    return c,s

def h5_k2_coeffs():
    P=cvecs(5,5);Q=cvecs(2,2)
    for j,m in [(6,8),(7,3),(8,2),(9,2)]:assert max(abs(H[j]) for H in P if not any(H[6:j]))==m
    assert max(abs(H[10]) for H in P if not any(H[6:9]))==4
    assert max(abs(H[3]) for H in Q)==3
    assert max(abs(H[4]) for H in Q if H[3]==0)==1
    assert {H[:3] for H in Q if H[3]==0}=={(1,1,0)}
    assert {H[:6] for H in P if not any(H[6:10]) and sum(H[:6])%2==0}=={
        (1,0,0,0,1,0),(1,0,1,0,0,0),(1,1,0,0,0,0),(1,1,0,1,1,0),(1,2,2,2,1,0)}
    print('PASS h5 k2 coefficient constraints',flush=True)

def small_integer_nearness():
    for h,mm in [(2,(3,4)),(3,(4,6)),(5,(8,12)),(6,(9,12))]:
        assert tuple(max(abs(H[h+j]) for H in cvecs(h,2)) for j in (1,2))==mm
    for h,k in [(5,2),(6,2),(6,3)]:
        def b(j):
            a,c=tuple(max(abs(H[j+i]) for H in cvecs(j,2)) for i in (1,2))
            return F(a,17)+F(c,17**2)+F(2**(j+3),17**2*15)
        assert b(h)+b(k)<1

def low_primes():
    small_integer_nearness();h5_k2_coeffs()
    n,s=intscan(5,2,17,1024);assert n==13944 and {(p,q) for p,q,*_ in s}=={(23,2539)} and len(s)==1
    assert not interval_scan(23,5,2,9,4,2539)[1]
    n=0
    for p in (3,5,7,11,13):
        c,s=interval_scan(p,5,2,15,8);assert not s;n+=c
    assert n==468612
    print('PASS h5 k2 small',n,13944,flush=True)
    for k,ct in [(2,147906),(3,659450)]:
        c,s=intscan(6,k,17,150);assert c==2784 and not s
        n=0
        for p in (3,5,7,11,13):
            c,s=interval_scan(p,6,k,16,2*k+4);assert not s;n+=c
        assert n==ct
        print('PASS h6 k',k,'small',n,2784,flush=True)

if __name__=='__main__':
    import sys
    if '--composition-only' not in sys.argv:
        k1_uniform();k1_small();low_primes()
    assert sharp_composition(6,2,139)=={'parity':142,'nonidentity':146}
    assert sharp_composition(6,3,147)=={'parity':572,'nonidentity':576,'identity':4}
    print('PASS sharp h6 k2,k3 composition',flush=True)
    for (h,k),want in EXPECTED.items():
        got=poly_bound(h,k);assert got==want,(h,k,got,want)
        print('PASS general composition',h,k,*got,flush=True)
