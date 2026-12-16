#!/usr/bin/env python3
"""Exact high-half LC certificate; no floating point or external packages."""
from collections import Counter
from functools import cache
from math import comb, isqrt, prod

S=1<<64

def data(n,fac):
    ds={1:1}
    for p,e in fac:
        terms=[(1,1)]+[(p**a,p**(a-1)*(p-1)) for a in range(1,e+1)]
        ds={d*u:v*w for d,v in ds.items() for u,w in terms}
    pairs=[]
    for d,phi in ds.items():
        if not 1<d<n//d: continue
        e=n//d
        if (phi,d)>(ds[e],e): d,e=e,d
        a,b=ds[e],ds[d]
        pairs.append((d,e,a,b,e*e%n==0))
    c=ds[isqrt(n)] if isqrt(n)**2==n else 0
    D=sum(p[2] for p in pairs)+(c>0)
    return pairs,c,D,ds

def mul(A,B):
    x,y,z=A; u,v,w=B
    return (x*u+S-1)//S,(x*v+y*u+S-1)//S,(x*w+2*y*v+z*u+S-1)//S

def mono(e):
    # scaled value, first derivative, second derivative at 1/2
    v=1<<(64-e)
    return v,2*e*v,4*e*(e-1)*v

def high(n,fac):
    pairs,c,D,_=data(n,fac)
    r=sum(not z for d,e,a,b,z in pairs)+bool(c or any(z for d,e,a,b,z in pairs))
    lo=(D+1)//2
    if D<2:return True,0
    if lo+1<=r:return False,None
    P=(S,0,0); T=0; C=[S,0,0]
    if c:
        C[0]+=(S//2+c-1)//c; C[1]+=(S+c-1)//c
    for d,e,a,b,z in pairs:
        if not z and a==b: T+=1<<(64-min(a,64))
        for m in [a]+([a-b] if not z and a>b else []):
            v,w,y=mono(min(m,64)); P=mul(P,(S+v,w,y))
        if z:
            m=a-1+bool(c); m0=min(m,64)
            weight=b if m<=64 else 65
            for i,v in enumerate(mono(m0)): C[i]+=(weight*v+(c or 1)-1)//(c or 1)
    pp=mul(P,C)[2]
    beta=(S//2 if c else S)-T
    if beta<=0:return False,None
    A=2*D*beta; B=lo+1-r; C2=r*(r-1)//2
    num=pp*B+A*C2; den=A*B
    return num<den,(1000000*num+den-1)//den

def prime_sieve(N):
    p=[True]*(N+1); p[0]=p[1]=False
    for k in range(2,isqrt(N)+1):
        if p[k]:p[k*k:N+1:k]=[False]*((N-k*k)//k+1)
    return [i for i in range(2,N+1) if p[i]]

def enum(w):
    P=prime_sieve(1152)
    def go(chosen,j,nu,de,n,T):
        rem=w-len(chosen)-1
        for i in range(j,len(P)-rem):
            p=P[i]; mn=prod(P[i+1:i+rem+1]); md=4**rem
            first=not chosen
            amin,bmin=(2,9) if first and p==2 else (1,4) if first else (p,4)
            if nu*amin*mn>=48*de*bmin*md:break
            e=1; npow=p; nupow=1 if first else p
            while True:
                nn,dd=nu*nupow,de*(e+1)**2
                if nn*mn<48*dd*md:
                    ff=chosen+((p,e),)
                    if rem:yield from go(ff,i+1,nn,dd,n*npow,T*(e+1))
                    else:yield n*npow,ff,T*(e+1)
                elif not(first and p==2 and e==1):break
                e+=1; npow*=p; nupow*=p
    yield from go((),0,1,1,1,1)

def literal(n,fac):
    _,_,D,ds=data(n,fac)
    gcds=[d for d in ds if 1<d<n]
    weights=[ds[n//d] for d in gcds]
    adj=[sum(1<<j for j,e in enumerate(gcds) if i!=j and d*e%n==0) for i,d in enumerate(gcds)]
    @cache
    def go(mask):
        if not mask:return (1,)
        i=(mask&-mask).bit_length()-1
        A=go(mask^(1<<i)); B=go(mask&~((1<<i)|adj[i]))
        w=weights[i]
        P=[0,w] if gcds[i]**2%n==0 else [0]+[comb(w,j) for j in range(1,w+1)]
        out=[0]*max(len(A),len(B)+len(P)-1)
        for j,v in enumerate(A):out[j]+=v
        for j,v in enumerate(B):
            for k,u in enumerate(P):out[j+k]+=u*v
        while len(out)>1 and out[-1]==0:out.pop()
        return tuple(out)
    I=go((1<<len(gcds))-1)
    assert len(I)==D+1 and all(v>0 for v in I)
    assert all(I[k]**2>I[k-1]*I[k+1] for k in range(1,D))
    return D,I

def main():
    bad=[]; totals=Counter(); maxn=0
    expected={3:9736,4:16053,5:11918,6:3162,7:185}
    for w in range(3,8):
        ct=Counter(); mx=0; maxL=0; seen=set()
        for n,fac,T in enum(w):
            assert n not in seen; seen.add(n)
            assert n<48*fac[0][0]*T*T
            ct['all']+=1; mx=max(mx,n)
            if n>=192*fac[0][0]*(T//2)**2:
                ct['outside_exact']+=1;continue
            ok,v=high(n,fac)
            if not ok:bad.append((n,fac,v));ct['fail']+=1
            else:ct['pass']+=1;maxL=max(maxL,v)
        assert ct['all']==expected[w]
        print(w,dict(ct),'maxn',mx,'max_scaled_L',maxL)
        totals.update(ct);maxn=max(maxn,mx)
    assert [n for n,fac,v in bad]==[30,60],bad
    for n,fac,_ in bad:
        D,I=literal(n,fac)
        print('literal',n,'D',D,'all interior strict',D-1,'coefficients',I)
    print('TOTAL',dict(totals),'maxn',maxn,'PASS')

if __name__=='__main__':main()
