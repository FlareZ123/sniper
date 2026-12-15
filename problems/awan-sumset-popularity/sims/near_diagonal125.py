#!/usr/bin/env python3
"""Exact diagnostics and all-height fixed center/square-gap enumeration."""
from math import comb,isqrt
import argparse
from quartic_gap125 import f,bounded,verify


def params(c):
    x,y,z,w=c
    verify(*c)
    U,V=(x+y)//2,(x-y)//2
    Up,Vp=(z+w)//2,(z-w)//2
    t,P=Up-U,Up+U
    Q,R=V*V-Vp*Vp,V*V+Vp*Vp
    W=U*U+3*V*V-5
    Wp=Up*Up+3*Vp*Vp-5
    k=W-Wp
    X=8*t*P-k
    C=3*k*(k*k+64*t**4-320*t*t)
    assert t>0 and k>0 and X>0
    assert k==3*Q-t*P
    assert k*(W+Wp)==4*Q*(2*R-5)
    assert 2*X*R==3*k*P*P+40*t*P+3*k*t*t-20*k
    assert X*(128*t*t*R-3*k*X-6*k*k-320*t*t)==C
    if C:
        assert C%X==0
        if 8*V<=x:
            assert x**6<20160*V**10
    else:
        assert (t,k)==(2,16)
        assert V%2==Vp%2==0 and 5*(V//2)**2-13*(Vp//2)**2==8
    return t,k,C


def positive_divisors(n):
    assert n>0
    out=[]
    for i in range(1,isqrt(n)+1):
        if n%i==0:
            out.append(i)
            if i*i!=n:out.append(n//i)
    return out


def fixed(t,k):
    """All collisions at fixed positive t,k, except explicit infinite branch."""
    C=3*k*(k*k+64*t**4-320*t*t)
    if C==0:
        if (t,k)==(1,16):return []
        raise ValueError('infinite Pell branch (2,16)')
    hits=[]
    for X in positive_divisors(abs(C)):
        if (X+k)%(8*t):continue
        P=(X+k)//(8*t)
        if P<=t or (P-t)%2 or (t*P+k)%3:continue
        Q=(t*P+k)//3
        N=3*k*P*P+40*t*P+3*k*t*t-20*k
        if N%(2*X):continue
        R=N//(2*X)
        if R<Q or (R-Q)%2:continue
        v2,w2=(R+Q)//2,(R-Q)//2
        V,Vp=isqrt(v2),isqrt(w2)
        if V*V!=v2 or Vp*Vp!=w2:continue
        U,Up=(P-t)//2,(P+t)//2
        c=(U+V,U-V,Up+Vp,Up-Vp)
        x,y,z,w=c
        if not (x>z>=w>y>=5 and all(a%2 for a in c)):continue
        if f(x)+f(y)!=f(z)+f(w):continue
        assert params(c)[:2]==(t,k)
        hits.append(c)
    assert len(set(hits))==len(hits)
    return sorted(hits)


def pell(a,b):
    assert a>0 and b>0 and 5*a*a-13*b*b==8
    assert (24*b*b-1)%5==0
    U=(24*b*b-1)//5
    c=(U+2*a,U-2*a,U+2+2*b,U+2-2*b)
    assert params(c)==(2,16,0)
    return c


def level(c):
    x,y,z,w=c
    return comb((x-5)//2+4,4)+comb((y-5)//2+4,4)


def orbit_diagnostics(steps=40):
    reduced=[]
    for b in range(-6,7):
        X=isqrt(65*b*b+40)
        if X*X==65*b*b+40 and X%5==0:reduced.append((X//5,b))
    assert reduced==[(5,-3),(5,3)]
    seen=set()
    for seed in [(5,3),(21,13)]:
        a,b=seed
        for i in range(steps):
            c=pell(a,b);D=level(c)
            assert D not in seen;seen.add(D)
            assert D%257 in (148,42,136)
            assert pow((384*D+16)%257,128,257)==256
            a,b=129*a+208*b,80*a+129*b
        a,b=seed; residues=[]
        for i in range(6):
            U=(24*b*b-1)*pow(5,-1,257)%257
            x,y=(U+2*a)%257,(U-2*a)%257
            j,l=(x-5)*pow(2,-1,257)%257,(y-5)*pow(2,-1,257)%257
            residues.append((comb(j+4,4)+comb(l+4,4))%257)
            a,b=(129*a+208*b)%257,(80*a+129*b)%257
        assert (a,b)==seed and set(residues)=={148,42,136}
    assert not ({comb(j+4,4)%257 for j in range(257)}&{148,42,136})
    return len(seen)


def box(tmax,kmax):
    hits=[]
    for t in range(1,tmax+1):
        for k in range(1,kmax+1):
            if (t,k)!=(2,16):hits+=fixed(t,k)
    assert len(hits)==len(set(hits))
    return sorted(hits)


if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--height',type=int,default=100001)
    p.add_argument('--gap',type=int,default=24)
    p.add_argument('--tmax',type=int,default=20)
    p.add_argument('--kmax',type=int,default=100)
    args=p.parse_args()
    print('Pell orbit and mod257 checks PASS:',orbit_diagnostics())
    count,known=bounded(args.height,args.gap)
    exact=box(args.tmax,args.kmax)
    for c in known:
        t,k,C=params(c)
        if C and t<=args.tmax and k<=args.kmax:assert c in exact
        elif C==0:assert (t,k)==(2,16)
    exact_bounded={c for c in exact if c[0]<=args.height and verify(*c)[1]<=args.gap}
    known_bounded={c for c in known if (lambda q:q[2] and q[0]<=args.tmax and q[1]<=args.kmax)(params(c))}
    assert exact_bounded==known_bounded
    print('fixed-center/square-gap COMPLETE (excluding Pell branch):',args.tmax*args.kmax-int(args.tmax>=2 and args.kmax>=16),'parameter pairs',len(exact),'collisions')
    print('bounded replay PASS:',count,'chords',len(known),'collisions')
    print('all-height non-Pell hits:',exact[:50])
    if exact: print('maximum height in box:',max(c[0] for c in exact))
