#!/usr/bin/env python3
"""Exact adaptive calibration and permanent count gate; accepts pure, mixed, lift and adaptive traces."""
from fractions import Fraction as F
from math import isqrt
import argparse,re
from verify_two_step_saturated_agent46 import CAP,census,ongrid

D=10**6

def rate_bound(sq,sign):
    z=isqrt(sq.numerator*D*D//sq.denominator)
    if sign<0 and z*z*sq.denominator<sq.numerator*D*D:z+=1
    assert z>0
    r=F(z,D);assert (r*r<=sq if sign>0 else r*r>=sq)
    return r

def check_rate(a,b,z,prev,n,t,k):
    assert ongrid(b) and z<=b<=prev and 0<a<=n**k*prev
    r=F(a,b);assert F((n-t)**k*z,prev)<=r<=F(n**k*prev,z)
    return r

def check_mixed(c,dd,x,y,rate,z,prev,n,t,sign):
    r1=check_rate(c,dd,z,prev,n,t,1);sq=F(x,y)
    assert min(F((n-t)**2*z,prev),F((n-t)*z,prev)**2)<=sq<=max(F(n*n*prev,z),F(n*prev,z)**2)
    assert (sq>=max(r1*r1,rate) if sign>0 else sq<=min(r1*r1,rate))
    rho=rate_bound(sq,sign);factor=(min if sign>0 else max)(F(1),r1/rho)
    return r1,sq,rho,factor

def check_lift(j,k,bn,bd,b1,b2,z,prev,n,t):
    assert 0<j<=n*n*prev and (n-t)*z<=k<=n*prev
    lift=F(j,k);assert F((n-t)**2*z,n*prev)<=lift<=F(n*n*prev,(n-t)*z)
    blends=[]
    for A,a,b in ((n,bn,bd),(1,b1,b2)):
        assert 0<a<=(A*n+n*n)*prev and (A+n-t)*z<=b<=(A+n)*prev
        R=F(a,b);assert F((A*(n-t)+(n-t)**2)*z,(A+n)*prev)<=R<=F((A*n+n*n)*prev,(A+n-t)*z)
        blends.append((A,R))
    return lift,blends

def add_anchors(A,t,sign,h,scale,e,o,rate,seed,mixed=None,lifts=None):
    ev=sign*e*scale;od=sign*o*scale;assert ev>0 and od>0
    for length,anchor in ((t,ev),(t+1,od)):
        start=length+2*h;A.append((start,anchor,rate,seed,2))
        if mixed:
            r1,sq,rho,factor=mixed;A.append((start,anchor*factor,rho,seed,1))
    if lifts:
        assert mixed;lift,blends=lifts;r1=mixed[0];start=t+1+2*h
        A.append((start,od,lift,seed,1))
        for w,R in blends:A.append((start,(w*ev+od)/(1+F(w)/r1),R,seed,1))

def read(path):
    with open(path) as f:
        h=dict((k,int(v)) for k,v in re.findall(r'(\w+)=(-?\d+)',next(f)))
        assert set(h)=={'n','t','L','K','old','B','QLOW','sign','cap','full','frozen','count'},h
        n,t,L,K,O,B,QLOW,sign=[h[k] for k in ('n','t','L','K','old','B','QLOW','sign')]
        assert h['cap']==CAP and h['count']==2 and sign in (-1,1)
        assert 2<=t<=12 and n<=30 and 1<=L<=18 and n-L>=1 and n>t and 0<=K<=t and 0<=O<=t and 0<=QLOW<=min(B,K+1) and B<=L
        assert h['full']==census(n,t,L,K,O,B,QLOW) and h['frozen']==census(n,t-2,L,K,O,B,QLOW)
        P=1;prev=None;anchors=[];best=[]
        for ix,line in enumerate(f):
            if line.startswith('ADAPT '):
                m=re.fullmatch(r'ADAPT seed=(\d+) target=(\d+)/(\d+)\s*',line);assert m
                seed,p,q=map(int,m.groups());assert seed==ix-1 and seed>=6 and 0<p<=100000 and 0<q<=1000
                bz,bprev=z,prev;bm,bx=mn,mx;oldprev=None
                for j,line in enumerate(f):
                    m=re.fullmatch(r'a (\d+) div (\d+) min (-?\d+) max (-?\d+) cal (\d+)/(\d+) even (-?\d+) odd (-?\d+) one (\d+)/(\d+) two (\d+)/(\d+) mixed2 (\d+)/(\d+) lift (\d+)/(\d+) blendN (\d+)/(\d+) blend1 (\d+)/(\d+)\s*',line);assert m,line
                    k,d,mn,mx,ca,cb,e,o,c,dd,a,b,x,y,la,lb,bn,bd,b1,b2=map(int,m.groups());assert k==j
                    assert mn<=mx and sign*mn>0 and sign*mx>0 and ongrid(mn) and ongrid(mx)
                    if j==0:assert d==0 and (mn,mx)==(bm,bx) and ca==cb>0
                    else:assert d==(max(n*p*q,n*n*q*q)*oldprev+CAP-1)//CAP
                    prev=max(abs(mn),abs(mx));z=min(abs(mn),abs(mx));oldprev=prev
                    if ca:
                        assert ongrid(ca) and ongrid(cb) and bz<=ca<=bprev and z<=cb<=prev
                        cal=F(ca,cb);assert F(bz,prev)<=cal<=F(bprev,z)
                        rate=check_rate(a,b,z,prev,n,t,2);mix=check_mixed(c,dd,x,y,rate,z,prev,n,t,sign);lifts=check_lift(la,lb,bn,bd,b1,b2,z,prev,n,t)
                        assert sign*e>0 and sign*o>0 and abs(e)<=n**t*prev and abs(o)<=n**(t+1)*prev
                        name=f'adapt{seed}.{j}';add_anchors(anchors,t,sign,seed,F(P,CAP)*cal,e,o,rate,name,mix,lifts)
                        best.append((name,rate,mix[1],lifts[0],cal))
                    else:assert (cb,c,dd,a,b,x,y,la,lb,bn,bd,b1,b2,e,o)==(1,0,1,0,1,0,1,0,1,0,1,0,1,0,0)
                break
            m=re.fullmatch(r'h (\d+) div (\d+) min (-?\d+) max (-?\d+) even (-?\d+) odd (-?\d+) rate (\d+)/(\d+) approx \S+(?: one (\d+)/(\d+) mixed2 (\d+)/(\d+)(?: lift (\d+)/(\d+) blendN (\d+)/(\d+) blend1 (\d+)/(\d+))?)?\s*',line);assert m,line
            i,d,mn,mx,e,o,a,b=map(int,m.groups()[:8]);assert i==ix
            assert mn<=mx and sign*mn>0 and sign*mx>0 and ongrid(mn) and ongrid(mx)
            if i==0:assert d==0 and mn==mx==sign*CAP
            else:assert d==(n*n*prev+CAP-1)//CAP and d>0;P*=d
            prev=max(abs(mn),abs(mx));z=min(abs(mn),abs(mx));mix=None;lifts=None
            if a:rate=check_rate(a,b,z,prev,n,t,2)
            else:assert b==1 and e==o==0;rate=None
            if m.group(9) is not None:
                c,dd,x,y=map(int,m.groups()[8:12]);assert bool(c)==bool(x)==bool(a)
                if c:mix=check_mixed(c,dd,x,y,rate,z,prev,n,t,sign)
                else:assert dd==y==1
                if m.group(13) is not None:
                    la,lb,bn,bd,b1,b2=map(int,m.groups()[12:18]);assert bool(la)==bool(bn)==bool(b1)==bool(a)
                    if la:lifts=check_lift(la,lb,bn,bd,b1,b2,z,prev,n,t)
                    else:assert lb==bd==b2==1
            if e or o:
                assert i>=6 and rate is not None and sign*e>0 and sign*o>0 and abs(e)<=n**t*prev and abs(o)<=n**(t+1)*prev
                name=f'pure{i}';add_anchors(anchors,t,sign,i,F(P,CAP),e,o,rate,name,mix,lifts)
                best.append((name,rate,mix[1] if mix else None,lifts[0] if lifts else None,F(1)))
        assert anchors,path
    print('census PASS',path,h['full'],h['frozen'])
    for i,label in ((1,'pure2'),(2,'mixed2'),(3,'literal lift')):
        b=[r for r in best if r[i] is not None]
        if b:print('best',label,(max if sign>0 else min)(b,key=lambda r:r[i]))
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
    start=2*l['t']+4;tails={};gaps=[];minimum=None;assert through>=start
    for m in range(start,through+1):
        p=m%2
        if p in tails:continue
        al=[(at(a,m),a) for a in L if applicable(a,m)];au=[(at(a,m),a) for a in U if applicable(a,m)]
        ratio=max(al)[0]/min(au)[0] if al and au else F(0)
        if ratio<=1:gaps.append((m,ratio))
        if minimum is None or ratio<minimum[1]:minimum=(m,ratio)
        if ratio>1:
            cand=[(x/y,a,b) for x,a in al for y,b in au if x>y and per2(a)>=per2(b)]
            if cand:tails[p]=(m,*max(cand))
        if len(tails)==2:break
    checked=m
    for p,(m,r,a,b) in sorted(tails.items()):print('TAIL parity',p,'from',m,'ratio',r,'rates',per2(a),per2(b),'steps',a[4],b[4],'seeds',a[3],b[3])
    if len(tails)==2 and not gaps:
        print('ALL-LENGTH ADAPTIVE/PURE PASS n',l['n'],'finite checked',start,checked,'minimum',minimum);return True
    print('INCONCLUSIVE tail parities',list(tails),'checked',checked,'minimum',minimum)
    if gaps:print('GAPS',len(gaps),'first',gaps[0][0],'last',gaps[-1][0],'initial ratio',float(gaps[0][1]),'final ratio',float(gaps[-1][1]))
    return False

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--lower',nargs='+',required=True);p.add_argument('--upper',nargs='+',required=True);p.add_argument('--through',type=int,default=300);a=p.parse_args();raise SystemExit(0 if gate(a.lower,a.upper,a.through) else 1)
