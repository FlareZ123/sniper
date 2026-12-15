#!/usr/bin/env python3
"""Exact certificate and optional numerical proposal for shifts 1 <= s <= 21/20.
Verify: python3 forest_band115.py --data forest_band_rows115.json
Generate (SciPy only for untrusted proposals): python3 forest_band115.py --generate --data ...
"""
from fractions import Fraction as Q
from math import comb, lcm
from functools import lru_cache
from pathlib import Path
import argparse, json, hashlib
SCALE=10**11
S0,S1=Q(1),Q(21,20)
U0,U1=Q(1,7),Q(4,3)
UPPER_J=81
ELL=(15402,15439,15478,15516,15555,15594,15633,15672,15712,15752,15792,15832,15873,15914,15955,15996,16038,16080,16122,16164)

def mean_lower(s):
    # The ratio of piecewise-linear lower mean to positive linear M(s)
    # has its minimum among the two endpoints and the intersection.
    return min(max(Q(1,2)-x/3,Q(7,10)-49*x/55)/((1-2*x)/(s+2)+2*x/(2*s+3))
               for x in (Q(0),Q(33,92),Q(1,2)))

def mean_upper(s):return 7/(7-3*s)

def nmax(j,shi):return ((4+3*shi)*j-3).__floor__()

@lru_cache(None)
def triples(j,n):
    return [(k,comb(k,j-1),comb(k,j),comb(k,j+1)) for k in range(n+1)]

def h_extrema(j,k,l,u):
    hs=[l**j/(1+l)**k,u**j/(1+u)**k]
    if k>j:
        peak=Q(j,k-j)
        if l<peak<u:hs.append(peak**j/(1+peak)**k)
    return min(hs),max(hs)

def central_geom(j,l,u):
    V=2*u*(j-1)*(1+u)/(2+u)
    g=[]
    for k,b0,b1,b2 in triples(j,nmax(j,S1)):
        h0,h1=h_extrema(j,k,l,u)
        x0=(k-j+1)*l-(j-1);x1=(k-j+1)*u-(j-1)
        g.append((b0,b1,b2,h0,h1,x0,x1,(x1-x0)**2/4))
    return V,g

def upper_geom(j):
    ml=mean_lower(S0)*j;mh=mean_upper(S1)*(j-1)
    if ml>=mh:return None
    center=(ml+mh)/2;l=7/(3*S1)-1;u=7/(3*S0)-1
    g=[]
    for k,b0,b1,b2 in triples(j,nmax(j,S1)):
        h0,h1=h_extrema(j,k,l,u);x=Q(k)-center
        g.append((b0,b1,b2,h0,h1,x,x,Q(0)))
    return ml,mh,center,g

def minA(g,w,b,c):
    # D_s is concave in s; minimum over [S0,S1] at an endpoint.
    # h is positive, so check both endpoints and its possible maximum.
    # The concave quadratic is bounded by the endpoint maximum plus interpolation surcharge.
    ans=None
    for b0,b1,b2,h0,h1,x0,x1,d in g:
        d0=b1-w*S0*b0-(1-w)*b2/S0
        d1=b1-w*S1*b0-(1-w)*b2/S1
        D=min(d0,d1)
        lower=min(D*h0,D*h1)
        z=lower-max(b*x0-c*x0*x0,b*x1-c*x1*x1)-c*d
        ans=z if ans is None else min(ans,z)
    return ans

def proposal(j,g,budget):
    import numpy as np
    from scipy.optimize import linprog
    rows=[];rhs=[]
    for b0,b1,b2,h0,h1,x0,x1,d in g:
        for s in (S0,S1):
            for h in (h0,h1):
                for x in set((x0,x1)):
                    rows.append([float((s*b0-b2/s)*h),1,float(x),float(d-x*x),0])
                    rhs.append(float((b1-b2/s)*h))
    for x,v in budget:
        rows.append([0,-1,-float(x),float(v),1]);rhs.append(0.)
    sol=linprog([0,0,0,0,-1],A_ub=np.asarray(rows),b_ub=np.asarray(rhs),bounds=[(0,1),(None,1),(-1,1),(0,1),(None,None)],method='highs')
    if not sol.success or -sol.fun<=1e-8:return None
    wi,bi,ci=[round(float(sol.x[i])*SCALE) for i in (0,2,3)]
    w,b,c=(Q(t,SCALE) for t in (wi,bi,ci))
    if not(0<=w<=1 and c>=0):return None
    ai=(minA(g,w,b,c)*SCALE).__floor__();a=Q(ai,SCALE)
    margin=min(a+b*x-c*v for x,v in budget)
    if margin<=0:return None
    return [wi,ai,bi,ci],margin

def generate():
    central=[];upper=[]
    for j in range(2,22):
        stack=[(0,0)];n=0;min_margin=None
        while stack:
            d,i=stack.pop();l=U0+(U1-U0)*Q(i,2**d);u=U0+(U1-U0)*Q(i+1,2**d)
            V,g=central_geom(j,l,u)
            ret=proposal(j,g,[(Q(0),V)])
            if ret is None:
                assert d<20,(j,l,u)
                stack.extend([(d+1,2*i+1),(d+1,2*i)])
            else:
                vals,m=ret;central.append([j,d,i,*vals]);n+=1;min_margin=m if min_margin is None else min(min_margin,m)
        print('central rank',j,'boxes',n,'min margin',float(min_margin),flush=True)
    for j in range(2,UPPER_J):
        geom=upper_geom(j)
        if geom is None:continue
        ml,mh,center,g=geom
        budget=[(mu-center,(mu-center)**2+Q(3,5)*mu) for mu in (ml,mh)]
        ret=proposal(j,g,budget)
        assert ret is not None,('upper',j)
        vals,m=ret;upper.append([j,*vals])
        if j%10==0 or j==UPPER_J-1:print('upper rank',j,'margin',float(m),flush=True)
    return {'central':central,'upper':upper}

def q_check(a,b,c,delta,v):return a+b*delta-c*v>0

def verify(data):
    groups={j:[] for j in range(2,22)};fibres=0;min_margin=None
    for row in data['central']:
        assert len(row)==7 and all(type(v) is int for v in row)
        j,d,i,wi,ai,bi,ci=row
        assert j in groups and 0<=d<=20 and 0<=i<2**d and 0<=wi<=SCALE and ci>=0
        l=U0+(U1-U0)*Q(i,2**d);u=U0+(U1-U0)*Q(i+1,2**d)
        V,g=central_geom(j,l,u);w,a,b,c=(Q(t,SCALE) for t in (wi,ai,bi,ci))
        assert a<=minA(g,w,b,c),('central-fiber',j,d,i)
        margin=a-c*V;assert margin>0,('central-budget',j,d,i)
        min_margin=margin if min_margin is None else min(min_margin,margin)
        groups[j].append((l,u));fibres+=len(g)
    for j,I in groups.items():
        assert I and I[0][0]==U0 and I[-1][1]==U1 and all(x[1]==y[0] for x,y in zip(I,I[1:])),('central-cover',j)
    print('CENTRAL EXACT PASS',len(data['central']),'boxes',fibres,'fibers; min margin',min_margin,flush=True)
    needed=[j for j in range(2,UPPER_J) if mean_lower(S0)*j<mean_upper(S1)*(j-1)]
    assert [r[0] for r in data['upper']]==needed
    uf=0;um=None
    for row in data['upper']:
        assert len(row)==5 and all(type(v) is int for v in row)
        j,wi,ai,bi,ci=row;assert 0<=wi<=SCALE and ci>=0
        ml,mh,center,g=upper_geom(j);w,a,b,c=(Q(t,SCALE) for t in (wi,ai,bi,ci))
        assert a<=minA(g,w,b,c),('upper-fiber',j)
        margin=min(a+b*(mu-center)-c*((mu-center)**2+Q(3,5)*mu) for mu in (ml,mh))
        assert margin>0,('upper-budget',j)
        um=margin if um is None else min(um,margin);uf+=len(g)
    print('UPPER FINITE EXACT PASS',len(needed),'ranks',uf,'fibers; min margin',um,flush=True)
    check_analytic()

def compare_log(terms):
    """Return sign of sum q*log(r) by exact integer power products."""
    den=lcm(*(q.denominator for q,r in terms)); num=1;div=1
    for q,r in terms:
        assert r>0
        e=int(q*den)
        if e<0:r=1/r;e=-e
        num*=r.numerator**e;div*=r.denominator**e
    return (num>div)-(num<div)

def check_analytic():
    # At activity 7/3, upper case for j>=81. Band endpoints [a,b].
    # L=ell*j-5/4, T=(1+a)*j+a. All strict quadratic endpoint
    # inequalities are proved by positive coefficients after j=81+d.
    J=Q(UPPER_J);mins=[]
    assert len(ELL)==20
    for i,ellnum in enumerate(ELL):
        a=1+Q(i,400);b=1+Q(i+1,400);ell=Q(ellnum,10000)
        t=1+a;p=3*b/7;ml=mean_lower(a);mh=mean_upper(b)
        assert ell>1 and ell<t and ell*J-Q(5,4)>J-1
        assert ml<mh<t and ml>ell
        # F(t)-F(ell)<0, F(z)=z log z-(z-1)log(z-1)+z log p.
        assert compare_log([(t,t),(-(t-1),t-1),(-ell,ell),(ell-1,ell-1),(t-ell,p)])<0,('integral',i)
        # Short end integrals: decreasing f, left interval .75,
        # right interval a+.5. Worst left endpoint occurs at j=J.
        z=ell-Q(3,4)/J
        assert z>1 and p*t/(t-1)<1
        assert compare_log([(Q(3,4),p*z/(z-1)),(a+Q(1,2),p*t/(t-1))])<=0,('ends',i)
        for m,c0 in ((ml,Q(0)),(mh,-mh)):
            # Q(j)=(T-mu)(mu-L)-3mu/5 with mu=m*j+c0.
            A=(t-m)*(m-ell)
            B=(t-m)*(c0+Q(5,4))+(a-c0)*(m-ell)-Q(3,5)*m
            C=(a-c0)*(c0+Q(5,4))-Q(3,5)*c0
            shifted=(A,2*A*J+B,A*J*J+B*J+C)
            assert all(v>0 for v in shifted),('quadratic',i,m,shifted)
            mins.append(shifted[-1])
    print('UPPER ANALYTIC EXACT PASS',len(ELL),'bands; cutoff',UPPER_J,'minimum endpoint at cutoff',min(mins),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--generate',action='store_true');p.add_argument('--data',type=Path,default=Path(__file__).with_name('forest_band_rows115.json'));p.add_argument('--analytic-only',action='store_true');args=p.parse_args()
    if args.analytic_only:check_analytic()
    else:
        if args.generate:
            data=generate();args.data.write_text(json.dumps(data,separators=(',',':'))+'\n')
        raw=args.data.read_bytes();verify(json.loads(raw));print('data SHA256',hashlib.sha256(raw).hexdigest(),flush=True)
