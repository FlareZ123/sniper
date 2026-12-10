#!/usr/bin/env python3
"""Square-root split exact certificate for the bounded-quotient Hensel theorem.
Import quotient_hensel_cover72.py from the same directory.
"""
from quotient_hensel_cover72 import polynomials,mod_masks
from math import gcd,isqrt
from sympy import primerange
import argparse


def sieve(lo,hi,masks,chunk=2_000_000):
    if lo>hi or any(len(bad)==q for q,bad in masks):return
    for a in range(lo,hi+1,chunk):
        n=min(hi+1,a+chunk)-a;ok=bytearray(b'\x01')*n
        for q,bad in masks:
            for r in bad:
                pos=(r-a)%q
                if pos<n:ok[pos::q]=b'\x00'*((n-1-pos)//q+1)
        pos=ok.find(b'\x01')
        while pos>=0:
            yield a+pos
            pos=ok.find(b'\x01',pos+1)


def exact(d,c,a0,R,z):
    n=a0+c*z*(d*d*z-1)
    if n%a0:return False
    p=n//a0;u=d*d*z
    if p<=100000 or p==d or p%2==0 or not 2<=u<=p-2:return False
    m=d*p**(R-1);D=c*p**(2*R)+4*(c*z-a0)*(m-2)*((p+1)*m-2)
    return D>=0 and D%c==0 and isqrt(D//c)**2==D//c


def j_masks(d,c,a0,R,S,M,qmax):
    out=[]
    for q in map(int,primerange(3,qmax+1)):
        if gcd(q,a0*c*M)!=1:continue
        roots=[[] for _ in range(q)]
        for x in range(q):roots[x*x%q].append(x)
        cs=[int(x.p)*pow(int(x.q),-1,q)%q for x in S.all_coeffs()]
        ca=c*pow(a0,-1,q)%q;ac=a0*pow(c,-1,q)%q
        allowed=set()
        for z in range(q):
            p=(1+ca*z*(d*d*z-1))%q
            if not p:continue
            pr=pow(p,R,q);m=d*pow(p,R-1,q)%q
            D=(pr*pr+4*(z-ac)*(m-2)*((p+1)*m-2))%q
            if not roots[D]:continue
            s=0
            for a in cs:s=(s*z+a)%q
            inv=M*pow(pr,-1,q)%q
            for u in roots[D]:allowed.add((u-s)*inv%q)
        bad=[r for r in range(q) if r not in allowed]
        if bad:out.append((q,bad))
    return out


def cover(d,c,a0,R,qmax=199,cap=300_000_000):
    assert 3<=qmax<100000
    T,P,S,M,B,rb=polynomials(d,c,a0,R)
    z_masks=mod_masks(d,c,a0,R)
    if any(len(bad)==q for q,bad in z_masks):
        return dict(d=d,c=c,a0=a0,R=R,B=B,uniform=[q for q,bad in z_masks if len(bad)==q],small=0,j_count=0,large=0,roots=[])
    Z=min(B,max(a0,isqrt(B+1)));J=(B+1)//(Z+1)
    if max(Z,2*J+1)>cap:return dict(d=d,c=c,a0=a0,R=R,B=B,Z=Z,J=J,skip=True)
    small=0;bad=[]
    for z in sieve(1,Z,z_masks):
        small+=1
        if exact(d,c,a0,R,z):bad.append(('small',z))
    H,rem=(P-S*S).div(T**R);assert rem.is_zero
    TH=T**R;MS=M*S;MH=M*M*H
    masks=j_masks(d,c,a0,R,S,M,qmax)
    js=set()
    if Z<B:
        for sig in (-1,1):
            js.update(sieve(sig*M-J,sig*M+J,masks))
    large=0
    for j in sorted(js):
        G=MH-2*j*MS-j*j*TH
        assert not G.is_zero
        for z in G.ground_roots():
            if z.q!=1 or not Z<int(z)<=B:continue
            large+=1
            if exact(d,c,a0,R,int(z)):bad.append(('large',j,int(z)))
    return dict(d=d,c=c,a0=a0,R=R,M=M,B=B,Z=Z,J=J,qmax=qmax,small=small,j_count=len(js),large=large,roots=bad)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--d',type=int,default=3);ap.add_argument('--c',type=int,nargs='+',default=[1,2]);ap.add_argument('--a0',type=int,default=1);ap.add_argument('--rmin',type=int,default=8);ap.add_argument('--rmax',type=int,default=11);ap.add_argument('--qmax',type=int,default=199);ap.add_argument('--cap',type=int,default=300_000_000);args=ap.parse_args()
    for c in args.c:
        assert (args.d-1)*(args.d-2)%c==0 and gcd(c,args.a0)==1
        for R in range(args.rmin,args.rmax+1):
            row=cover(args.d,c,args.a0,R,args.qmax,args.cap);print(row,flush=True)
            if not row.get('skip'):assert not row['roots']
