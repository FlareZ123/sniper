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
 for filename in ('anisotropic-sextic-trace-certificate-agent45.json','anisotropic-sextic-second-trace-certificate-agent45.json','anisotropic-sextic-third-trace-certificate-agent45.json'):
  data=json.loads(Path(__file__).with_name(filename).read_text())
  alpha=tuple(map(Q,data['alpha']));beta=tuple(map(Q,data['beta']))
  assert len(alpha)==4 and len(beta)==3 and all(x>0 for x in alpha+beta)
  for perm in permutations(range(4)):
   aa=[Q(0)]*4;bb=[Q(0)]*3
   for i in range(4):aa[perm[i]]=alpha[i]
   for j,ij in enumerate(((0,1),(0,2),(1,2))):bb[which[tuple(sorted((perm[ij[0]],perm[ij[1]])))]]=beta[j]
   row=(tuple(aa),tuple(bb))
   if row not in rows:rows.append(row)
 assert len(rows)==64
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


def main():
 s=a=Q(45676,100000);b=c=(1-s)/2
 p=(Q(64577,100000),Q(64577,100000),Q(49773,100000))
 _,den,wrhs,urhs,caps=profile((s,a,b))
 assert all(p[j]<=min(caps[j]) for j in range(3))
 assert all(sum(p[j]**6/den[i][j]**5 for j in range(3))<wrhs[i] for i in range(4))
 assert all(sum(ROWS[r][1][j]*p[j]**6 for j in range(3))<urhs[r] for r in range(len(ROWS)))
 ratio=(1-s)/(2-sum(p));assert ratio==Q(54324,21073) and ratio>Q(257,100)
 print('PASS: strict abstract feasibility for 64 trace rows, 4 weighted rows, all caps; ratio',ratio)
if __name__=='__main__':main()
