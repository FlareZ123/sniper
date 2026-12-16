#!/usr/bin/env python3
# Exact rational finite certificate: square-box orthogonal rep-4, three anchors.
# No dimension, area, vertex or lattice bound. Standard library only.
from fractions import Fraction as Q
from itertools import product
from functools import reduce
from math import gcd
# B,R,T,L CCW. orientation (r,e) maps s -> r+e*s mod4
D=list(product(range(4),[1,-1]))
A=[[(0,0),(3,1)],[(0,1),(1,0)],[(2,1),(3,0)]]

def subst(ori):
 p=[[None,None] for _ in range(4)]
 for a,(r,e) in zip(A,ori):
  for t,b in a:p[t][b]=((e*(t-r))%4,e==-1)
 return p

def endpoint(p,s,b):
 seen=set()
 while (s,b) not in seen:
  seen.add((s,b)); q=p[s][b]
  if q is None:return 0
  s,rev=q;b^=rev
 return 1

def positive(p):
 # maximal closed full set
 full=set(range(4))
 while True:
  nxt={s for s in full if all(q is not None and q[0] in full for q in p[s])}
  if nxt==full:break
  full=nxt
 live=full.copy()
 while True:
  nxt=live|{s for s in range(4) if any(q is not None and q[0] in live for q in p[s])}
  if nxt==live:break
  live=nxt
 return len(live)==4

def components(p):
 # c=M c - m; shift c=1+x, x>=0. A nonnegative solution of
 # Ax=b has one with linearly independent positive-support columns.
 M=[[sum(q is not None and q[0]==t for q in p[s])-(s==t) for t in range(4)] for s in range(4)]
 m=[]
 for cs in p:
  m.append(int(cs[0] is not None and cs[1] is not None and endpoint(p,cs[0][0],1^cs[0][1]) and endpoint(p,cs[1][0],0^cs[1][1])))
 rhs=[m[s]-sum(M[s]) for s in range(4)]
 for mask in range(16):
  supp=[i for i in range(4) if mask>>i&1]; k=len(supp)
  B=[[Q(M[s][i]) for i in supp]+[Q(rhs[s])] for s in range(4)]
  r=0
  for j in range(k):
   cand=next((i for i in range(r,4) if B[i][j]),None)
   if cand is None:break
   B[r],B[cand]=B[cand],B[r];q=B[r][j];B[r]=[x/q for x in B[r]]
   for i in range(4):
    if i!=r:
     q=B[i][j]; B[i]=[x-q*y for x,y in zip(B[i],B[r])]
   r+=1
  if r==k and all(B[i][-1]==0 for i in range(k,4)) and all(B[i][-1]>=0 for i in range(k)):return True
 return False

def cases():
 n=0
 for ori in product(D,repeat=3):
  p=subst(ori)
  if not positive(p):continue
  n+=1
  ep=[[endpoint(p,s,b) for b in range(2)] for s in range(4)]
  if any(ep[s][1]!=ep[(s+1)%4][0] for s in range(4)):continue
  if sum(a[0] for a in ep)==0:continue
  if not components(p):continue
  assert all(q is not None and q[0] in (0,3) for s in (0,3) for q in p[s]),(ori,p)
  # B,L full, singleton R,T get profile by recursion
  def prof(s):
   if s in (0,3):return (Q(0),Q(1))
   b=next(b for b in range(2) if p[s][b] is not None)
   z,rv=p[s][b]; a,c=prof(z)
   if rv:a,c=1-c,1-a
   return (Q(b+a,2),Q(b+c,2))
  yield ori,[prof(s) for s in range(4)]
 assert n==20


def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def mul(k,a):return tuple(k*x for x in a)
def affine(c):return (0,0,c)
def normalize(a):
 g=reduce(gcd,a);return tuple(x//g for x in a) if g else a

def ori_data(r,e):
 # e=-1 starts with x->1-x then rotation r*90
 # normalized unit box transform
 x,y=(0,1),(1,1) # input axis and sign for output coordinates
 if e==-1:x=(0,-1)
 for _ in range(r):x,y=(y[0],-y[1]),x
 return (x,y)

def init_segments(profs):
 segs=[]
 for s,(a,b) in enumerate(profs):
  a,b=int(4*a),int(4*b)
  # fixed,lo,hi scaled by 4, normal pointing interior
  if s==0:seg=(0,0,a,b,1)
  elif s==1:seg=(1,4,a,b,-1)
  elif s==2:seg=(0,4,4-b,4-a,-1)
  else:seg=(1,0,4-b,4-a,1)
  ax,fix,lo,hi,n=seg;segs.append((ax,affine(fix),affine(lo),affine(hi),n))
 return segs

def image(seg,o,offset,den):
 # f=(R(x)+offset)/2; affine coords scaled by den before, 2den after.
 # unit box signed-coordinate R, offset normalized full size
 ax,fix,lo,hi,n=seg
 od=ori_data(*o)
 j=next(j for j in (0,1) if od[j][0]==ax)
 sg=od[j][1];sgn=od[1-j][1]
 if sg<0:lo,hi=sub(affine(den),hi),sub(affine(den),lo)
 if sgn<0:fix=sub(affine(den),fix)
 return(j,add(fix,mul(den,offset[1-j])),add(lo,mul(den,offset[j])),add(hi,mul(den,offset[j])),n*sgn)

OFF=[(affine(0),affine(0)),(affine(1),affine(0)),(affine(0),affine(1)),((1,0,0),(0,1,0))]

def gen_segments(oris,profs,depth):
 base=set(init_segments(profs));den=4
 for d in range(depth-1):
  # keep previous segments with appropriate scaling
  prev={(ax,mul(2,fix),mul(2,lo),mul(2,hi),n) for ax,fix,lo,hi,n in base}
  base=prev|{image(s,o,off,den) for s in base for o,off in zip(oris,OFF)}
  den*=2
 return [set(image(s,o,off,den) for s in base) for o,off in zip(oris,OFF)]

def constraints(groups):
 strict=set();eq=set()
 for i in range(3): # only central vs each corner; corner boxes disjoint
  for a in groups[i]:
   for b in groups[3]:
    ax,af,al,ah,an=a;bx,bf,bl,bh,bn=b
    if ax!=bx:
     c=tuple(sorted(set(map(normalize,[sub(bf,al),sub(ah,bf),sub(af,bl),sub(bh,af)]))))
     if any(x[0]==x[1]==0 and x[2]<=0 for x in c):continue
     c=tuple(x for x in c if x[0] or x[1]);strict.add(c)
    elif an==bn:
     c=tuple(sorted(set(map(normalize,[sub(ah,bl),sub(bh,al)]))))
     if any(x[0]==x[1]==0 and x[2]<=0 for x in c):continue
     c=tuple(x for x in c if x[0] or x[1]);e=normalize(sub(af,bf))
     if e==(0,0,0):strict.add(c)
     elif e[0] or e[1]:eq.add((min(e,mul(-1,e)),c))
 return sorted(strict,key=lambda x:(len(x),x)),sorted(eq)

def val(f,p):return f[0]*p[0]+f[1]*p[1]+f[2]
def intersect(p,q,a,b):return tuple((a*y-b*x)/(a-b) for x,y in zip(p,q))

def canon(poly):
 if not poly:return ()
 z=[]
 for p in poly:
  if not z or p!=z[-1]:z.append(p)
 if len(z)>1 and z[0]==z[-1]:z.pop()
 # remove collinear points (convex polygon ordered, may degenerate)
 if len(z)>2:
  def cross(p,q,r):return (q[0]-p[0])*(r[1]-q[1])-(q[1]-p[1])*(r[0]-q[0])
  if all(cross(z[0],z[1],x)==0 for x in z[2:]):return tuple(sorted({min(z),max(z)}))
  z=[p for i,p in enumerate(z) if cross(z[i-1],p,z[(i+1)%len(z)])!=0]
 k=min(range(len(z)),key=z.__getitem__);return tuple(z[k:]+z[:k])

def clip(poly,f):
 # f>=0 closed
 if not poly:return ()
 vs=[val(f,p) for p in poly]
 if min(vs)>=0:return poly
 if max(vs)<0:return ()
 z=[]
 for i,p in enumerate(poly):
  q=poly[(i+1)%len(poly)];a=vs[i];b=vs[(i+1)%len(poly)]
  if a>=0:z.append(p)
  if a*b<0:z.append(intersect(p,q,a,b))
 return canon(z)

def forbid(poly,cs):
 # subtract open conjunction, closed cells cover complement
 if not cs:return []
 if any(max(val(f,p) for p in poly)<=0 for f in cs):return [poly]
 bad=poly
 for f in cs:
  bad=clip(bad,f)
  if not bad:return [poly]
 # strict feasibility in intersection iff each row positive somewhere; average works
 if any(max(val(f,p) for p in bad)<=0 for f in cs):return [poly]
 out=[];cur=poly
 for f in cs:
  outside=clip(cur,mul(-1,f))
  if outside:out.append(outside)
  cur=clip(cur,f)
  if not cur:break
 return out

def prune(cells,strict,eq):
 for cs in strict:
  if not cells:break
  z=set()
  for p in cells:z.update(forbid(p,cs))
  cells=z
 # handle equality on each entire cell only
 for e,cs in eq:
  if not cells:break
  z=set()
  for p in cells:
   if all(val(e,q)==0 for q in p):z.update(forbid(p,cs))
   else:z.add(p)
  cells=z
 return cells

def interior(poly):
 # there exists point in open unit box iff centroid of vertices in it
 return all(0<sum(q[i] for q in poly)<len(poly) for i in (0,1))

def run():
 caseset=list(cases()); assert len(caseset)==16
 counts=[0,0,0]; survivors=[]
 for ori,profs in caseset:
  for o in D:
   cells={tuple((Q(x),Q(y)) for x,y in [(0,0),(1,0),(1,1),(0,1)])}
   for d in range(1,4):
    strict,eq=constraints(gen_segments(ori+(o,),profs,d))
    cells={p for p in prune(cells,strict,eq) if interior(p)}
    if not cells:break
    counts[d-1]+=1
   if cells:
    assert cells=={((Q(1,2),Q(1,2)),)}
    assert ori[0] in [(0,1),(3,-1)]
    assert ori[1] in [(0,-1),(1,1)]
    assert ori[2] in [(2,-1),(3,1)]
    assert o in [(0,1),(3,-1)]
    # Explicit finite invariant-set check for L of three squares. P cells
    # in a 2x2 grid; apply full-size maps in 4x4 grid.
    P={(0,0),(0,1),(1,0)}; target={(2*x+a,2*y+b) for x,y in P for a,b in product(range(2),repeat=2)}
    used=set()
    for r,origin in zip(ori+(o,),[(0,0),(2,0),(0,2),(1,1)]):
     od=ori_data(*r)
     T={tuple(origin[j]+(p[i] if sg==1 else 1-p[i]) for j,(i,sg) in enumerate(od)) for p in P}
     assert not (T & used); used|=T
    assert used==target
    survivors.append(ori+(o,))
 assert counts==[96,20,16] and len(survivors)==16
 print('512 corner orientation triples; 20 positive-contact, 16 finite-component triples')
 print('128 central orientations; survivors after depths 1,2,3:',counts)
 print('All 16 exact surviving placements have (s,t)=(1/2,1/2), invariant L.')
if __name__=='__main__':run()
