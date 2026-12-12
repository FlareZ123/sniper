#!/usr/bin/env python3
"""Exact certificate for the finite residual of Rather's conjecture.
No floating point arithmetic is used. See full-proof-agent62.md.
"""
from fractions import Fraction as F
from math import isqrt, prod
from functools import lru_cache
from collections import Counter
from pathlib import Path
import json,sys
from coarse62 import coarse

P=48
DEN=1<<P

def ceilq(x):
    return F(-(-x.numerator*DEN//x.denominator),DEN)

@lru_cache(None)
def power_table(rho):
    if rho==1:return (F(1),)
    t=[F(1)]; x=F(1)
    while True:
        x*=rho
        t.append(ceilq(x))
        if t[-1]==F(1,DEN):return tuple(t)

def powupper(rho,e):
    assert e>=0 and 0<rho<=1
    t=power_table(rho)
    return t[min(e,len(t)-1)]

def phidiv(fac):
    ds={1:1}
    for p,e in fac:
        ds={d*p**j:v*(1 if j==0 else (p-1)*p**(j-1))
            for d,v in ds.items() for j in range(e+1)}
    return ds

def params(n,fac):
    phi=phidiv(fac); ds=sorted(phi)[1:-1]
    N=n-phi[n]-1
    E2=sum(phi[n//d]*(d-1-(d*d%n==0)) for d in ds)
    assert E2%2==0
    sigma=int(isqrt(n)**2==n); c=phi[isqrt(n)] if sigma else 0
    indep=[];cl=[];ties=0
    for d in ds:
        e=n//d
        if d>=e:break
        if phi[d]==phi[e]:ties+=1
        if (phi[d],d)>(phi[e],e):d,e=e,d
        a,b=phi[e],phi[d]
        (cl if e*e%n==0 else indep).append((a,b))
    D=sum(a for a,b in indep+cl)+sigma
    Q=sum(b for a,b in cl)+c
    if n%4==2:
        m=n//2
        top=3**sum(u*u<m and phi[u]==phi[m//u] for u in phi if m%u==0)
    else:top=(c if sigma else 1)*2**ties
    return N,E2,D,sigma,c,Q,indep,cl,top

def mass(rho,sigma,c,indep,cl,signed):
    pref=rho**sigma+c+rho**sigma*sum(b*powupper(rho,a-1) for a,b in cl)
    result=ceilq(pref)
    for a,b in indep:
        result=ceilq(result*(1+powupper(rho,a-b)+(powupper(rho,a) if signed else 0)))
    return result

def cert(n,fac):
    N,E2,D,sigma,c,Q,indep,cl,top=params(n,fac)
    if D<12:return False,'small'
    K=max(1,min(N*N//(2*N+4*E2),N//2-1)+1)
    H=D//4; S=(Q+1)*(1<<len(indep))
    if K<=H:
        if H<(2*S).bit_length():return False,'early'
        if K<(2*S).bit_length() and 2*S*(2*K)**K>=D**K:return False,'early'
    mb=mass(F(7,8),sigma,c,indep,cl,False)
    h=1; v=3*mb*F(6,7)
    while v>=h:
        h+=1;v*=F(6,7)
        if h*h>D:return False,'window'
    a=(D-h-1)//2;b=D//2+1
    if a<H or 3*(a+1)<D or 3*b>2*D:return False,'window'
    g=max(0,isqrt(D)-3)
    while max(h+1,g+2)**2>D-g+1 and g>0:g-=1
    if max(h+1,g+2)**2>D-g+1 or a+1<2 or b>D-g-1:return False,'curvature'
    L=min(g+1,min((u for u,v in indep),default=D+1))
    q=F(D-a,D)
    mu=F(4*(D+1-(h+1)**2),3*(D+2)**2)
    if mu<=0:return False,'curvature'
    for rho in (F(7,8),F(15,16),F(3,4),F(31,32),F(99,100),F(1)):
        if rho<q:continue
        m=mass(rho,sigma,c,indep,cl,True);r=q/rho;t=top*mu
        if 4*m.numerator*pow(r.numerator,L)*t.denominator < t.numerator*m.denominator*pow(r.denominator,L):
            return True,'ok'
    return False,'error'

def readcases(ratio,small):
    for n,fac,T in json.loads(Path(ratio).read_text()):
        assert n==prod(p**e for p,e in fac) and T==prod(e+1 for p,e in fac)
        assert n.bit_length()<=T
        yield n,fac,T
    for line in Path(small).read_text().splitlines():
        n,T,k,*v=map(int,line.split());fac=list(zip(v[::2],v[1::2]));assert k==len(fac)
        assert n==prod(p**e for p,e in fac) and T==prod(e+1 for p,e in fac)
        assert n.bit_length()>T
        yield n,fac,T

def run(ratio,small,out):
    c=Counter();seen=set();bad=[];maxbad=0
    for n,fac,T in readcases(ratio,small):
        assert n not in seen;seen.add(n)
        assert len(fac)>=2 and sum(e for p,e in fac)>=4
        assert not coarse(n,fac[0][0],len(fac),T)[0]
        ok,why=cert(n,fac);c[why]+=1
        if not ok:bad.append((n,fac,why));maxbad=max(maxbad,n)
        if len(seen)%5000==0:print('checked',len(seen),'remaining',len(bad),flush=True)
    print('exact sharp tests',len(seen),'outcomes',dict(c),'max unresolved',maxbad,flush=True)
    assert len(seen)==45846 and c['ok']==45687 and len(bad)==159 and maxbad==2880
    Path(out).write_text(json.dumps(sorted(bad)))

if __name__=='__main__':
    run(*sys.argv[1:])
