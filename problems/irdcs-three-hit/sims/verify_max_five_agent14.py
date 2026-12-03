#!/usr/bin/env python3
"""Exact certificate: no IRDCS with every hit count in {3,4,5}. Stdlib."""
from fractions import Fraction as Q
from itertools import pairwise
from functools import lru_cache

Y_HALF=(-10,6,16,25,31,32,25,12,-10,-20,-26)
Y=Y_HALF+Y_HALF[-2::-1]
D=len(Y)-1
W=[(Q(i,D),Q(i+1,D),Q(D*(Y[i+1]-Y[i])),Q(Y[i]-i*(Y[i+1]-Y[i]))) for i in range(D)]
# (left, right, slope, intercept), right-continuous at internal boundaries.
F=[(Q(l),Q(r),Q(m),Q(b)) for l,r,m,b in [
 ('0','1/6',0,0),('1/6','17/100',400,-6),('17/100','7/40',100,45),
 ('7/40','11/60',-140,87),('11/60','1/5',-320,120),('1/5','13/60',-400,136),
 ('13/60','161/740',-760,214),('161/740','9/40',-20,53),('9/40','1/4',-220,98),
 ('1/4','4/15',-100,68),('4/15','11/40',-160,84),('11/40','3/10',-120,73),
 ('3/10','13/40',-160,85),('13/40','3/8',-200,98),('3/8','2/5',-480,203),
 ('2/5','17/40',-440,187),('17/40','1',0,0)]]

def value(pieces,x):
 assert 0<=x<=1
 for l,r,m,b in pieces:
  if l<=x<r or x==r==1:return m*x+b
 raise AssertionError(x)

def feasible(A,B,k):
 # 0<=a<=t, a+(k-1)t<=1, a+k*t>=1; a=A+B*t.
 lo,hi=Q(0),Q(1)
 for c,s in [(A,B),(-A,1-B),(1-A,1-k-B),(A-1,B+k)]:
  if s>0:lo=max(lo,-c/s)
  elif s<0:hi=min(hi,-c/s)
  elif c<0:return None
  if lo>hi:return None
 return lo,hi

def verify_envelope():
 assert F[0][0]==0 and F[-1][1]==1
 assert all(p[1]==q[0] for p,q in pairwise(F))
 assert all(m*l+b>=0 and m*r+b>=0 for l,r,m,b in F)
 knots=[Q(i,D) for i in range(D+1)]
 fs={l for l,r,m,b in F}|{Q(1)}
 tests=0;lines=0
 for k in (3,4,5):
  # At fixed t, each linear-in-a piece maximizes at its endpoints.
  cand={(Q(0),0),(Q(0),1),(Q(1),-k),(Q(1),1-k)}|{(u,-j) for u in knots for j in range(k)}
  for A,B in sorted(cand):
   I=feasible(A,B,k)
   if I is None:continue
   lines+=1;lo,hi=I
   breaks={lo,hi}|{u for u in fs if lo<u<hi}
   for j in range(k):
    s=B+j
    if s:
     for u in knots:
      t=(u-A)/s
      if lo<t<hi:breaks.add(t)
   def row(t):return sum(value(W,A+(B+j)*t) for j in range(k))
   breaks=sorted(breaks)
   for t in breaks:
    assert row(t)<=value(F,t),(k,A,B,t)
    tests+=1
   for l,r in pairwise(breaks):
    mid=(l+r)/2
    _,_,m,b=next(p for p in F if p[0]<=mid<p[1])
    assert row(l)<=m*l+b and row(r)<=m*r+b,(k,A,B,l,r)
    tests+=2
 print('envelope',lines,'feasible lines;',tests,'exact endpoint checks')

def integ(pieces):return sum((r-l)*(m*(r+l)/2+b) for l,r,m,b in pieces)
def tv(pieces):return sum(abs(p[2]-q[2]) for p,q in pairwise(pieces))

def bound():
 gap=integ(W)-integ(F)
 assert integ(W)==Q(99,10) and gap==Q(82877,133200)>0
 jumps=[(q[0],value(F,q[0])-(p[2]*q[0]+p[3])) for p,q in pairwise(F)]
 assert [(x,j) for x,j in jumps if j]==[(Q(1,6),Q(182,3))]
 assert tv(F)==3560 and tv(W)==2400
 C=Q(182,6)+Y[0] # half jump plus half sum of W's endpoints
 V=Q(tv(F)+tv(W),8)
 assert C==Q(61,3) and V==745
 assert 55*gap>C+V/55
 print('exact gap',gap,'large-length threshold n>=54')
 return gap,C,V

def exact_cover(n):
 rows=[];byp=[[] for _ in range(n)]
 for d in range(2,(n-1)//2+1):
  for a in range(1,d+1):
   R=list(range(a,n+1,d))
   if 3<=len(R)<=5:
    mask=sum(1<<(x-1) for x in R);i=len(rows);rows.append((mask,1<<d))
    for x in R:byp[x-1].append(i)
 nodes=0
 @lru_cache(None)
 def f(uncovered,used):
  nonlocal nodes
  nodes+=1
  if not uncovered:return True
  cand=min(([i for i in byp[x] if not rows[i][1]&used and rows[i][0]&uncovered==rows[i][0]] for x in range(n) if uncovered>>x&1),key=len)
  return any(f(uncovered^rows[i][0],used|rows[i][1]) for i in cand)
 assert not f((1<<n)-1,0),n
 return nodes

def finite():
 exceptions=[]
 for n in range(1,54):
  w=[Q(0)]+[value(W,Q(x,n+1)) for x in range(1,n+1)]
  cap=sum(max([Q(0)]+[sum(w[x] for x in range(a,n+1,d)) for a in range(1,d+1) if 3<=(n-a)//d+1<=5]) for d in range(2,(n-1)//2+1))
  if cap>=sum(w):exceptions.append((n,exact_cover(n)))
 assert [n for n,_ in exceptions]==[1,9,10,11,17,23,29]
 print('finite n=1..53: 46 exact capacity contradictions; 7 exact-cover exclusions',exceptions,'total nodes',sum(v for n,v in exceptions))

if __name__=='__main__':
 verify_envelope();bound();finite();print('PASS: no {3,4,5}-hit IRDCS at any length')
