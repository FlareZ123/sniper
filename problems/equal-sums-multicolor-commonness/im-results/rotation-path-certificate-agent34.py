"""Exact rotation-path certificate on [3.962,3.972].
Python 3.10+ and SymPy (exact rational root isolation). All matrix checks
and breakpoints use rational arithmetic; no numerical tolerance.
"""
from fractions import Fraction as Q
from itertools import combinations,pairwise
from bisect import bisect_right
from math import gcd,comb
from functools import reduce
import sympy as sp

CUTS0=[(0,), (0,-2,2), (0,0,-6,2), (0,0,1), (0,0,2), (0,0,8,-2), (0,2)]
CUTS1=[(-2,-6,2),(-2,-4,2),(-2,-2,2),(-2,0,2),(-2,2),(-2,4),(-2,6),(-2,8),(0,),(0,-14,4),(0,-12,4),(0,-10,4),(0,-8,4),(0,-7,2),(0,-6,2),(0,-5,2),(0,-4,2),(0,-3,2),(0,-2,2),(0,-1,2),(0,0,-6,-6,2),(0,0,-6,2),(0,0,-2,1),(0,0,0,8,-2),(0,0,1),(0,0,2),(0,0,2,-8,2),(0,0,4,-1),(0,0,8,-2),(0,0,8,6,-2),(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8,-2),(0,10,-2),(0,12,-2),(0,14,-2),(2,),(2,-8,2),(2,-6,2),(2,-4,2),(2,-2,2),(2,2),(2,4),(2,6)]
# Endpoints in units 1/10000; weights in units 1/100000.
ROWS=[
(39620,39625,1,[1321039,1321928,1321043,1415636,1410014,1405677,1409903,1416889,1393554,1412265,1465256,1473428,1467333,1467333,1440887,1400103,1394825,1390226,1394018,1392136,1402653,1421382,1444066,1444066]),
(39625,39630,1,[1314850,1313635,1313846,1424515,1419479,1408467,1405655,1419573,1390453,1393792,1486878,1478989,1478989,1479697,1446584,1403154,1403644,1387153,1390642,1392585,1415347,1422138,1427564,1428105]),
(39630,39640,1,[1320857,1321302,1333845,1437112,1422058,1407224,1401875,1422108,1401680,1442682,1455755,1470902,1474986,1495735,1439525,1411917,1395176,1382198,1397930,1393190,1407045,1414009,1458956,1481833]),
(39640,39650,1,[1329514,1329514,1329514,1433558,1418059,1414002,1422165,1428077,1388076,1457515,1481821,1474050,1506044,1522807,1427212,1411941,1401908,1388523,1391330,1383364,1418844,1421249,1433791,1501512]),
(39650,39660,1,[1319103,1318226,1324557,1423159,1417902,1412064,1426233,1417605,1391536,1446302,1470273,1468967,1478888,1473519,1420319,1418813,1414374,1390360,1391859,1391859,1400023,1414204,1459036,1494252]),
(39660,39670,1,[1321069,1316255,1309852,1415369,1424681,1410866,1407467,1417135,1396731,1435811,1465441,1468356,1479365,1492136,1430025,1415593,1397936,1396808,1399493,1391966,1422173,1422173,1423577,1421490]),
(39670,39680,1,[1315952,1316304,1309947,1413978,1426042,1406839,1402882,1404365,1404957,1429597,1439896,1464251,1464930,1458883,1432003,1414941,1407199,1400754,1401489,1396226,1405967,1421342,1434478,1439314]),
(39680,39690,1,[1294807,1300839,1312325,1428030,1412886,1404170,1388891,1438153,1423394,1418017,1457593,1466676,1471549,1464887,1425748,1415200,1397767,1399240,1401631,1400011,1402887,1425612,1428521,1469657]),
(39690,39700,0,[1305536,1401557,1409984]),
(39700,39720,0,[1288925,1403412,1410545])
]

def trim(p):
 p=list(p)
 while len(p)>1 and p[-1]==0:p.pop()
 return tuple(p)
def sub(a,b):
 return trim(tuple((a[i] if i<len(a) else 0)-(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))))
def norm(a):
 a=trim(a)
 if not any(a):return a
 g=reduce(gcd,a);sgn=1 if a[-1]>0 else -1
 return tuple(v//g*sgn for v in a)
def ev(a,t):
 y=Q(0)
 for c in reversed(a):y=y*t+c
 return y
def bern(p,l,r):
 n=len(p)-1
 a=[sum(Q(p[j])*comb(j,i)*l**(j-i)*(r-l)**i for j in range(i,n+1)) for i in range(n+1)]
 return [sum(a[i]*Q(comb(k,i),comb(n,i)) for i in range(k+1)) for k in range(n+1)]

def interval_patterns(lo,hi,cut):
 K0=int(1/(4-lo));K1=int(1/(4-hi))
 ts={lo,hi}|{4-Q(1,k) for k in range(K0+1,K1+1) if lo<4-Q(1,k)<hi}
 allp=set();count=0
 for l,r in pairwise(sorted(ts)):
  K=int(1/(4-(l+r)/2));eps=(0,0,8,-2)
  lines={(0,),eps,(0,0,2-8*K,2*K)}
  for z in cut:
   for j in range(K+1):
    lines.add(sub(z,(0,0,8*j,-2*j)))
    for k in range(4):lines.add(sub((0,)+z,(0,0,2*k+8*j,-2*j)))
   for k in range(3):lines.add(sub((0,)+z,(0,0,2*k-6,2)))
  lines=[p for p in lines if max(bern(p,l,r))>=0 and min(bern(sub(p,eps),l,r))<=0]
  polys={norm(sub(a,b)) for a,b in combinations(lines,2)}
  polys.update(norm(sub(a,b)) for a,b in combinations(cut,2))
  t=sp.Symbol('t');roots=[]
  for p in polys:
   if len(p)<2:continue
   B=bern(p,l,r)
   if min(B)>=0 or max(B)<=0:continue
   P=sp.Poly.from_list(list(reversed(p)),t)
   for (a,b),m in P.intervals(eps=sp.Rational(1,10**13),inf=sp.Rational(l),sup=sp.Rational(r)):
    if a==b and Q(a) in (l,r):continue
    roots.append((Q(a),Q(b),p))
  roots.sort();groups=[]
  for a,b,p in roots:
   if groups and a<=groups[-1][1]:groups[-1][1]=max(b,groups[-1][1]);groups[-1][2].append(p)
   else:groups.append([a,b,[p]])
  for a,b,ps in groups:
   pp=[sp.Poly.from_list(list(reversed(p)),t) for p in ps];a,b=sp.Rational(a),sp.Rational(b);g=pp[0]
   for p in pp[1:]:g=sp.gcd(g,p)
   assert g.degree()>0 and g.count_roots(a,b)==1 and all(p.count_roots(a,b)==1 for p in pp)
  bounds=[(l,l)]+[(a,b) for a,b,p in groups]+[(r,r)]
  count+=len(bounds)-1
  for (a,b),(c,d) in pairwise(bounds):
   assert b<c
   t=(b+c)/2;eps0=4-t;N=len(cut)-1
   cp=sorted({ev(p,t)/(2*t*t) for p in cut})
   assert len(cp)==N+1 and cp[0]==0 and cp[-1]==1 and all(cp[i]+cp[N-i]==1 for i in range(N+1))
   yy=sorted({ev(p,t)/(2*t*t) for p in lines if 0<=ev(p,t)/(2*t*t)<=eps0});a0=1-K*eps0
   assert yy[0]==0 and yy[-1]==eps0 and a0 in yy
   def idx(x):
    i=bisect_right(cp,x)-1;assert 0<=i<N;return min(i,N-1-i)
   for y0,y1 in pairwise(yy):
    y=(y0+y1)/2;n=K+(y<a0);ss=[y+j*eps0 for j in range(n)]
    v=tuple(idx(s) for s in ss)
    ls=tuple(tuple(idx((s+k)/t) for k in range(4)) for s in ss[:-1])
    last=tuple(idx((ss[-1]+k)/t) for k in range(3))
    prev=tuple(idx((y+1-eps0+k)/t) for k in range(3))
    allp.add((v,ls,last,prev))
 return sorted(allp),count

def det(d):
 a,b=Q(1),d[0];assert b>0
 for c in d[1:]:a,b=b,c*b-a;assert b>0
 return b
def inverse_end(l,L,p):
 d=[2+(2-L[i])/l**3 for i in p];den=det(d)
 return 4*det(d[1:])/den,4/den,4*det(d[:-1])/den

def verify(l,r,L,pats):
 assert min(L)>2
 keys=set()
 for v,ls,last,prev in pats:keys.update(ls);keys.add(last);keys.add(prev)
 inv={p:inverse_end(l,L,p) for p in keys}
 mean=8*(r*r+6*r-1)/(r-2)**2
 minp=None
 for v,ls,last,prev in pats:
  n=len(v);d=[L[i] for i in v];b=[Q(0)]*n;z=n*mean;off=[]
  for j,p in enumerate(ls):
   a,e,c=inv[p];d[j]-=a;d[j+1]-=c;off.append(-e);b[j]-=a-e;b[j+1]-=e-c;z-=a-2*e+c
  a,e,c=inv[last];v0=a+e;d[-1]-=v0;b[-1]-=v0;z-=v0
  a,e,c=inv[prev];v0=c+e;d[0]-=v0;b[0]+=v0;z-=v0
  for j in range(n):
   p=d[j];assert p>0
   if j+1<n:
    d[j+1]-=off[j]**2/p;b[j+1]-=off[j]*b[j]/p
   z-=b[j]**2/p
   minp=p if minp is None else min(minp,p)
  assert z>0;minp=min(minp,z)
 assert minp>Q(14,1000)
 return len(keys),len(pats)

if __name__=='__main__':
 last=39620;total=0;cells=0
 for a,b,dep,W in ROWS:
  assert a==last;last=b
  l,r=Q(a,10000),Q(b,10000);cut=CUTS1 if dep else CUTS0
  assert len(cut)==2*len(W)+1
  pats,n=interval_patterns(l,r,cut)
  c,p=verify(l,r,[Q(v,10**5) for v in W],pats)
  total+=p;cells+=n
  print('PASS',l,r,c,p,n,flush=True)
 assert last==39720 and total==3319 and cells==963
 print('PASS',total,'rotation-path matrices;',cells,'parameter cells')
