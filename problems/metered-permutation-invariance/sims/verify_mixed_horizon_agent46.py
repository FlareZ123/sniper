#!/usr/bin/env python3
"""Independent rational count gate for pure and literal-correlated stopping rates."""
from fractions import Fraction as F
from math import isqrt
import argparse,re
from verify_two_step_saturated_agent46 import CAP,census,ongrid

D=10**6

def rate_bound(sq,sign):
    z=isqrt(sq.numerator*D*D//sq.denominator)
    if sign<0 and z*z*sq.denominator<sq.numerator*D*D:z+=1
    assert z>0
    r=F(z,D)
    assert (r*r<=sq if sign>0 else r*r>=sq)
    return r

def read(path):
    with open(path) as f:
        h=dict((k,int(v)) for k,v in re.findall(r'(\w+)=(-?\d+)',next(f)))
        assert set(h)=={'n','t','L','K','old','B','QLOW','sign','cap','full','frozen','count'},h
        n,t,L,K,O,B,QLOW,sign=[h[k] for k in ('n','t','L','K','old','B','QLOW','sign')]
        assert h['cap']==CAP and h['count']==2 and sign in (-1,1)
        assert 2<=t<=12 and n<=30 and 1<=L<=18 and n-L>=1 and n>t and 0<=K<=t and 0<=O<=t and 0<=QLOW<=min(B,K+1) and B<=L
        assert h['full']==census(n,t,L,K,O,B,QLOW) and h['frozen']==census(n,t-2,L,K,O,B,QLOW)
        P=1;prev=None;anchors=[];best2=[];bestmix=[]
        for ix,line in enumerate(f):
            m=re.fullmatch(r'h (\d+) div (\d+) min (-?\d+) max (-?\d+) even (-?\d+) odd (-?\d+) rate (\d+)/(\d+) approx \S+(?: one (\d+)/(\d+) mixed2 (\d+)/(\d+))?\s*',line)
            assert m,line
            i,d,mn,mx,e,o,a,b=map(int,m.groups()[:8]);assert i==ix
            assert mn<=mx and sign*mn>0 and sign*mx>0 and ongrid(mn) and ongrid(mx)
            if i==0:assert d==0 and mn==mx==sign*CAP
            else:
                assert d==(n*n*prev+CAP-1)//CAP and d>0
                P*=d
            prev=max(abs(mn),abs(mx));z=min(abs(mn),abs(mx))
            if a:
                assert ongrid(b) and z<=b<=prev and a<=n*n*prev
                rate=F(a,b);best2.append((i,rate))
                assert F((n-t)**2*z,prev)<=rate<=F(n*n*prev,z)
            else:assert b==1 and e==o==0;rate=None
            rho=None
            if m.group(9) is not None:
                c,dd,x,y=map(int,m.groups()[8:]);assert bool(c)==bool(x)==bool(a)
                if c:
                    assert ongrid(dd) and z<=dd<=prev and c<=n*prev
                    r1=F(c,dd);sq=F(x,y)
                    assert F((n-t)*z,prev)<=r1<=F(n*prev,z)
                    assert min(F((n-t)**2*z,prev),F((n-t)*z,prev)**2)<=sq<=max(F(n*n*prev,z),F(n*prev,z)**2)
                    assert (sq>=max(r1*r1,rate) if sign>0 else sq<=min(r1*r1,rate))
                    rho=rate_bound(sq,sign);factor=(min if sign>0 else max)(F(1),r1/rho)
                    bestmix.append((i,sq,rho,factor))
                else:assert dd==y==1
            if e or o:
                assert i>=6 and rate is not None and sign*e>0 and sign*o>0
                for length,raw in ((t,e),(t+1,o)):
                    assert abs(raw)<=n**length*prev
                    anchor=F(sign*raw*P,CAP)
                    anchors.append((length+2*i,anchor,rate,i,2))
                    if rho is not None:anchors.append((length+2*i,anchor*factor,rho,i,1))
        assert anchors,path
    print('census PASS',path,h['full'],h['frozen'],'best pure2',(max if sign>0 else min)(best2,key=lambda r:r[1]))
    if bestmix:print('best mixed',(max if sign>0 else min)(bestmix,key=lambda r:r[1]))
    return h,anchors

def applicable(a,m):return m>=a[0] and (m-a[0])%a[4]==0

def at(a,m):
    assert applicable(a,m)
    return a[1]*a[2]**((m-a[0])//a[4])

def per2(a):return a[2]**(2//a[4])

def gate(lower,upper,through):
    l,L=read(lower[0]);u,U=read(upper[0]);assert (l['n'],l['t']+1,l['sign'],u['sign'])==(u['n'],u['t'],1,-1)
    for paths,h,A in ((lower[1:],l,L),(upper[1:],u,U)):
        for path in paths:
            h2,a=read(path);assert all(h2[k]==h[k] for k in ('n','t','sign'));A+=a
    start=2*l['t']+4;tails={};gaps=[];minimum=None
    assert through>=start
    for m in range(start,through+1):
        p=m%2
        if p in tails:continue
        al=[(at(a,m),a) for a in L if applicable(a,m)];au=[(at(a,m),a) for a in U if applicable(a,m)]
        ratio=max(al)[0]/min(au)[0] if al and au else F(0)
        if ratio<=1:gaps.append((m,ratio))
        if minimum is None or ratio<minimum[1]:minimum=(m,ratio)
        # Same-parity permanent tail: compare exact two-arrival rates even for mixed anchors.
        if ratio>1:
            cand=[(x/y,a,b) for x,a in al for y,b in au if x>y and per2(a)>=per2(b)]
            if cand:tails[p]=(m,*max(cand))
        if len(tails)==2:break
    checked=m
    for p,(m,r,a,b) in sorted(tails.items()):print('TAIL parity',p,'from',m,'ratio',r,'rates',per2(a),per2(b),'steps',a[4],b[4],'seeds',a[3],b[3])
    if len(tails)==2 and not gaps:
        print('ALL-LENGTH MIXED/PURE PASS n',l['n'],'finite checked',start,checked,'minimum',minimum);return True
    print('INCONCLUSIVE tail parities',list(tails),'checked',checked,'minimum',minimum)
    if gaps:print('GAPS',len(gaps),'first',gaps[0][0],'last',gaps[-1][0],'initial ratio',float(gaps[0][1]),'final ratio',float(gaps[-1][1]))
    return False

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--lower',nargs='+',required=True);p.add_argument('--upper',nargs='+',required=True);p.add_argument('--through',type=int,default=300);a=p.parse_args();raise SystemExit(0 if gate(a.lower,a.upper,a.through) else 1)
