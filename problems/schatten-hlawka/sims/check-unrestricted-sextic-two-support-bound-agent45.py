#!/usr/bin/env python3
"""Exact rational replay of C_6 <= 13/5; no optimizer or floating arithmetic."""
from collections import Counter
from fractions import Fraction as Q
from functools import lru_cache
import json
from pathlib import Path
from itertools import permutations
K=Q(13,5)
PARAMETERS=(Q(4,5),Q(21,20),Q(1,2),Q(23,20))
SUPPORT_FILE=Path(__file__).with_name('unrestricted-sextic-two-support-data-agent45.json')
def target(s):return 2-(1-s)/K
def coefficient(t):
 a=(32-(1-t)**5)/(1+t**5)
 v=(a*t**5+2*(1-t)**5)/(2-t)**5
 assert a>0 and v>0
 return a,v
AV=tuple(coefficient(t) for t in PARAMETERS)

def norm_rows():
 rows=[((a,a,v,a) if v>a else (a,a,a,v),(Q(1),Q(1),Q(1))) for a,v in AV]
 which={(0,1):0,(2,3):0,(0,2):1,(1,3):1,(0,3):2,(1,2):2}
 for filename in ('anisotropic-sextic-trace-certificate-agent45.json','anisotropic-sextic-second-trace-certificate-agent45.json'):
  data=json.loads(Path(__file__).with_name(filename).read_text())
  alpha=tuple(map(Q,data['alpha']));beta=tuple(map(Q,data['beta']))
  assert len(alpha)==4 and len(beta)==3 and all(x>0 for x in alpha+beta)
  for perm in permutations(range(4)):
   aa=[Q(0)]*4;bb=[Q(0)]*3
   for i in range(4):aa[perm[i]]=alpha[i]
   for j,ij in enumerate(((0,1),(0,2),(1,2))):bb[which[tuple(sorted((perm[ij[0]],perm[ij[1]])))]]=beta[j]
   row=(tuple(aa),tuple(bb))
   if row not in rows:rows.append(row)
 assert len(rows)==40
 return tuple(rows)
ROWS=norm_rows()

@lru_cache(None)
def profile(point):
 s,a,b=point;c=1-a-b
 assert Q(1,3)<=s<=Q(1,2) and s>=a>=b>=c>=0
 lengths=(a,b,c,s);total=1+s
 # Pair order AB, AC, BC; row order omits A, B, C, -A-B-C.
 denominators=((s+c,s+b,b+c),(s+c,a+c,a+s),(a+b,s+b,a+s),(a+b,a+c,b+c))
 assert all(x>0 for row in denominators for x in row)
 wrhs=tuple(Q(51,50)*(total-l)+Q(49,50)*l**6/(total-l)**5 for l in lengths)
 urhs=tuple(sum(aa[i]*lengths[i]**6 for i in range(4)) for aa,bb in ROWS)
 caps=((a+b,s+c),(a+c,s+b),(b+c,s+a))
 return c,denominators,wrhs,urhs,caps

def load_supports():
 data=json.loads(SUPPORT_FILE.read_text())
 assert Q(data['K'])==K
 assert tuple(map(Q,data['parameters']))==PARAMETERS
 supports=[]
 for row in data['supports']:
  assert len(row)==6
  theta,lam,gamma,p,rho,choices=row
  theta,lam,gamma,p=[tuple(map(Q,x)) for x in (theta,lam,gamma,p)]
  rho=tuple(tuple(map(Q,x)) for x in rho);choices=tuple(choices)
  assert len(theta)==len(p)==len(choices)==3 and len(gamma)==len(ROWS)
  assert len(lam)==len(rho)==4 and all(len(x)==3 for x in rho)
  assert all(x>=0 for x in theta+lam+gamma+p)
  assert all(x>=0 for r in rho for x in r)
  assert all(x in (0,1) for x in choices)
  # Reconstruct every tangent coefficient from the nonnegative input data.
  effective=tuple(sum(gamma[i]*ROWS[i][1][j] for i in range(len(ROWS))) for j in range(3))
  linear=tuple(theta[j]+6*effective[j]*p[j]**5+6*sum(lam[i]*rho[i][j]**5 for i in range(4)) for j in range(3))
  q=min(linear);assert q>0
  constant=5*sum(effective[j]*p[j]**6 for j in range(3))
  coef=tuple(tuple(5*lam[i]*rho[i][j]**6 for j in range(3)) for i in range(4))
  supports.append((theta,lam,gamma,choices,q,constant,coef))
 return tuple(supports)

def joint_value(support,point):
 theta,lam,gamma,choices,q,constant,coef=support
 _,den,wrhs,urhs,caps=profile(point)
 return (q*target(point[0])-constant
  -sum(coef[i][j]*den[i][j] for i in range(4) for j in range(3))
  -sum(lam[i]*wrhs[i] for i in range(4))
  -sum(gamma[i]*urhs[i] for i in range(len(ROWS)))
  -sum(theta[j]*caps[j][choices[j]] for j in range(3)))

def main():
 supports=load_supports()
 initial=((Q(1,3),Q(1,3),Q(1,3)),(Q(1,2),Q(1,3),Q(1,3)),(Q(1,2),Q(1,2),Q(1,4)),(Q(1,2),Q(1,2),Q(1,2)))
 stack=[(initial,0)];kinds=Counter();depths=Counter();nodes=0
 while stack:
  vertices,depth=stack.pop();nodes+=1
  kind=None
  if kind is None:
   for support in supports:
    if all(joint_value(support,v)>=0 for v in vertices):kind='joint';break
  if kind is not None:
   kinds[kind]+=1;depths[depth]+=1;continue
  assert depth<32,'Uncertified cell; no bound has been established.'
  # Replacing opposite endpoints by their midpoint partitions this tetrahedron.
  i,j=max(((i,j) for i in range(4) for j in range(i+1,4)),key=lambda ij:sum((vertices[ij[0]][d]-vertices[ij[1]][d])**2 for d in range(3)))
  midpoint=tuple((vertices[i][d]+vertices[j][d])/2 for d in range(3))
  first,second=list(vertices),list(vertices);first[i]=midpoint;second[j]=midpoint
  stack.extend(((tuple(first),depth+1),(tuple(second),depth+1)))
 # Convexity of ((816+784s^6)/25)^(1/6) covers [1/2,1] from these endpoints.
 assert Q(816,25)+Q(784,25)*Q(1,2)**6<=target(Q(1,2))**6
 assert Q(816,25)+Q(784,25)==target(Q(1))**6
 leaves=sum(kinds.values());assert nodes==2*leaves-1
 print('PASS: C_6 <=',K)
 print('Rational supports:',len(supports))
 print('Nodes:',nodes,'tetrahedra:',leaves,'maximum depth:',max(depths))
 print('Certificate types:',dict(kinds))
if __name__=='__main__':main()
