from fractions import Fraction as Q
from itertools import combinations
from math import comb, factorial
# Independent replay: generate full orbit projective points using a different
# normalization (last nonzero coordinate), then check all cyclic pair differences.
for p,c,a,expected,order in [(59,1,1,[0,1,231,258,383,387,451,475,498,680,771,814],191216),(61,2,3,[0,1,53,85,147,151,190,230,244,271,289,318],219416)]:
 v=p*p+p+1
 assert all(p%d for d in range(2,p))
 z=(1,0,0); orbit=[]; D=[]
 for i in range(v):
  orbit.append(z)
  if z[2]==0: D.append(i)
  x,y,t=z; raw=(c*t%p,x,(y+a*t)%p)
  z=tuple(h*pow(next(h for h in raw[::-1] if h),-1,p)%p for h in raw)
 assert len(set(orbit))==v and z==(1,0,0)
 assert len(D)==p+1 and D[:12]==expected
 diffs={(u-w)%v for u in D for w in D if u!=w}
 assert len(diffs)==v-1
 triples=[(0,1,2),(3,4,5),(6,7,8),(9,10,11),(0,3,6),(1,4,9),(2,7,10)][:66-p]
 used=[e for t in triples for e in combinations(t,2)]
 assert len(used)==len(set(used))
 edges=triples+[e for e in combinations(range(12),2) if e not in used]
 assert sum(len(e)-1 for e in edges)==p and all(len(set(e)&set(f))<=1 for e,f in combinations(edges,2))
 assert v*(len(edges)+2)+2==order
 print('orbit, difference set, gadget',p,order,'PASS')
# Use integer-polynomial slack directly, avoid author ceildiv implementation.
rows=[(18,-22,16,22,-3,-4,2,18,24),(48,-43,43,43,-8,-8,5,48,48),(6,-8,8,8,-1,-3,-2,6,0),(12,-16,16,16,-2,-3,-4,12,6),(12,-16,16,10,-3,-3,2,18,6)]
rows=set(rows+[(z,A,C,B,F,E,D,m,l) for z,A,B,C,E,F,D,l,m in rows])
for z,A,B,C,E,F,D,l,m in rows:
 assert z>0 and l>=0 and m>=0
 for x in range(63):
  for y in range(63-x):
   assert (z+l)*(x>=2)+(z+m)*(y>=2)+z*(x==y==1) >= A+B*x+C*y+E*x*(x-1)+F*y*(y-1)+D*x*y
def one_ge(p,t,d):
 return any(2*h*((p+1)*t-(p*p+p+1))-t*(t-1)>(d-1+12*t)*h*(h-1) for h in range(2,p+2))
def two_ge(s,t,d):
 return any(A*3783+B*62*s+C*62*t+E*s*(s-1)+F*t*(t-1)+D*s*t-12*((z+l)*s+(z+m)*t)>(d-1)*(2*z+l+m) for z,A,B,C,E,F,D,l,m in rows)
assert one_ge(59,167,6) and not one_ge(59,167,7)
N=180; cases=[(s,t) for t in range(1,N) for s in range(max(1,N-t),t+1)]
def ge(s,t,d): return any(one_ge(61,u,d) for u in (s,t,s+t)) or two_ge(s,t,d)
assert len(cases)==8100 and all(ge(s,t,6) for s,t in cases)
print('all 8100 child splits PASS; first tight pair',next((s,t) for s,t in cases if not ge(s,t,7)))
triples=[(0,1,2),(0,3,4),(0,5,6),(0,7,8),(0,9,10),(1,3,5),(1,4,6),(1,7,9)]
for v,b,k,delta,order in [(2809,2862,53,3,145911),(2257,2257,48,8,92539)]:
 ts=triples[:delta]; used=[e for t in ts for e in combinations(t,2)]
 assert len(set(used))==len(used)
 edges=ts+[e for e in combinations(range(11),2) if e not in used]
 assert sum(len(e)-1 for e in edges)==k-1
 assert all(len(set(e)&set(f))<=1 for e,f in combinations(edges,2))
 assert v+(len(edges)+1)*b+2==order
 print('compressed existential',order,'PASS')
nn=3800; M=25*nn; p=Q(9,125); c=Q(36*nn,5*(nn-1)*(nn-2)*(nn-3))
assert p-c*M>0 and 72*M<nn*(nn-1)
assert sum(Q(6**j,factorial(j)) for j in range(16))>Q(3125,8)
assert p*M-c*M*(M-1)/2>Q(6*nn,5)
assert nn+4*M+2==383802
print('refined separator 383802 PASS')
