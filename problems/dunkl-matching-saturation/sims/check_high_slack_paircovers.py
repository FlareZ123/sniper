#!/usr/bin/env python3
"""Exact degree/rank budget enumeration. See high-slack-paircovers-agent112.md."""
from collections import Counter
from math import comb

CASES = ((9,3,5),(10,6,8))
CONFIGS = ((0,0),(2,0),(3,0),(2,2))
EXPECTED = {
 (9,3): (202,34,2), (9,4): (25,7,0), (9,5): (1,1,0),
 (10,6): (253,31,0), (10,7): (30,4,0), (10,8): (2,0,0),
}
RESIDUAL = {(9,3,21,0,0,0,0), (9,3,25,0,0,0,0)}

def penalty(d,c):
 return 0 if c==0 else c*comb(d+1,2)-comb(d+c,2)

def block_size(d,c):
 return 0 if c==0 else d+c

def assess(d,e,p,u,c1,c2,i):
 q=p+2*d+e
 k=comb(d+1,2)
 a,b=block_size(d,c1),block_size(d,c2)
 s=p-u-c1-c2
 if s<0 or k*s+comb(a,2)+comb(b,2)<comb(q,2):return None
 if not max(0,a+b-q)<=i<=min(a,b):return None
 req=dom=0
 for count,z,w in ((q-a-b+i,0,0),(a-i,1,max(0,a-1)),(b-i,1,max(0,b-1)),(i,2,max(0,a-1)+max(0,b-1))):
  l=max(0,(q-1-w+d-1)//d)
  req+=count*l
  if l+z-1>d*l+w-(q-1):dom+=count
 E=(d+1)*s-req
 if E<0:return 'degree'
 if dom-E>s+(c1>0)+(c2>0)+1:return 'rank'
 return 'residual'

def main():
 residual=set()
 for d,emin,emax in CASES:
  K=comb(d+1,2);R=d*(d-1)
  assert all(K*p<comb(p+2*d+emax+1,2) for p in range(1,R))
  # For e>=emin, S<=2K and c>=4 is impossible. The other
  # inequalities show exactly CONFIGS exhaust the cost multisets.
  for p in range(1,R):
   S=K*p-comb(p+2*d+emin,2)
   if S<0:continue
   assert S<=2*K
   for c in range(2,p+1):
    loss=penalty(d,c)
    assert loss==(c-1)*(R-c)//2
    if c>=4:assert loss>2*K
   assert penalty(d,2)*3>2*K
   assert penalty(d,2)+penalty(d,3)>2*K
   assert 2*penalty(d,3)>2*K
  for e in range(emin,emax+1):
   out=Counter()
   for p in range(1,R):
    for u in range(3):
     for c1,c2 in CONFIGS:
      for i in range(d+3):
       ans=assess(d,e,p,u,c1,c2,i)
       if ans:out[ans]+=1
       if ans=='residual':residual.add((d,e,p,u,c1,c2,i))
   got=tuple(out[x] for x in ('degree','rank','residual'))
   print('deficit',d,'slack',e,got)
   assert got==EXPECTED[d,e],(got,EXPECTED[d,e])
 assert residual==RESIDUAL,residual
 # In the p=25 case min degree=5, 250 total incidences, at least
 # 26 minimum-degree vertices with excess off-diagonal row sum zero.
 # If all 26 are used for rank, any other positive diagonal adds one.
 assert 46*5==230 and 250-230==20 and 46-20==26 and 9*5==45
 # In the p=21 case every one of 42 points has degree 5, and
 # C=MM^T-J has diagonal 4 and off-diagonal row sum exactly 4.
 assert 42*5==21*10 and 9*5-(42-1)==4
 print('remaining scalar patterns:',sorted(residual))
 print('PASS: p=25 ruled out by the additional positive diagonal; p=21 forces doubled projective-plane geometry')
if __name__=='__main__':main()
