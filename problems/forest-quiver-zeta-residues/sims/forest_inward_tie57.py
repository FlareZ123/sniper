#!/usr/bin/env python3
"""Rank-two merge Y with direct exterior leaves: exact transfer and low-degree checks."""
from random import Random
from fractions import Fraction
from functools import lru_cache


def graph(a,b,d,P,Q,M):
    assert P and Q and a<P[0] and b<Q[0] and all(x<y for x,y in zip(P,P[1:])) and all(x<y for x,y in zip(Q,Q[1:]))
    w=[a,b,d,M-P[-1]-Q[-1]-d];arcs=[(3,2)];assert w[3]>0
    for leaf,tail in [(0,P),(1,Q)]:
        start=len(w);prev=w[leaf]
        for v in tail:w.append(v-prev);prev=v
        arcs.append((start,leaf))
        arcs.extend((i,i+1) for i in range(start,len(w)-1))
        arcs.append((len(w)-1,3))
    assert sum(w)==M
    return w,arcs


def direct_H(w,arcs,x,mod):
    """Independent order-ideal chain sum, using all proper ideals."""
    N=len(w);M=sum(w);E=[v+M for v in w]
    for a,b in arcs:E[a]-=M
    z={0:1}
    for m in range(1,(1<<N)-1):
        if any(m>>b&1 and not m>>a&1 for a,b in arcs):continue
        e=sum(E[i] for i in range(N) if m>>i&1)
        den=(pow(x,e,mod)-1)%mod
        if not den:raise ZeroDivisionError
        z[m]=sum(v for m0,v in z.items() if m0&m==m0)*pow(den,-1,mod)%mod
    return sum(z.values())%mod


def transfer_H(a,b,d,P,Q,M,x,mod):
    inv=lambda z:pow(z%mod,-1,mod)
    one=lambda e:(1-pow(x,e,mod))%mod
    def prod(xs):
        p=1
        for y in xs:p=p*y%mod
        return p
    VA=prod(one(M+a-s)*inv(one(s)) for s in P)
    VB=prod(one(M+b-s)*inv(one(s)) for s in Q)
    p,q=sum(P),sum(Q);D=a+b;S=D+d
    ea=(-1)**(len(P)+1);eb=(-1)**(len(Q)+1)
    A0=inv(one(2*M)*one(M-d));Aa=inv(one(M-a)*one(a+d));Ab=inv(one(M-b)*one(b+d));AD=inv(one(D)*one(M+S))
    F=(-ea*eb*pow(x,M-d+p+q,mod)*VA*VB*A0+eb*pow(x,q,mod)*VB*Aa+ea*pow(x,p,mod)*VA*Ab-pow(x,D,mod)*AD)%mod
    k0=inv(one(M+a)*one(M+b)*one(M+d))*prod(-pow(x,s,mod)*inv(one(s)) for s in P+Q)%mod
    return -pow(x,2*M,mod)*one(-2*M)*k0*one(M+d)*ea*eb*pow(x,-p-q,mod)*inv(VA*VB)*F%mod


def poly(parts):
    p=1
    for a in parts:p^=p<<a
    return p


def mul(a,b):
    p=0
    while b:
        t=b&-b;p^=a<<(t.bit_length()-1);b^=t
    return p


def ord2(a):return (a&-a).bit_length()-1 if a else 10**9


def lowpoly(a,b,d,P,Q):
    D=a+b;s=sum(Q)-D;A=poly(P);B=poly(Q)
    return mul(poly((D,a+d)),B)^mul(poly((b+d,a+d)),mul(A,B))^(mul(poly((D,b+d)),A)<<s)


def series_F2(a,b,d,P,Q,M,lim):
    """Literal truncated series of normalized four-term transfer modulo 2."""
    mask=(1<<lim)-1
    def unit(parts,denoms):
        out=poly(parts)&mask
        for s in denoms:
            # Inverse of 1+x^s by doubling (geometric series in char 2).
            k=s
            while k<lim:out=(out^(out<<k))&mask;k*=2
        return out
    p,q=sum(P),sum(Q);D=a+b;S=D+d;v=min(p,q,D)
    A=[M+a-s for s in P];B=[M+b-s for s in Q]
    return ((unit(A+B,list(P)+list(Q)+[2*M,M-d])<<(M-d+p+q-v)) ^
            (unit(B,list(Q)+[M-a,a+d])<<(q-v)) ^
            (unit(A,list(P)+[M-b,b+d])<<(p-v)) ^
            (unit([],[D,M+S])<<(D-v)))&mask


@lru_cache(None)
def partitions(total,lo):
    ans=[]
    if total>=lo:ans.append((total,))
    for first in range(lo,(total-1)//2+1):
        ans.extend((first,)+tail for tail in partitions(total-first,first+1))
    return tuple(ans)


def diagnostics():
    rng=Random(571213);checked=0
    for trial in range(750):
        a,b,d=[rng.randrange(1,18) for _ in range(3)]
        P=[];Q=[]
        for start,A in [(a,P),(b,Q)]:
            for i in range(rng.randrange(1,5)):start+=rng.randrange(1,18);A.append(start)
        P=tuple(P);Q=tuple(Q);M=P[-1]+Q[-1]+d+rng.randrange(1,30)
        w,arcs=graph(a,b,d,P,Q,M)
        mod=1000000007;x=rng.randrange(2,mod-1)
        try:u=direct_H(w,arcs,x,mod);v=transfer_H(a,b,d,P,Q,M,x,mod)
        except (ValueError,ZeroDivisionError):continue
        assert u==v,(a,b,d,P,Q,M,x,u,v)
        checked+=1
    print('TRANSFER CHECK PASS',checked,flush=True)
    # All deliberately second-tied A profiles with total leaf mass <=45;
    # compare the literal mod-2 series of the full transfer with its low
    # polynomial degree witness. Also sample the other tie patterns.
    count=0;worst=(Fraction(0),None)
    for D in range(3,45):
        for a in range(1,D//2+1):
            b=D-a
            for P in partitions(D,a+1):
                if len(P)<2:continue
                q=D+P[0]
                for Q in partitions(q,b+1):
                    for d in range(1,46-D):
                        S=D+d;M=max((9*S+1)//2,P[-1]+Q[-1]+d+1)
                        N=lowpoly(a,b,d,P,Q)
                        assert N.bit_length()-1==q+2*S
                        k=ord2(N);assert 2*k<7*S
                        T=min(M-a,M-b,M-d+q)
                        assert k<T and k<M
                        assert ord2(series_F2(a,b,d,P,Q,M,min(M,T)))==k
                        count+=1
                        cand=(Fraction(k,S),(a,b,d,P,Q,k))
                        if cand[0]>worst[0]:worst=cand
    print('SECOND-TIE CHECK PASS',count,'max observed lowest degree/S',worst,flush=True)
    cases=0
    for i in range(1000):
        a,b,d=[rng.randrange(1,24) for _ in range(3)];D=a+b;S=D+d
        if i%2:
            P=(D,);Q=rng.choice(partitions(D+b+d,b+1))
        else:
            if min(a,b)<2:continue
            v=rng.randrange(max(a,b)+1,D);P=rng.choice(partitions(v,a+1));Q=rng.choice(partitions(v,b+1))
        M=max(5*S,P[-1]+Q[-1]+d+1);v=series_F2(a,b,d,P,Q,M,M)
        assert v and ord2(v)<M
        cases+=1
    print('OTHER-TIE CHECK PASS',cases,flush=True)

if __name__=='__main__':diagnostics()
