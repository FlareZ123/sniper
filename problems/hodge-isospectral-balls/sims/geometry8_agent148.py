"""Exact witnesses and assertions for the eight-vertex Hodge census.
No external libraries. Every coordinate/determinant is integral.
"""
from collections import Counter
from itertools import combinations as C
import json,sys
from hodge8_agent148 import matrices,traces

def facets(s):return tuple(tuple(map(int,t)) for t in s.split())
def key(ts):return frozenset(tuple(t) for t in ts)
def groupkey(gs):return frozenset(frozenset(key(ts) for ts in g) for g in gs)

W=[
 (facets('2346 0156 0157 2457 3457 2467 3467 1567 3567'),[(-2,4,1),(-2,4,0),(2,-1,-4),(5,0,-1),(4,-1,-2),(4,-2,0),(3,4,-1),(-2,3,-2)]),
 (facets('2456 3456 2347 0157 0167 2467 3467 1567 3567'),[(1,-4,0),(0,-4,1),(-4,2,1),(-1,0,-4),(-4,2,-1),(-3,-1,-3),(-1,-3,3),(3,-3,-2)]),
 (facets('2345 2457 3457 0167 2467 3467 1567 3567'),[(0,-4,1),(1,-4,0),(-4,2,1),(-1,0,-4),(-4,2,-1),(3,-3,-2),(-3,-1,-3),(-1,-3,3)]),
 (facets('2356 2457 3457 0167 1467 3467 2567 3567'),[(-2,4,0),(-2,4,1),(2,-1,-4),(5,0,-1),(4,-2,0),(4,-1,-2),(3,4,-1),(-2,3,-2)]),
 (facets('0347 1357 2457 3457 1367 0467 2467 1567 2567'),[(1,-9,-12),(-2,10,11),(13,-6,3),(-10,11,2),(3,-9,-11),(11,3,9),(-6,0,13),(-13,2,-5)]),
 (facets('1357 2457 3457 0367 1367 0467 2467 1567 2567'),[(1,4,-2),(0,2,4),(-4,-2,-2),(1,3,3),(-1,4,-3),(-4,1,2),(-3,-4,-1),(0,4,-2)])]
S7=(facets('1234 0135 1345 0246 2346 0156 0256 2356 1456 3456'),facets('0135 1235 0345 0246 1246 0346 1256 2356 1456 3456'))

def boundary(ts):return {f for f,c in Counter(y for t in ts for y in C(t,3)).items() if c==1}
def degree_signature(bd):return sorted(Counter(v for e in {e for f in bd for e in C(f,2)} for v in e).values())
def det(pts,t):
 a,b,c,d=[pts[v] for v in t];a,b,c=[tuple(q[i]-d[i] for i in range(3)) for q in (a,b,c)]
 return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])

def convex(ts,p):
 assert len(set(p))==8
 D={t:det(p,t) for t in C(range(8),4)};assert all(D.values())
 h=set()
 for f in C(range(8),3):
  vals=[det(p,(*f,v)) for v in range(8) if v not in f]
  if min(vals)>0 or max(vals)<0:h.add(f)
 assert h==boundary(ts) and len(h)==12 and set().union(*map(set,h))==set(range(8))
 circuits=[]
 for U in C(range(8),5):
  z=[(-1)**i*D[U[:i]+U[i+1:]] for i in range(5)]
  assert all(z) and min(z)<0<max(z)
  circuits.append((frozenset(v for v,x in zip(U,z) if x>0),frozenset(v for v,x in zip(U,z) if x<0)))
 for A,B in C(map(frozenset,ts),2):
  assert not any((p<=A and q<=B) or (q<=A and p<=B) for p,q in circuits)
 vol=sum(abs(det(p,(*f,0))) for f in h if 0 not in f)
 assert vol==sum(abs(D[t]) for t in ts)
 return vol,min(map(abs,D.values()))

def graded(ts):
 f,G=matrices(ts);return f,tuple(traces(g,len(g)) for g in G)

def same_points():
 p=[(0,0),(30,0),(0,30),(9,11),(19,9),(16,11),(1,20)]
 def area(a,b,c):
  a,b,c=[p[v] for v in (a,b,c)];return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
 specs=[((1,2,0,4,5,3,6),(0,1,2),[( (0,1,2),3),((1,2,3),5),((1,3,5),4),((1,2,5),6)],'013 023 126 134 145 156 235 256 345'),
        ((1,4,0,2,5,6,3),(0,2,3),[( (0,2,3),1),((1,2,3),5),((1,3,5),4),((1,2,5),6)],'012 013 126 134 145 156 235 256 345')]
 disks=[]
 for m,outer,ops,s in specs:
  F={tuple(sorted(outer))}
  for (a,b,c),v in ops:
   assert tuple(sorted((a,b,c))) in F
   x,y,z,q=[m[i] for i in (a,b,c,v)]
   ar=area(x,y,z);subs=[area(q,y,z),area(x,q,z),area(x,y,q)]
   assert sum(subs)==ar and all(t*ar>0 for t in subs)
   F.remove(tuple(sorted((a,b,c))))
   F.update(tuple(sorted((*e,v))) for e in C((a,b,c),2))
  assert F==key(facets(s))
  T=sorted(tuple(sorted(m[v] for v in t)) for t in F);disks.append(T)
  cnt=Counter(e for t in T for e in C(t,2));bd={e for e,c in cnt.items() if c==1};assert bd=={(0,1),(0,2),(1,2)}
  dg=Counter(v for e in cnt for v in e);assert sorted(dg.values())==[3,3,3,5,5,5,6]
 # In disk 0 the degree-six vertex lies on the boundary; in disk 1 it does not.
 def deg6(T):return next(v for v,d in Counter(v for e in {e for t in T for e in C(t,2)} for v in e).items() if d==6)
 assert deg6(disks[0])<3<=deg6(disks[1])
 # Suspend both using apices (10,10,+/-30). Boundary is identical triangular bipyramid.
 K=[sorted(tuple(sorted((*t,a))) for t in T for a in (7,8)) for T in disks]
 assert boundary(K[0])==boundary(K[1])=={tuple(sorted((*e,a))) for e in C(range(3),2) for a in (7,8)}
 f,g=graded(K[0]);assert f==(9,29,39,18) and graded(K[1])==(f,g)
 print('same nine points: exact stellar subdivisions, common boundary, and complete signed Gram spectra PASS')
 print('planar disks',*disks,sep='\n')

def main(prefix):
 g=json.load(open(prefix+'.graded.json'));u=json.load(open(prefix+'.combined.json'))
 expected=[[W[i][0],W[i+1][0]] for i in (0,2,4)]
 assert groupkey(g)==groupkey(expected)
 assert groupkey(u)==groupkey(expected+[S7])
 for i in (0,2,4):
  A,B=W[i][0],W[i+1][0]
  assert graded(A)==graded(B)
  sa,sb=degree_signature(boundary(A)),degree_signature(boundary(B));assert sa!=sb
  print('pair',i//2+1,'boundary degree signatures',sa,sb)
 for i,(ts,p) in enumerate(W):print('strict convex witness',i+1,'volume*6, min |det|',convex(ts,p))
 same_points()
 print('PASS: exactly three graded pairs through 8 vertices, four combined; all six graded members strictly convex; common-boundary convex vertex minimum 9')
if __name__=='__main__':main(sys.argv[1])
