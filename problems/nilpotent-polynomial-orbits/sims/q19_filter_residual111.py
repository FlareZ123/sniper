"""Exact larger-factor Jacobi exclusions; input RESIDUAL lines from seven-core sieve."""
from math import gcd
from pathlib import Path
import sys
S=227132
def jacobi(a,n):
 assert n>0 and n%2==1
 a%=n;j=1
 while a:
  while a%2==0:
   a//=2
   if n%8 in (3,5):j=-j
  a,n=n,a
  if a%4==n%4==3:j=-j
  a%=n
 return j if n==1 else 0
pos=bytearray(S+1);neg=bytearray(S+1)
ws=[]
for line in Path(__file__).with_name('q19_discriminant_witness111.txt').read_text().splitlines():
 d,h=map(int,line.split());assert d>0 and h>1 and h%2 and gcd(h,73)==1
 assert pow(3,d,h)==1 and jacobi(73,h)==-1
 ws.append((d,h))
 for s in range(d,S+1,d):pos[s]=1
 if d%2==0 and pow(3,d//2,h)==h-1:
  for s in range(d//2,S+1,d):neg[s]=1
old={(20,-1),(14,1),(16,-1),(19,-1),(22,1),(23,-1),(28,-1),(38,1)}
def previous(s,g):
 if s<=13 or (s,g) in old:return True
 if g==1:
  while s%19==0:s//=19
  return s==1
 return False
cases=set()
for line in sys.stdin:
 if not line.startswith('RESIDUAL '):continue
 _,s,g=line.split();s,g=int(s),int(g);assert 1<=s<=S and g in (-1,1)
 assert (s,g) not in cases;cases.add((s,g))
remaining=[(s,g) for s,g in sorted(cases) if not previous(s,g)]
assert sum(g==1 for s,g in remaining)==10643 and sum(g==-1 for s,g in remaining)==24523
final=[(s,g) for s,g in remaining if not (pos if g==1 else neg)[s]]
assert sum(g==1 for s,g in final)==8968 and sum(g==-1 for s,g in final)==21529
print('after seven cores and old exact cases',len(remaining))
print('larger-factor Jacobi witnesses',len(ws),'excluded',len(remaining)-len(final))
print('residual positive=8968 negative=21529 total=30497')
if len(sys.argv)>1 and sys.argv[1]=='list':
 for s,g in final:print('RESIDUAL',s,g)
