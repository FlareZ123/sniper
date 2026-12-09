#!/usr/bin/env python3
from fractions import Fraction as Q
from math import comb,ceil
from itertools import combinations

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
# Nonnegative mixed PSD row weights; residual bounded exactly.
certs=[
(['0.012527','-0.001759','0.188692'],'1.536328',[(1,'1.1',-1,'0.124612'),(2,'1.1',1,'0.228382'),(3,'1.3',-1,'0.551118'),(4,'2',1,'0.500714'),(4,'5',-1,'0.156506'),(4,'11',1,'0.008797')]),
(['0.007667','-0.008659','0.196948'],'1.521979',[(1,'1.1',-1,'0.103913'),(2,'1',1,'0.256399'),(3,'1.3',-1,'0.562471'),(4,'0.2',1,'0.041485'),(4,'2.1',1,'0.191824'),(4,'17',1,'0.078202')]),
(['0.007885','-0.018623','0.087393'],'2.635324',[(1,'1.1',-1,'0.157735'),(2,'1',1,'0.452534'),(3,'0.2',1,'0.015440'),(3,'0.5',-1,'0.314237'),(3,'10',-1,'0.113052'),(4,'0.2',1,'0.100707'),(4,'16',1,'0.064063'),(4,'20',-1,'0.091436')])]

def upper(t,cert):
    s=t-1;q=Q(s,t);ys,ell,rows=cert;y=list(map(Q,ys));ell=Q(ell)
    a=[-ell*h for h in HL[5]];b=[Q(0)]*5;c=[Q(0)]*5
    assert ell>=0
    for i,lam,sgn,v in rows:
        lam,v=Q(lam),Q(v);assert lam>0 and v>=0 and sgn in (-1,1)
        a=[x-v*lam*h for x,h in zip(a,HL[i])]
        b=[x-v*Z[i]/lam*h for x,h in zip(b,HR[i])]
        c=[x+v*2*sgn*h for x,h in zip(c,G[i])]
    R=[-x-y[0] for x in a]+[-x-y[1] for x in b]+[Q(j==0)-x-y[2] for j,x in enumerate(c)]
    bounds=[(0,min(w,t)) for w in wl[:5]]+[(1,1)]+[(0,min(q*w,s*q)) for w in wr[:4]]+[(q,q)]+[(0,min(w,q*v,s)) for w,v in zip(wc,wd)]
    return y[0]*t+y[1]*Q(s*s,t)+y[2]*s+sum(x*(hi if x>=0 else lo) for x,(lo,hi) in zip(R,bounds))
rs=[(r,s) for r in range(17) for s in range(17-r) if r+s and (r+s<=14 or r*s+r*r//4>(56*(r+s)-792)//2)]
assert all(r*s<=13*r and r*s<=Q(52,5)*r+Q(2,5)*s for r,s in rs)
margin=[max(Q(22),25-Q(992,5*t))-min(upper(t,c) for c in certs) for t in range(23,79)]
assert min(margin)>0,(min(margin),margin.index(min(margin))+23)
print('mixed slice minimum margin',min(margin),'t',margin.index(min(margin))+23)
# Independent-family diversity: spectrum and Kruskal-Katona shadow.
V=sorted(sum(1<<j for j in T) for T in combinations(range(12),7));sh=set();B=[0]
for a in V:
    sh.update(sum(1<<j for j in T) for T in combinations([i for i in range(12) if a>>i&1],4));B.append(len(sh))
N=1287
for tau in range(1,71):
    J=496-tau;p=Q(J,N);u=max(Q(0),(66*p*p-10*p)/25)
    D=ceil(Q(5*J,13)+N*N*Q(10,39)*u/(5*J))
    assert all(J>495+g-B[g] for g in range(max(0,79-tau),J-D+1))
print('PASS: vertex cover >=71')
# Forest costs via colex star degree profile and chain-graph Euler formula.
colex=sorted(sum(1<<j for j in T) for T in combinations(range(8),3));s=[None]
for d in range(1,16):
    p=Q(0)
    for r in range(5,9):
        shadow=sum(any(x&a==x for a in colex[:d]) for x in (sum(1<<j for j in T) for T in combinations(range(8),8-r)))
        p+=2*Q(C(12-r,4),N)*Q(shadow,C(8,r))
    s.append(N*p)
def parts(total,mx=None):
    if total==0:yield ()
    else:
        for x in range(min(total,mx or total),0,-1):
            for rest in parts(total-x,x):yield (x,)+rest
a,b=Q(127,49),Q(95,56);checked=0
for m in range(2,15):
    for p in parts(m-2):
        L=m-len(p);tau=1 if m==2 else min(m//2,m-L)
        cost=L*s[1]+sum(s[x+1] for x in p)-(m-1)*s[1]
        assert cost>=a*m+b*tau
        checked+=1
margins=[a*(496-I)+b*71+2*I+Q(N*I,150150)*max(Q(0),Q(7*(I-165),33))-N for I in range(496)]
assert min(margins)==Q(41541,4312) and margins.index(min(margins))==245
print('PASS:',checked,'tree degree partitions; forest packing scaled margin',min(margins))
