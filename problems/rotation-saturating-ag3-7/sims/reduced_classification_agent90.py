"""Independent exact classification by projection profiles and height equations."""
from itertools import product,combinations,combinations_with_replacement
from collections import Counter
F=range(7); P=list(product(F,repeat=2)); Q0=(0,0)
def rot(p):return (2*p[0]%7,4*p[1]%7)
O=[(p,rot(p),rot(rot(p))) for p in P[1:] if p==min(p,rot(p),rot(rot(p)))]
Q=[Q0]+[o[0] for o in O]
idx={p:i for i,o in enumerate(O) for p in o}
def lerp(p,r,t):return tuple(((1-t)*a+t*b)%7 for a,b in zip(p,r))
def transform(ids,u,v,sw):return tuple(sorted(idx[((u*O[i][0][sw])%7,(v*O[i][0][1-sw])%7)] for i in ids))
def symorbit(ids):return {transform(ids,u,v,sw) for u in range(1,7) for v in range(1,7) for sw in (0,1)}
def forms(ids):
 """Form tuple (constant,coeffs on four orbit heights). Also vertical pairs."""
 pts=[(Q0,0),(Q0,1)]+[(p,j+2) for j,i in enumerate(ids) for p in O[i]]
 vals={q:set() for q in Q}; vertical={q:set() for q in Q}
 def coeff(j):
  x=[0]*5
  if j:x[j-1]=1
  return tuple(x)
 for p,j in pts:
  if p in vals:vals[p].add(coeff(j))
 for (p,j),(r,k) in combinations(pts,2):
  if p==r:
   if p in vertical:vertical[p].add((j,k))
   continue
  for t in range(2,7):
   q=lerp(p,r,t)
   if q in vals:vals[q].add(tuple(((1-t)*a+t*b)%7 for a,b in zip(coeff(j),coeff(k))))
 return vals,vertical

def reduction():
 profiles=set(combinations_with_replacement(range(16),4)); reps=[]; rejected=0; rawsurv=0; histogram=Counter()
 while profiles:
  ids=min(profiles); orb=symorbit(ids);profiles-=orb
  vals,vert=forms(ids)
  if any(not vert[q] and len(vals[q])<7 for q in Q):rejected+=len(orb);continue
  reps.append(ids);rawsurv+=len(orb)
  histogram[min(len(vals[q]) for q in Q if not vert[q])]+=1
 return reps,rejected,rawsurv,histogram

def evalform(c,h):return sum(x*y for x,y in zip(c,(1,)+h))%7

def rref(rows):
 A=[list(a) for a in rows if any(a)]
 r=0
 # first coefficient is constant, pivot only actual variables.
 for j in range(1,5):
  p=next((k for k in range(r,len(A)) if A[k][j]),None)
  if p is None:continue
  A[r],A[p]=A[p],A[r]
  inv=pow(A[r][j],-1,7);A[r]=[a*inv%7 for a in A[r]]
  for k in range(len(A)):
   if k!=r and A[k][j]:
    z=A[k][j];A[k]=[(a-z*b)%7 for a,b in zip(A[k],A[r])]
  r+=1
 if any(a[0] and not any(a[1:]) for a in A):return None
 return tuple(tuple(a) for a in A[:r])

def fsum(forms):return tuple(sum(f[i] for f in forms)%7 for i in range(5))
def sub(f,g):return tuple((a-b)%7 for a,b in zip(f,g))
def linear_constraints(vals,vert):
 base=rref([fsum(vals[q]) for q in Q if not vert[q] and len(vals[q])==7])
 spaces=set() if base is None else {base}
 hist=[len(spaces)];ranks=[Counter(map(len,spaces))]
 for q in Q:
  if vert[q] or len(vals[q])!=8:continue
  su=fsum(vals[q]); diffs=[sub(f,su) for f in vals[q]]
  nxt=set()
  for A in spaces:
   for f,g in combinations(diffs,2):
    B=rref(A+(f,g))
    if B is not None:nxt.add(B)
  spaces=nxt
  hist.append(len(spaces));ranks.append(Counter(map(len,spaces)))
 return spaces,hist,ranks

def points_of(A):
 pivots={next(j for j in range(1,5) if row[j]):row for row in A}
 free=[j for j in range(1,5) if j not in pivots]
 for vv in product(F,repeat=len(free)):
  h=[1]+[0]*4
  for j,v in zip(free,vv):h[j]=v
  for j,row in pivots.items():h[j]=-sum(a*b for k,(a,b) in enumerate(zip(row,h)) if k!=j)%7
  yield tuple(h[1:])

if __name__=='__main__':
 reps,*_=reduction();total=0
 for ids in reps:
  vals,vert=forms(ids);spaces,hist,ranks=linear_constraints(vals,vert)
  pts={h for A in spaces for h in points_of(A)}
  pts={h for h in pts if all(ids[j]!=ids[k] or h[j]<h[k] for j,k in combinations(range(4),2))}
  alive=[]
  for h in pts:
   H=(0,1)+h
   if all(any(H[j]!=H[k] for j,k in vert[q]) or len({evalform(c,h) for c in vals[q]})==7 for q in Q):alive.append(h)
  print(ids,'space counts',hist,'rank counts final',ranks[-1], 'remaining tuples',len(pts),'solutions',sorted(alive))
  total+=len(alive)*len(symorbit(ids))
 print('normalized',total)
