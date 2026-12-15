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

def census(p,L,K,O,B,QLOW):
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

def read(path):
    with open(path) as f:
        h=dict((k,int(v)) for k,v in re.findall(r'(\w+)=(-?\d+)',next(f)))
        assert set(h)=={'n','t','L','K','old','B','QLOW','sign','cap','full','frozen','count'},h
        n,t,L,K,O,B,QLOW,sign=[h[k] for k in ('n','t','L','K','old','B','QLOW','sign')]
        assert h['cap']==CAP and h['count']==2 and sign in (-1,1)
        assert 2<=t<=12 and n<=30 and 1<=L<=18 and n-L>=t+2 and 0<=K<=t and 0<=O<=t and 0<=QLOW<=min(B,K+1) and B<=L
        assert h['full']==census(t,L,K,O,B,QLOW) and h['frozen']==census(t-2,L,K,O,B,QLOW),h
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
            assert ongrid(b) and z<=b<=prev and 0<a<=n*n*prev
            rate=F(a,b)
            assert rate>=F((n-t)**2*z,prev) and rate<=F(n*n*prev,z)
            # Zero prefix markers are omitted, not asserted zero counts.
            if e or o:
                assert i>=6 and sign*e>0 and sign*o>0
                for length,raw in ((t,e),(t+1,o)):
                    assert abs(raw)<=n**length*prev
                    anchors.append((length+2*i,F(sign*raw*P,CAP),rate,i))
            rows.append((i,rate))
        assert rows and anchors
    return h,rows,anchors

def at(a,m):
    k=m-a[0];assert k>=0 and k%2==0
    return a[1]*a[2]**(k//2)

def best(A,m,lower):
    valid=[a for a in A if a[0]<=m and (m-a[0])%2==0]
    return (max if lower else min)(valid,key=lambda a:at(a,m),default=None)

def gate(lower,upper,through):
    l,lr,L=read(lower);u,ur,U=read(upper)
    assert l['n']==u['n'] and l['t']+1==u['t'] and (l['sign'],u['sign'])==(1,-1)
    n,t=l['n'],l['t'];start=2*t+4 # A34 gives strict through 2t+3
    print('census PASS',l['full'],u['full'],'frozen',l['frozen'],u['frozen'])
    print('best raw rates',max(lr,key=lambda x:x[1]),min(ur,key=lambda x:x[1]))
    tails={};minimum=None
    for m in range(start,through+1):
        a,b=best(L,m,True),best(U,m,False)
        if a is None or b is None:
            print('MISSING finite anchor m',m);return False
        ratio=at(a,m)/at(b,m)
        if ratio<=1:
            print('UNSEPARATED m',m,'ratio',ratio,'approx',float(ratio),'seeds',a[3],b[3]);return False
        if minimum is None or ratio<minimum[1]:minimum=(m,ratio)
        p=m%2
        if p not in tails:
            cand=[(x,y) for x in L if x[0]<=m and (m-x[0])%2==0 for y in U if y[0]<=m and (m-y[0])%2==0 and x[2]>=y[2] and at(x,m)>at(y,m)]
            if cand:
                x,y=max(cand,key=lambda z:at(z[0],m)/at(z[1],m))
                tails[p]=(m,x,y,at(x,m)/at(y,m))
        if len(tails)==2:
            print('ALL-LENGTH TWO-PARITY PASS n',n,'m>=',t+2,'finite checked',start,m,'minimum',minimum)
            for p,(m,x,y,r) in sorted(tails.items()):print('TAIL parity',p,'from',m,'ratio',r,'rates',x[2],y[2],'seeds',x[3],y[3])
            return True
    print('FINITE-ONLY',start,through,'minimum',minimum,'tail parities',list(tails))
    return False

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('lower');p.add_argument('upper');p.add_argument('--through',type=int,default=200);a=p.parse_args()
    raise SystemExit(0 if gate(a.lower,a.upper,a.through) else 1)
