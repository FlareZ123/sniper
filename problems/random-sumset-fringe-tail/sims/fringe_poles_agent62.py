#!/usr/bin/env python3
"""Independent exact finite Laurent computation and optional numerical pole diagnostics.
All coefficient arithmetic is Fraction arithmetic; mpmath diagnostics are not proof.
"""
from fractions import Fraction as Q
from itertools import product
import sys


def laurent(M):
    # p^4 times the moment, precision M+4 inclusive; two extra terms for /p^2.
    n=M+6
    def series(v):
        if isinstance(v,(int,Q)): return [Q(v)]+[Q(0)]*n
        return list(map(Q,v))+[Q(0)]*(n+1-len(v))
    zero=series(0); one=series(1); p=series([0,1]); q=series([1,-1])
    def add(a,b): return [x+y for x,y in zip(a,b)]
    def neg(a): return [-x for x in a]
    def sub(a,b): return add(a,neg(b))
    def mul(a,b): return [sum((a[j]*b[i-j] for j in range(i+1)),Q(0)) for i in range(n+1)]
    def inv(a):
        assert a[0]
        b=[1/a[0]]
        for i in range(1,n+1): b.append(-sum((a[j]*b[i-j] for j in range(1,i+1)),Q(0))/a[0])
        return b
    def div(a,b): return mul(a,inv(b))
    def shift2(a):
        assert a[:2]==[0,0],a[:2]
        return a[2:]+[Q(0),Q(0)]
    def power(a,k):
        r=one
        while k:
            if k&1: r=mul(r,a)
            k//=2
            if k: a=mul(a,a)
        return r
    # Solve lambda^2-(1-p)lambda-p(1-p)=0 coefficient by coefficient.
    lam=[Q(1)]
    for i in range(1,n+1):
        lam.append(-sum((lam[j]*lam[i-j] for j in range(1,i)),Q(0))-lam[i-1]+int(i==1)-int(i==2))
    rho=sub(q,lam); U=div(sub(one,rho),sub(lam,rho)); V=sub(one,U)
    assert sub(sub(mul(lam,lam),mul(q,lam)),mul(p,q))==zero
    K=M+3
    a=[one,one]
    for j in range(2,2*K+3): a.append(add(mul(q,a[-1]),mul(mul(p,q),a[-2])))
    terms=zero
    for k in range(1,K+1):
        den=mul(shift2(sub(one,a[2*k])),shift2(sub(one,a[2*k+2])))
        num=mul(add(one,mul(q,a[k])),add(mul(q,a[k-1]),a[2*k]))
        terms=add(terms,div(num,den))
    # p^2 A and p^2 B in F; their poles have been factored out.
    AA=div(mul(U,q),mul(lam,shift2(sub(one,lam))))
    BB=div(mul(U,add(one,div(mul(mul(q,q),U),lam))),shift2(sub(one,mul(lam,lam))))
    w=power(lam,K+1); w2=mul(w,w)
    tail=div(add(mul(AA,w),mul(BB,w2)),shift2(sub(one,mul(U,w2))))
    scaled=sub(mul(series(2),add(terms,tail)),series([0,0,2,-1,-1]))
    return {i-4:scaled[i] for i in range(M+5)}


def literal_pair(n,m,p):
    q=1-p; loops={i//2 for i in [n,m] if i%2==0}; G={i:set() for i in range(m+1) if i not in loops}
    for s in [n,m]:
        for x in G:
            y=s-x
            if y!=x and y in G: G[x].add(y)
    seen=set(); r=q**len(loops)
    a=[Q(1),Q(1)]
    for i in range(2,m+2):a.append(q*a[-1]+p*q*a[-2])
    for x in G:
        if x in seen:continue
        stack=[x]; seen.add(x); size=0
        while stack:
            z=stack.pop();size+=1
            for y in G[z]-seen: seen.add(y);stack.append(y)
        r*=a[size]
    return r


def pair_replay():
    count=0
    for p in [Q(1,3),Q(2,5),Q(4,5)]:
        q=1-p; a=[Q(1),Q(1)]
        for j in range(2,100):a.append(q*a[-1]+p*q*a[-2])
        for m in range(1,45):
            for n in range(m):
                k,x=divmod(m+1,m-n); y=m-n-x
                expected=a[2*k+2]**(x//2)*(q*a[k])**(x%2)*a[2*k]**(y//2)*(q*a[k-1])**(y%2)
                assert literal_pair(n,m,p)==expected,(n,m,p)
                count+=1
    print('Exact independent pair graphs:',count)


def pole_diagnostics():
    import mpmath as mp
    for k in [10,30,100,300]:
        mp.mp.dps=max(100,int(k*2))
        def roots(p):
            q=1-p; l=(q+mp.sqrt(q*q+4*p*q))/2; r=q-l; u=(1-r)/(l-r); return l,r,u,1-u
        t0=2*mp.pi*1j/(2*k-1); t1=t0-t0**mp.mpf('1.5')/(2*k-1)
        p0=mp.sqrt(t1)+t1/2
        def f(p):
            l,r,u,v=roots(p); return u*l**(2*k)+v*r**(2*k)-1
        p=mp.findroot(f,(p0,p0*(1+mp.mpf('0.001'))),maxsteps=80)
        l,r,u,v=roots(p);q=1-p;w=l**k;z=r**k;L=l*l;ell=1/L;S=r*r;rr=1/S;h=1+q*u*w
        alpha=v*z*z*(rr-ell);eps=v*z*z*(S-L)
        a=lambda j:u*l**j+v*r**j
        N=(q*a(k-2)+a(2*k-2))*(1-a(2*k+2))+(1+q*a(k))*(1-a(2*k-2))
        Nfact=v*z*(q*(1-L)*(rr-ell)+z*(rr-ell)*(1-L-h-q*v*z)-z*(S-L)*(h*ell+q*v*z*rr+alpha))
        print('k',k,'p',mp.nstr(p,10),'Re(-log lambda)*k^(5/2)',mp.nstr(mp.re(-mp.log(l))*k**mp.mpf('2.5'),10),'N/(v*rho^k)',mp.nstr(Nfact/(v*z),10),'relative factor error',mp.nstr(abs((N-Nfact)/Nfact),3))

if __name__=='__main__':
    M=int(sys.argv[1]) if len(sys.argv)>1 else 12
    c=laurent(M); print('Exact coefficients:',c)
    for j in [-2,0,2,4,8]:
        if j<M: assert laurent(j)=={k:v for k,v in c.items() if k<=j}
    expected={-4:Q(4),-3:Q(0),-2:Q(-6),-1:Q(14,15),0:Q(1871,1575),1:Q(-58727,330750),2:Q(44557207,382016250),3:Q(-6549935644561,34415843962500),4:Q(162991956665620366,387565422822703125)}
    assert all(c[j]==v for j,v in expected.items() if j<=M)
    pair_replay()
    if '--poles' in sys.argv:pole_diagnostics()
