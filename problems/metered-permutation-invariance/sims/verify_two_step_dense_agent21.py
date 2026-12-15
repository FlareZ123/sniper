#!/usr/bin/env python3
"""Independent exact census and rational two-parity certificate gate for parking_two_step_agent21."""
from fractions import Fraction as F
from math import comb, perm
import argparse,re
CAP=429473792; Q=13107

def choose(n,k):return comb(n,k) if 0<=k<=n else 0
def falling(n,k):return perm(n,k) if 0<=k<=n else 0

def pattern(b,k,O):
    o=min(b,O)
    return sum(choose(k,j)*falling(o,j)*falling(b-o,k-j)*falling(b-k,o-j) for j in range(k+1))

def census(p,L,K,O,B,QLOW,CLOW=0):
    if CLOW:
        v=[0]*(p+1)
        for m in range(1<<L):
            b=m.bit_count()
            if b>p:continue
            extra=int(bool(B) and (m&((1<<B)-1)).bit_count()>=K+1 and m&((1<<QLOW)-1)==(1<<QLOW)-1)
            k=min(b,max(K+extra,(m&((1<<CLOW)-1)).bit_count()))
            v[b]+=pattern(b,k,O)
        return sum(choose(p,b)*v[b] for b in range(p+1))
    def v(b):
        base=choose(L,b)*pattern(b,min(b,K),O)
        if B and b>K:
            extra=sum(choose(B-QLOW,j)*choose(L-B,b-QLOW-j) for j in range(max(0,K+1-QLOW),B-QLOW+1))
            base+=extra*(pattern(b,K+1,O)-pattern(b,K,O))
        return base
    return sum(choose(p,b)*v(b) for b in range(min(p,L)+1))

def ongrid(x):
    x=abs(x)
    return any(x%(1<<e)==0 and Q<=x//(1<<e)<2*Q for e in range(10,15))

def prefix_ceil(x):
    if x<16384:return (x+3)//4*4
    e=2
    while e<16 and x>=8192*(1<<e):e+=1
    return (x+(1<<e)-1)//(1<<e)*(1<<e)

def read(path):
    with open(path) as f:
        h=dict((k,int(v)) for k,v in re.findall(r'(\w+)=(-?\d+)',next(f)))
        assert set(h) in ({'n','t','L','K','old','B','QLOW','sign','cap','full','frozen','count'},{'n','t','L','K','old','B','QLOW','CLOW','sign','cap','full','frozen','count'}),h
        CLOW=h.get('CLOW',0);assert 0<=CLOW<=h['L']
        n,t,L,K,O,B,QLOW,sign=[h[k] for k in ('n','t','L','K','old','B','QLOW','sign')]
        assert h['cap']==CAP and h['count']==2 and sign in (-1,1)
        assert 2<=t<=12 and n<=30 and 1<=L<=18 and n-L>=t+1 and 0<=K<=t and 0<=O<=t and 0<=QLOW<=min(B,K+1) and B<=L
        assert h['full']==census(t,L,K,O,B,QLOW,CLOW) and h['frozen']==census(t-2,L,K,O,B,QLOW,CLOW),h
        rows=[];P=1;prev=None;anchors=[]
        for line in f:
            m=re.fullmatch(r'h (\d+) div (\d+) min (-?\d+) max (-?\d+) even (-?\d+) odd (-?\d+) rate (\d+)/(\d+) approx \S+\s*',line)
            assert m,line
            i,d,mn,mx,e,o,a,b=map(int,m.groups());assert i==len(rows)
            assert mn<=mx and sign*mn>0 and sign*mx>0 and ongrid(mn) and ongrid(mx)
            if i==0:assert d==0 and mn==mx==sign*CAP
            else:
                assert d==(n*n*prev+CAP-1)//CAP and d>0
                P*=d
            prev=max(abs(mn),abs(mx));z=min(abs(mn),abs(mx))
            if a:
                assert ongrid(b) and z<=b<=prev and a<=n*n*prev
                rate=F(a,b)
                assert rate>=F((n-t)**2*z,prev) and rate<=F(n*n*prev,z)
            else:
                assert b==1 and e==o==0
                rate=None
            # Zero prefix markers are omitted, not asserted zero counts.
            if e or o:
                assert i>=6 and rate is not None and sign*e>0 and sign*o>0
                for length,raw in ((t,e),(t+1,o)):
                    assert abs(raw)<=n**length*(prefix_ceil(prev) if sign<0 and 'CLOW' in h else prev)
                    anchors.append((length+2*i,F(sign*raw*P,CAP),rate,i))
            rows.append((i,rate))
        assert rows and anchors
    return h,[(i,r) for i,r in rows if r is not None],anchors

def at(a,m):
    k=m-a[0];assert k>=0 and k%2==0
    return a[1]*a[2]**(k//2)

def best(A,m,lower):
    valid=[a for a in A if a[0]<=m and (m-a[0])%2==0]
    return (max if lower else min)(valid,key=lambda a:at(a,m),default=None)

def gate(lower,upper,through,lower_extra=(),upper_extra=()):
    l,lr,L=read(lower);u,ur,U=read(upper)
    assert l['n']==u['n'] and l['t']+1==u['t'] and (l['sign'],u['sign'])==(1,-1)
    for path in lower_extra:
        h,r,a=read(path);assert (h['n'],h['t'],h['sign'])==(l['n'],l['t'],1)
        lr+=r;L+=a
    for path in upper_extra:
        h,r,a=read(path);assert (h['n'],h['t'],h['sign'])==(u['n'],u['t'],-1)
        ur+=r;U+=a
    n,t=l['n'],l['t'];start=2*t+4 # A34 gives strict through 2t+3
    print('census PASS',l['full'],u['full'],'frozen',l['frozen'],u['frozen'])
    print('best raw rates',max(lr,key=lambda x:x[1]),min(ur,key=lambda x:x[1]))
    tails={};minimum=None;gaps=[]
    for m in range(start,through+1):
        p=m%2
        if p in tails:continue
        a,b=best(L,m,True),best(U,m,False)
        ratio=at(a,m)/at(b,m) if a is not None and b is not None else F(0)
        if ratio<=1:gaps.append((m,ratio))
        if minimum is None or ratio<minimum[1]:minimum=(m,ratio)
        if ratio>1:
            cand=[(x,y) for x in L if x[0]<=m and (m-x[0])%2==0 for y in U if y[0]<=m and (m-y[0])%2==0 and x[2]>=y[2] and at(x,m)>at(y,m)]
            if cand:
                x,y=max(cand,key=lambda z:at(z[0],m)/at(z[1],m))
                tails[p]=(m,x,y,at(x,m)/at(y,m))
        if len(tails)==2:break
    checked=m
    for p,(m,x,y,r) in sorted(tails.items()):print('TAIL parity',p,'from',m,'ratio',r,'rates',x[2],y[2],'seeds',x[3],y[3])
    if len(tails)==2 and not gaps:
        print('ALL-LENGTH TWO-PARITY PASS n',n,'m>=',t+2,'finite checked',start,checked,'minimum',minimum if minimum is None or minimum[0]<100 else (minimum[0],float(minimum[1])))
        return True
    print('INCONCLUSIVE', 'tail parities',list(tails),'checked through',checked,'minimum',minimum if minimum is None or minimum[0]<100 else (minimum[0],float(minimum[1])))
    if gaps:
        print('UNSEPARATED LENGTHS',len(gaps),'first',gaps[0][0],'last',gaps[-1][0], 'initial ratio',float(gaps[0][1]),'final ratio',float(gaps[-1][1]))
        print('gaps <= 100:', [x for x,r in gaps if x<=100])
    return False

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('lower');p.add_argument('upper');p.add_argument('--lower-extra',action='append',default=[]);p.add_argument('--upper-extra',action='append',default=[]);p.add_argument('--through',type=int,default=200);a=p.parse_args()
    raise SystemExit(0 if gate(a.lower,a.upper,a.through,a.lower_extra,a.upper_extra) else 1)
