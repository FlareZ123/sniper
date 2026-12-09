"""Exact rank-three orthogonal-frame example in Z[sqrt(3),i]."""
from itertools import combinations, permutations
from collections import defaultdict, Counter
# (a+b sqrt3)+i(c+d sqrt3)
def add(x,y):return tuple(a+b for a,b in zip(x,y))
def mul(x,y):
 a,b,c,d=x;e,f,g,h=y
 return (a*e+3*b*f-c*g-3*d*h,a*f+b*e-c*h-d*g,a*g+3*b*h+c*e+3*d*f,a*h+b*g+c*f+d*e)
def conj(x):return x[:2]+(-x[2],-x[3])
def sum4(xs):
 s=(0,0,0,0)
 for x in xs:s=add(s,x)
 return s
O=(0,0,0,0);I=(1,0,0,0);u=(0,1,1,0);v=conj(u)
V=[(I,O,O),(O,I,O),(O,O,I),(u,v,I),(I,u,v),(v,I,u)]
K=[[sum4(mul(conj(a),b) for a,b in zip(x,y)) for y in V] for x in V]
rows=defaultdict(Counter)
for k in range(1,7):
 for S in combinations(range(6),k):
  vals=[]
  for p in permutations(S[1:]):
   p=(S[0],)+p; q=I
   for a,b in zip(p,p[1:]+p[:1]):q=mul(q,K[a][b])
   vals.append(q)
  q=sum4(vals);assert q[1:]==(0,0,0),(S,q)
  rows[(sum(i<3 for i in S),sum(i>=3 for i in S))][q[0]]+=1
  assert q[0]>=0 if k<6 else q[0]==-32,(S,q)
for ab,counts in sorted(rows.items(),key=lambda z:(sum(z[0]),z[0])):print(ab,dict(sorted(counts.items())))
print('PASS all 63 nonempty supports; full=-32')
