#!/usr/bin/env python3
"""Exact rank-two N=4 diagnostics; no floating point."""
from itertools import combinations_with_replacement, product
from random import Random
import sys

def terms(m,a,c,p=None):
    if p is None: p=min(a,c)
    return ((p,m-a),(c-p,m-a-1),(a-p,a-1),(m-a-c+p,a))

def Bprefix(m,a,c,j):
    q=m//2
    return sum(w*max(0,j-k+1) for w,k in terms(m,a,c))-sum(w*max(0,j-k+1) for w,k in terms(m,q,q))

def Aprefix(m,a,j):
    q=m//2
    def f(k):
        x=max(0,j-k+1); return x*(x+1)//2
    return f(a)+f(m-a)-f(q)-f(m-q)

def mixed(max_m):
    count=0
    for m in range(2,max_m+1):
        q=m//2
        for a in range(m+1):
            for c in range(m+1):
                dc=q*(m-q)-c*(m-c)
                for j in range(m-1):
                    assert Bprefix(m,a,c,j)+Aprefix(m,a,j)+dc>=0, (m,a,c,j)
                    count+=1
    print('Exact mixed-prefix checks:',count,flush=True)

def check_models(max_m):
    count=direct=equal=0; rng=Random(234)
    for m in range(2,max_m+1):
        assert m<=128
        # The Q-product l1 norm is <= (m+1)^2 for each phase vector.
        # After subtraction, multiplication by (1+z)^2 and division by t^2,
        # every coefficient is bounded by 8*(3*m+5)*(m+1)^2*4^m,
        # strictly below half this packed base for m<=128.
        bits=3*m+40; Z=1<<bits; mask=Z-1; t=1-Z
        Y=(1+Z)**2; D=Z*(1-Z*Z); X=Y-D; U=Y-2*D
        C=1-Z*Z; Knum=1+Z+2*Z*Z
        yp=[Y**i for i in range(m+1)];xp=[X**i for i in range(m+1)];up=[U**i for i in range(m+1)]
        F=[xp[j]*yp[m-1-j] for j in range(m)]
        f=[xp[j]*yp[m-j]+xp[m-j]*yp[j] for j in range(m+1)]
        def S(a,c,p):
            return sum(w*F[j] for w,j in terms(m,a,c,p) if w)
        def H(types):
            # bit 0 low, bit 1 centre, bit 2 high; 1 routes group 1.
            a=sum(bool(x&1) for x in types);b=sum(bool(x&4) for x in types);c=sum(bool(x&2) for x in types)
            u=sum(bool(x&1) and not x&4 for x in types);v=sum(bool(x&4) and not x&1 for x in types)
            ac=sum((x&3)==3 for x in types);bc=sum((x&6)==6 for x in types)
            h0=Knum*Knum*yp[m]-Knum*Z**2*(f[a]+f[b])+Z**4*(2*xp[m]+xp[m-u-v]*(up[u]*yp[v]+up[v]*yp[u]))
            hc=(1+Z)*C*Z**2*(m*Knum*yp[m-1]-Z**2*(S(a,c,ac)+S(b,c,bc)))
            hcc=(1+Z)**2*C*C*Z**4*yp[m-2]*c*(m-c)
            return h0+hc+hcc,(a,b,c,u,v,ac,bc)
        q=m//2
        hb=H([7]*q+[0]*(m-q))[0]
        for types in combinations_with_replacement(range(8),m):
            hf,stats=H(types);a,b,c,u,v,ac,bc=stats
            delta=hb-hf; l,rem=divmod(delta,t*t);assert rem==0
            expected_eq=(all(q<=x<=m-q for x in (a,b,c)) and min(u,v)==0 and ac==min(a,c) and bc==min(b,c))
            assert (l==0)==expected_eq, (m,types,stats)
            equal+=expected_eq
            prefix=0;R=0
            while l:
                x=l&mask
                if x>=Z//2:x-=Z
                l=(l-x)>>bits;prefix+=x
                assert prefix>=0,(m,types,R,prefix)
                R+=1
            count+=1
        if m<=6:
            powers=[Z**j for j in range(3*m+2)]
            def Q(marks):
                marks=sorted(marks);cost=sum(4-b for b in marks);ans=powers[cost]
                for b in marks:
                    ans-=powers[cost+b];cost+=2*b-4;ans+=powers[cost]
                return ans
            for _ in range(20):
                types=[rng.randrange(8) for i in range(m)];h=0
                for phases in product(range(4),repeat=m):
                    group=[[],[]]
                    for ty,b in zip(types,phases):
                        if b:group[0 if ty&(1<<(b-1)) else 1].append(b)
                    h+=Q(group[0])*Q(group[1])
                assert H(types)[0]==(1+Z)**2*h,(m,types)
                direct+=1
        if m%4==0:print('m',m,'models',count,'direct',direct,flush=True)
    print('Exact phase-map models:',count,'equality models:',equal,'independent direct phase sums:',direct,flush=True)

if __name__=='__main__':
    mixed(int(sys.argv[1]) if len(sys.argv)>1 else 30)
    check_models(int(sys.argv[2]) if len(sys.argv)>2 else 12)
