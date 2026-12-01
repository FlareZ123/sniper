#!/usr/bin/env python3
"""Exact rank-five coupled retention and independent-cover certificate."""
from fractions import Fraction as Q
from itertools import combinations
from math import comb,ceil

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def gs(w):
    ps=[]
    for i in range(len(w)):
        p=[Q(C(j,i)) for j in range(len(w))]
        for v in ps:
            h=sum(x*a*b for x,a,b in zip(w,p,v))/sum(x*a*a for x,a in zip(w,v))
            p=[a-h*b for a,b in zip(p,v)]
        ps.append(p)
    return [[x/p[-1] for x in p] for p in ps]
wl=[C(5,j)*C(7,5-j) for j in range(6)]
wr=[C(4,j)*C(8,4-j) for j in range(5)]
wc=[C(5,j)*C(7,4-j) for j in range(5)]
wd=[C(4,j)*C(8,5-j) for j in range(5)]
HL,HR,G=gs(wl),gs(wr),gs(wc)
Z=[sum(w*h*h for w,h in zip(wc,row))*Q(C(12,i)-C(12,i-1),495) for i,row in enumerate(G)]
assert Z==list(map(Q,['1','10/7','20/9','4','10']))
A,B,lam=Q(52,5),Q(2,5),Q(13,5)
checked=0
for m in range(1,17):
    emin=max(m-1,25 if m==15 else 53 if m==16 else 0)
    for r in range(m+1):
        s=m-r
        for u in range(r-ceil(Q(5*r,12))+1):
            z=s*(r-u)
            for h in range(u,min(r*r//4,u*(r-u)+u*u//4)+1):
                if h+z<emin:continue
                assert z+lam*h<=A*r+B*s,(m,r,u,h,z)
                checked+=1
assert checked==5057
# Cross-edges of any retained subset of outsiders, with all star vertices.
for r in range(17):
    for s in range(17-r):
        if r+s==16 and r*s+r*r//4<53:continue
        assert r*s<=A*r+B*s
print('PASS: coupled component profiles',checked)
# Decimal coefficients below are exact rationals, not floating arithmetic.
# (equality multipliers, degree-5 PSD weight, (degree, lambda, sign, weight) rows,
# multiplier on 13 a_0/10-c_0 <= -base).
near=[
(['0.0160105','-0.0168242','0.1002061'],'1.665287',[(1,'1',-1,'0.1295466'),(2,'594251/500000',1,'0.4858938'),(3,'630957/1000000',-1,'0.0583626'),(3,'83543/125000',-1,'0.3710875'),(4,'158489/1000000',-1,'0.0722152'),(4,'18836491/1000000',-1,'0.0250296'),(4,'2113489/100000',1,'0.1202447')],'0'),
(['0.0177928','-0.0175714','0.097591'],'1.5799291',[(1,'1',-1,'0.1352998'),(2,'561009/500000',1,'0.4790851'),(3,'297831/500000',-1,'0.0166681'),(3,'630957/1000000',-1,'0.4091862'),(4,'18703/125000',-1,'0.0711699'),(4,'8891397/500000',-1,'0.0218235'),(4,'19952623/1000000',1,'0.1262669')],'0'),
(['0.0177928','-0.0175714','0.097591'],'1.5799291',[(1,'1',-1,'0.1352998'),(2,'561009/500000',1,'0.4790851'),(3,'297831/500000',-1,'0.0166681'),(3,'630957/1000000',-1,'0.4091862'),(4,'18703/125000',-1,'0.0710258'),(4,'419701/25000',-1,'0.0264657'),(4,'18836491/1000000',1,'0.130765')],'0')]
cover=[
(['0.0258897','-0.0255676','0.1420013'],'2.2989006',[(1,'1',-1,'0.1968702'),(2,'561009/500000',1,'0.6971003'),(3,'297831/500000',-1,'0.0242531'),(3,'630957/1000000',-1,'0.5953928'),(4,'99291/125000',-1,'0.4037254'),(4,'1584893/1000000',1,'0.2978923'),(4,'22387211/1000000',1,'0.1542483')],'0.4550657'),
(['0.0275693','-0.0258381','0.133696'],'2.114336',[(1,'1',-1,'0.1989536'),(2,'529627/500000',1,'0.6650701'),(3,'297831/500000',-1,'0.5555772'),(3,'630957/1000000',-1,'0.0391587'),(4,'168279/200000',-1,'0.4136291'),(4,'1584893/1000000',1,'0.3372295'),(4,'22387211/1000000',1,'0.138171')],'0.4088135'),
(['0.0275693','-0.0258381','0.133696'],'2.114336',[(1,'1',-1,'0.1989536'),(2,'529627/500000',1,'0.6650701'),(3,'297831/500000',-1,'0.5555772'),(3,'630957/1000000',-1,'0.0391587'),(4,'944061/1000000',-1,'0.3862581'),(4,'374059/250000',1,'0.4509659'),(4,'1000',-1,'0.0029364')],'0.4088135'),
(['0.0275693','-0.0258381','0.133696'],'2.114336',[(1,'1',-1,'0.1989536'),(2,'529627/500000',1,'0.6650701'),(3,'297831/500000',-1,'0.5555772'),(3,'630957/1000000',-1,'0.0391587'),(4,'1',-1,'0.399999'),(4,'374059/250000',1,'0.464651'),(4,'1000',-1,'0.0028805')],'0.4088135'),
(['0.0275693','-0.0258381','0.133696'],'2.114336',[(1,'1',-1,'0.1989536'),(2,'529627/500000',1,'0.6650701'),(3,'297831/500000',-1,'0.5555772'),(3,'630957/1000000',-1,'0.0391587'),(4,'529627/500000',-1,'0.4139008'),(4,'374059/250000',1,'0.4784936'),(4,'1000',-1,'0.0028214')],'0.4088135'),
(['0.0291962','-0.0261712','0.1260403'],'1.9528374',[(1,'1',-1,'0.2015179'),(2,'1',1,'0.6359591'),(3,'562341/1000000',-1,'0.4703801'),(3,'297831/500000',-1,'0.1019307'),(4,'529627/500000',-1,'0.414265'),(4,'374059/250000',1,'0.4916825'),(4,'1000',-1,'0.002568')],'0.3680186'),
(['0.0291962','-0.0261712','0.1260403'],'1.9528374',[(1,'1',-1,'0.2015179'),(2,'1',1,'0.6359591'),(3,'562341/1000000',-1,'0.4703801'),(3,'297831/500000',-1,'0.1019307'),(4,'561009/500000',-1,'0.4357495'),(4,'374059/250000',1,'0.4956361'),(4,'83940201/500000',1,'0.0149628')],'0.3680186')]
def base(t):return 25-Q(992,5*t)
def upper(t,cert,coupled):
    s=t-1;q=Q(s,t);ys,ell,rows,v=cert;y=list(map(Q,ys));ell,v=Q(ell),Q(v)
    assert ell>=0 and v>=0 and (coupled or not v)
    a=[-ell*h for h in HL[5]];b=[Q(0)]*5;c=[Q(0)]*5
    for i,l,sg,w in rows:
        l,w=Q(l),Q(w);assert 1<=i<=4 and l>0 and w>=0 and sg in (-1,1)
        a=[x-w*l*h for x,h in zip(a,HL[i])]
        b=[x-w*Z[i]/l*h for x,h in zip(b,HR[i])]
        c=[x+w*2*sg*h for x,h in zip(c,G[i])]
    a[0]+=v*Q(13,10);c[0]-=v
    target=[Q(0) if coupled else -Q(13,10)]+[Q(0)]*10+[Q(1)]+[Q(0)]*4
    R=[target[j]-x-y[0] for j,x in enumerate(a)]+[-x-y[1] for x in b]+[target[j+11]-x-y[2] for j,x in enumerate(c)]
    bounds=[(0,min(w,t)) for w in wl[:5]]+[(1,1)]+[(0,min(q*w,s*q)) for w in wr[:4]]+[(q,q)]+[(0,min(w,q*z,s)) for w,z in zip(wc,wd)]
    return y[0]*t+y[1]*Q(s*s,t)+y[2]*s-v*base(t)+sum(x*(hi if x>=0 else lo) for x,(lo,hi) in zip(R,bounds))
near_margins=[base(t)-min(upper(t,c,False) for c in near) for t in range(79,91)]
assert min(near_margins)>Q(32,1000)
print('PASS: t>=91, min exact gap',min(near_margins))
V=sorted(sum(1<<j for j in T) for T in combinations(range(12),7));sh=set();shadow=[0]
for a in V:
    sh.update(sum(1<<j for j in T) for T in combinations([i for i in range(12) if a>>i&1],4));shadow.append(len(sh))
N=1287;gaps=[]
for tau in range(1,91):
    J=496-tau;p=Q(J,N);u=max(Q(0),(66*p*p-10*p)/25)
    maxdeg=ceil(Q(5*J,13)+N*N*Q(10,39)*u/(5*J))
    for gamma in range(max(0,91-tau),J-maxdeg+1):
        if J>495+gamma-shadow[gamma]:continue
        for t in range(91,tau+gamma+1):
            hs=tau+gamma-t
            assert 91<=t<=99
            lower=base(t)+(A*gamma-min(gamma*hs,13*gamma,13*hs))/t
            gaps.append(lower-min(upper(t,c,True) for c in cover))
assert len(gaps)==165 and min(gaps)>Q(48,1000)
print('PASS: tau>=91, cases',len(gaps),'min exact gap',min(gaps))
# Allow size-15 component deficit 498 from the 735m+410tau envelope.
D=360360
v=[(Q(735*(496-I)+410*91+560*I-D-498*((496-I)//15))+Q(I*max(0,7*(I-165))*D,33*150150),I) for I in range(497)]
assert min(v)> (0,0)
print('PASS: relaxed size-15 envelope sufficient, margin',min(v))
