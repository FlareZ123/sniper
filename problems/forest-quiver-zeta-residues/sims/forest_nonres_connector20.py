#!/usr/bin/env python3
"""Exact primitive-lift norm prep and sparse replay for nonresonant two-parent connectors."""
from functools import lru_cache
from math import gcd
from pathlib import Path
from itertools import product
import argparse, json, subprocess
M=1089; S=363; T=726

def divisors(n):
    return [d for d in range(1,n+1) if n%d==0]

@lru_cache(None)
def phi(n):
    return sum(gcd(k,n)==1 for k in range(1,n+1))

@lru_cache(None)
def cyc2(n):
    a=(1<<n)-1
    for d in divisors(n)[:-1]:
        q=cyc2(d); assert a%q==0; a//=q
    return a

def poly_div(f,g):
    f=list(f); q=[0]*(len(f)-len(g)+1)
    assert g[-1]==1
    for k in range(len(q)-1,-1,-1):
        q[k]=f[k+len(g)-1]
        for j,c in enumerate(g): f[k+j]-=q[k]*c
    assert not any(f)
    return tuple(q)

@lru_cache(None)
def cyclo(n):
    f=(-1,)+(0,)*(n-1)+(1,)
    for d in divisors(n)[:-1]: f=poly_div(f,cyclo(d))
    return f

def poly_eval_mod(coeff,x,N):
    ans=0
    for c in reversed(coeff): ans=(ans*x+c)%N
    return ans

@lru_cache(None)
def ring(w):
    K=2541-w; E=1089+w; h=gcd(M,K); t=K//h; v=M//h
    N=cyc2(t)
    while gcd(N,K)>1: N//=gcd(N,K)
    assert N>1 and gcd(N,K)==1 and pow(2,t,N)==1
    hs=h
    # Move every prime not dividing t to hc, with full primary power.
    hc=1
    for p in (3,11):
        if t%p:
            while hs%p==0: hs//=p; hc*=p
    assert hs*hc==h and gcd(hc,t)==1 and gcd(hs,hc)==1
    a=pow(2,pow(v,-1,t),N); c=pow(a,pow(hc,-1,t),N)
    assert pow(c,hc,N)==a and pow(a,v,N)==2
    deg=hs*phi(hc)
    norm=[None]*K
    for e in range(1,K):
        g=gcd(hs,e); d=hc//gcd(hc,e)
        z=pow(c,(e//g)%t,N)
        val=(1-z)%N if d==1 else poly_eval_mod(cyclo(d),z,N)
        norm[e]=pow(val,g*phi(hc)//phi(d),N)
        assert gcd(norm[e],N)==1
    return K,E,h,t,N,hs,hc,c,deg,norm

def groups(w):
    return [(a,b) for a in range(1,5) for b in range(a,5) if a+b<=4 and
            (5-a-b)<=S-(a+b)*w<=(5-a-b)*(w-1)]

def exponent(w,m,l,s):
    K,E,*_=ring(w)
    p=M*l-m
    a=p%K if s==0 else (M-p)%K
    b=(a-E if s==0 else a+E)%K
    # All actual cut exponents nonzero by c=4 isolation.
    # The relaxed grid may include geometrically impossible rows, but
    # such a cut is not allowed in an actual residue term.
    return a,b

def prepare(w,path):
    K,E,h,t,N,hs,hc,c,deg,norm=ring(w)
    gg=groups(w)
    with open(path,'w') as f:
        f.write(f'{w} {K} {N} {deg} {len(gg)}\n')
        for a,b in gg:
            assert gcd(a*b*(a+b),N)==1
            target=pow((-a*pow(b,-1,N))%N,deg,N)
            f.write(f'{a} {b} {target}\n')
        for m in range(1,T):
            for l in range(1,5):
                for s in (0,1):
                    a,b=exponent(w,m,l,s)
                    if not a or not b: continue
                    ratio=norm[b]*pow(norm[a],-1,N)%N
                    f.write(f'{m} {l} {s} {ratio}\n')
    return w,K,h,t,N.bit_length(),deg,len(gg)

@lru_cache(None)
def rem_monomial(hc,k):
    P=cyclo(hc); n=len(P)-1
    v=[0]*(k+1);v[k]=1
    for i in range(k,n-1,-1):
        z=v[i]
        for j,a in enumerate(P):v[i-n+j]-=z*a
    return tuple(v[:n]+[0]*max(0,n-len(v)))

def exact(w,A,B,cuts):
    K,E,h,t,N,hs,hc,c,deg,norm=ring(w)
    exps=[exponent(w,*cut) for cut in cuts]
    result=[0]*deg
    for side,C in enumerate((A,B)):
        for flags in product((0,1),repeat=len(cuts)):
            e=sum(pair[side] for f,pair in zip(flags,exps) if f)%K
            k,r=divmod(e,hs)
            factor=C*(-1)**sum(flags)*pow(c,k,N)%N
            for j,a in enumerate(rem_monomial(hc,k%hc)):
                result[r*phi(hc)+j]=(result[r*phi(hc)+j]+factor*a)%N
    return not any(result)

def replay(paths):
    total={1:0,3:0,4:0}; survivors=[]; counts={}
    for path in paths:
        for line in open(path):
            if line.startswith('#'): continue
            fields=list(map(int,line.split()))
            d,w,A,B=fields[:4]; cuts=[tuple(fields[i:i+3]) for i in range(4,len(fields),3)]
            assert len(cuts)==d
            assert all(cuts[i][0]<cuts[i+1][0] and cuts[i][1]<=cuts[i+1][1] for i in range(d-1))
            assert A<=cuts[0][1] and cuts[-1][1]<=5-B and (A,B) in groups(w)
            total[d]+=1
            if exact(w,A,B,cuts):
                survivors.append([d,w,A,B,cuts]);counts[(d,w)]=counts.get((d,w),0)+1
    print('norm matches',total,'exact survivors',len(survivors),'by (distance,w)',counts)
    return survivors

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--prep');ap.add_argument('--replay',nargs='+');ap.add_argument('--output');ap.add_argument('--lo',type=int,default=73);ap.add_argument('--hi',type=int,default=120);args=ap.parse_args()
    if args.prep:
        p=Path(args.prep);p.mkdir(parents=True,exist_ok=True)
        for w in range(args.lo,args.hi+1):
            if groups(w): print(prepare(w,p/f'{w}.txt'),flush=True)
    if args.replay:
        res=replay(args.replay)
        if args.output: Path(args.output).write_text(json.dumps(res,indent=2)+'\n')

if __name__=='__main__': main()
