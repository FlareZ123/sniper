#!/usr/bin/env python3
"""Independent exact planar-geometry checker for Liu C4 Problem 6.1.
No author or A-review code imported. Rational convex hulls and full vertical
arrangement sweeps, including lower-dimensional polytopes and boundary atoms.
"""
from fractions import Fraction as F
from itertools import combinations
from collections import deque, Counter
from heapq import heappop, heappush

def w(s): return sum(1 << (int(c)-1) for c in s)
B=frozenset(map(w,['2345','123','134','145','13','14','23','34','45','3','4','']))
O=list(map(w,['1','2','12','24','234','5','15','25','35','235','245','345']))
FACETS=frozenset(map(w,['2345','123','134','145']))
DELTA=frozenset(s for s in range(32) if any(s&f==s for f in FACETS))
assert DELTA==B|set(O) and len(DELTA)==24

def code(mask):return B|{o for i,o in enumerate(O) if mask>>i&1}
def mask(C):return sum(1<<i for i,o in enumerate(O) if o in C)
def reflect_word(s):return (s&1)|((s&2)<<3)|((s&4)<<1)|((s&8)>>1)|((s&16)>>3)
def reflect(C):return frozenset(map(reflect_word,C))
def negative_left(C):
 return w('2') not in C and any(all(w(s) in C for s in yes) and all(w(s) not in C for s in no) for yes,no in [(['24','25'],['235','245']),(['24','235'],['245']),(['12','24'],['245']),(['12','25'],['235','245'])])
def negative(C):
 if any(w(s) in C for s in ['1','234','345']):return False
 return (w('25') in C and all(w(s) not in C for s in ['2','5','235','245'])) or negative_left(C) or negative_left(reflect(C))

def xy(a,b):return F(a),F(b)
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def det(a,b):return a[0]*b[1]-a[1]*b[0]
def turn(a,b,c):return det(sub(b,a),sub(c,a))
def hull(points):
 p=sorted(set(points))
 if len(p)<2:return p
 def chain(seq):
  out=[]
  for x in seq:
   while len(out)>=2 and turn(out[-2],out[-1],x)<=0:out.pop()
   out.append(x)
  return out
 return chain(p)[:-1]+chain(p[::-1])[:-1]
def edges(p):return [] if len(p)<2 else [(p[0],p[1])] if len(p)==2 else list(zip(p,p[1:]+p[:1]))
def hrep(ineq):
 # a*x+b*y<=c; input bounded and nonempty. Every extreme point is intersection of two independent boundary lines.
 pts=[]
 for (a,b,c),(d,e,f) in combinations(ineq,2):
  D=a*e-b*d
  if D:
   p=(F(c*e-b*f,D),F(a*f-c*d,D))
   if all(g*p[0]+h*p[1]<=j for g,h,j in ineq):pts.append(p)
 ans=hull(pts);assert ans,ineq
 return ans

def interval(p,x):
 yy=[a[1] for a in p if a[0]==x]
 for a,b in edges(p):
  if a[0]!=b[0] and min(a[0],b[0])<=x<=max(a[0],b[0]):
   yy.append(a[1]+(b[1]-a[1])*(x-a[0])/(b[0]-a[0]))
 return (min(yy),max(yy)) if yy else None

def arrangement(polys):
 # All x coordinates at polygon vertices or edge crossings; in each open strip,
 # vertical order of boundary segments is constant, and every vertical atom is sampled.
 critical={p[0] for poly in polys for p in poly}
 E=[e for poly in polys for e in edges(poly)]
 for (a,b),(c,d) in combinations(E,2):
  r=sub(b,a);s=sub(d,c);D=det(r,s)
  if D:
   t=det(sub(c,a),s)/D;v=det(sub(c,a),r)/D
   if 0<=t<=1 and 0<=v<=1:critical.add(a[0]+t*r[0])
 # Parallel overlaps require no extra x: endpoints of overlapping intervals are vertex coordinates.
 X=sorted(critical);xs=[(x,False) for x in X]+[((a+b)/2,True) for a,b in zip(X,X[1:])]
 seen={0};interior={0};positions=0
 for x,openx in xs:
  intervals=[interval(p,x) for p in polys]
  Y=sorted({y for I in intervals if I is not None for y in I})
  for y,openy in [(y,False) for y in Y]+[((a+b)/2,True) for a,b in zip(Y,Y[1:])]:
   word=sum(1<<i for i,I in enumerate(intervals) if I is not None and I[0]<=y<=I[1])
   seen.add(word);positions+=1
   if openx and openy:interior.add(word)
 return frozenset(seen),frozenset(interior),positions

def box(l,r,b,t):return [(-1,0,-l),(1,0,r),(0,-1,-b),(0,1,t)]
def easy_seed():
 common=box(-3,3,0,3)
 fields=[[(0,-1,F(-11,5)),(0,1,F(14,5))],[(1,0,0),(1,1,1)],[(1,0,0)],[(-1,0,1)],[(-1,1,1)]]
 C,I,N=arrangement([hrep(common+f) for f in fields]);assert C==B|{w('234')} and FACETS<=I
 return N

def cross_polys(C):
 # Construct vertex sets, then take convex hulls. Check the actual result, not a
 # predicted sweep word formula. The two cross fields are present as prescribed.
 points=[[] for _ in range(5)]
 points[0]=[xy(-1,3),xy(-1,4),xy(1,3),xy(1,4)]
 postponed=set()
 if w('24') in C and w('245') not in C:postponed.add(w('24'))
 if w('35') in C and w('235') not in C:postponed.add(w('35'))
 Cp=C-postponed
 # Each side: (sign, main, companion, opposite cross, cross triple, main singleton, cross-companion pair, optional cap).
 for sign,main,comp,cross,triple,sg,cp,cap in [(-1,2,3,5,'235','2','35','12'),(1,5,4,2,'245','5','24','15')]:
  active=[main,comp]+([cross] if w(triple) in Cp else [])
  wanted=[w(sg)] if w(sg) in Cp else []
  if cross in active:
   if w(cp) in Cp:wanted.append(w(cp))
   if w('25') in Cp:wanted.append(w('25'))
  # At most three isolated depressed nodes, mesh 8 intervals.
  h=F(1,32);delta=h*h/8
  assert len(wanted)<=3
  marked={2*i+1:v for i,v in enumerate(wanted)}
  for neuron in active:
   for i in range(9):
    t=i*h;y=t+t*t-(delta if marked.get(i,0)&(1<<(neuron-1)) else 0)
    points[neuron-1].append((sign*t,y))
   if neuron==main:
    points[neuron-1]+=[xy(0,2),xy(sign,4),xy(sign,3)]
   elif neuron==comp:
    points[neuron-1]+=[xy(0,5),xy(sign,5),xy(sign,3)]
   else:points[neuron-1]+=[xy(0,2),(sign*F(1,4),F(3,2))]
  if w(cap) in Cp:
   apex=(sign*F(17,16),F(7,2));points[0].append(apex);points[main-1].append(apex)
 return [hull(p) for p in points],Cp,postponed

R=[xy(4,0),xy(4,2),xy(4,4),xy(2,4),xy(0,4),xy(-2,4),xy(-4,4),xy(-4,2),xy(-4,0),xy(-4,-2),xy(-4,-4),xy(-2,-4),xy(0,-4),xy(2,-4),xy(4,-4),xy(4,-2)]
assert all(R[(i+8)%16]==(-a,-b) for i,(a,b) in enumerate(R))
def cone(a,b=None,ray=False,line=False):
 x,y=a
 if line or ray:
  return [(y,-x,0),(-y,x,0)]+([(-x,-y,0)] if ray else [])
 u,v=b;return [(y,-x,0),(-v,u,0)]
def cell_direction(c):
 a=R[c//2]
 if c%2==0:return a
 b=R[(c//2+1)%16];return a[0]+b[0],a[1]+b[1]
SEEDS=[(0,(0,0),(0,1),(1,1),(2,0),0,4,0),(4,(0,1),(0,2),(2,1),(3,0),0,6,4),(8,(0,-1),(0,1),(1,7),(2,0),0,4,0),(68,(0,1),(0,2),(2,2),(3,1),0,7,68),(72,(0,-1),(0,1),(1,7),(2,1),0,5,64),(130,(8,8),(0,1),(1,1),(2,-1),0,4,0),(134,(8,8),(0,1),(1,1),(2,-1),21,4,0),(264,(1,-1),(0,2),(2,7),(0,-1),1,16,0)]
def seed_polys(shapes,start,end):
 a=cell_direction(start);b=cell_direction(end);assert det(a,b)>0
 f=next((x,y) for x in range(-8,9) for y in range(-8,9) if x*a[0]+y*a[1]>0 and x*b[0]+y*b[1]>0)
 U=hrep(cone(a,b)+[(-f[0],-f[1],-1),(f[0],f[1],2)])
 L=max(abs(t) for p in U for t in p)+1
 bounds=box(-L,L,-L,L);polys=[U]
 for s,l in shapes:
  a=R[s];b=R[(s+l)%16]
  polys.append(hrep(bounds+cone(a,b,ray=l==0,line=l==-1)))
 return polys

def operations(C,A):
 P=C|frozenset(x&A for x in C)
 return P,P|{A}

def main():
 counts=Counter();N=easy_seed();sweeps=1
 positive=set();residual=set();negative_codes=set()
 for m in range(4096):
  C=code(m)
  if negative(C):negative_codes.add(C)
  if any(w(s) in C for s in ['1','234','345']):
   assert not negative(C);positive.add(C);counts['easy']+=1;continue
  if w('235') in C or w('245') in C:
   neg=(w('24') in C and w('245') not in C and w('2') not in C) or (w('35') in C and w('235') not in C and w('5') not in C)
   assert neg==negative(C)
   if neg:counts['cross negative']+=1;continue
   polys,Cp,postponed=cross_polys(C);got,I,n=arrangement(polys);N+=n;sweeps+=1
   assert got==Cp,(m,sorted(got-Cp),sorted(Cp-got))
   for A in postponed:got=operations(got,A)[0]
   assert got==C
   positive.add(C);counts['cross positive']+=1
  else:residual.add(C)
 # Dijkstra-style minimum dimension among the eight seed constructions, reflection,
 # and unit-cost product/apex closure. The initial local lifts also cost one each.
 dist={};queue=[]
 for m,s2,s3,s4,s5,s,e,lift in SEEDS:
  got,I,n=arrangement(seed_polys([s2,s3,s4,s5],s,e));N+=n;sweeps+=1
  expected=code(m);assert got==expected-{O[i] for i in range(12) if lift>>i&1},(m,got,expected)
  for i,facet in [(2,w('123')),(6,w('145'))]:
   if lift>>i&1:assert facet in I;got=got|{O[i]}
  assert got==expected
  for C in [got,reflect(got)]:
   d=2+lift.bit_count();key=mask(C)
   if d<dist.get(C,100):dist[C]=d;heappush(queue,(d,key))
 while queue:
  d,m=heappop(queue);C=code(m)
  if dist[C]!=d:continue
  for A in range(32):
   for D in operations(C,A):
    if D in residual and d+1<dist.get(D,100):dist[D]=d+1;heappush(queue,(d+1,mask(D)))
 want=residual-negative_codes;assert set(dist)==want,(len(dist),len(want))
 positive|=set(dist);counts['residual positive']=len(dist);counts['residual negative']=len(residual&negative_codes)
 assert len(positive)==3977 and len(negative_codes)==119 and not positive&negative_codes
 assert counts=={'easy':3584,'cross positive':320,'cross negative':64,'residual positive':73,'residual negative':55}
 print('PASS',dict(counts),'; planar sweeps',sweeps,'exact vertical positions',N)
 print('Residual certified embedding-dimension upper bound distribution:',sorted(Counter(dist.values()).items()))
if __name__=='__main__':main()
