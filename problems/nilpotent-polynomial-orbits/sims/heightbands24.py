#!/usr/bin/env python3
"""Exact lower-height quotient-15 certificate; use extracted A109 archive.
All LLL and recipe output is untrusted discovery. --verify uses only exact
polynomial membership, exact signed norms, and integer resultants.
"""
from search15 import *
from fractions import Fraction as F
from gen15 import reduce_at
import hashlib,sys,subprocess
BITS=80;SCALE=1<<40;DEN=256
KEYS=(16,19,22,25,27,29,30,34,35)
ENDS=(144,160,176,192,208,224,240,256)

def strip(row):
 hs,H=row;d=min(i for i,j,c in H)
 return (tuple(hs),tuple((i-d,j,c) for i,j,c in H))

@lru_cache(None)
def multiplier(h,m,u,v):
 L=2**max(h,u,v)*7**max(u,v) if h and (u or v) else 1
 z=F(100,99)**(h+m+v)*L*SCALE
 return z.numerator,z.denominator

def check_bound(row,lo,hi):
 (h,m,u,v),H=row;T=h+2*m+v;s=m+u+v;p,q=multiplier(h,m,u,v)
 for alpha in (F(lo,DEN),F(hi,DEN)):
  vals=[[0]*2 for _ in range(4)]
  for i,j,c in H:
   e=F(T-i)+alpha*(s-j)
   if e<0:return False
   den=q*floor_power(BITS,e);num=p*abs(c);z=(num+den-1)//den
   if z>=SCALE:return False
   for r in range(4):
    sign=(c<0)^((r&1)!=0 and i%2!=0)^((r&2)!=0 and j%2!=0)
    vals[r][sign]+=z
  if max(max(x) for x in vals)>=SCALE:return False
 return True

@lru_cache(None)
def pp(row):
 f=special_safe(row);c=math.gcd(*map(int,f.values()));p=RK.from_dict({m:int(z)//c for m,z in f.items()})
 return c,p

@lru_cache(None)
def pair_obs(r,t):
 c,p=pp(r);e,q=pp(t)
 if p.degree()+q.degree()==0:return 0
 return abs(math.lcm(c,e)*int(p.resultant(q)))

def select(rows,lo,hi):
 good=[];g=0
 for row in rows:
  r=strip(row)
  if not check_bound(r,lo,hi):continue
  c,p=pp(r)
  if p.degree()==0:g=math.gcd(g,c)
  for t in good:g=math.gcd(g,pair_obs(r,t))
  good.append(r)
  if 0<g<2**BITS:return g,good
 return None

def work(z):
 b,h,m,u,v,w,scale,N,free=z['recipe'];hs=(h,m,u,v);b,w=F(b),F(w)
 mons,M=matrix((*hs,w),b);B=kernel(M,len(mons));assert B
 rows=set()
 for sc in (16,24,32,40,48,64,80,100,128,160):
  for coeff in reduce_at(B,mons,b,sc):
   rr=strip((hs,[(i,j,int(c)) for (i,j),c in zip(mons,coeff) if c]));check_membership(*rr);rows.add(rr)
 return sorted(rows)

def verify(data):
 bits,den,records=data;assert bits==BITS and den==DEN
 prev=ENDS[0];total=0
 for lo,hi,g,rs in records:
  assert lo==prev and lo<hi<=ENDS[-1];prev=hi
  good=[strip(r) for r in rs];G=0
  for i,r in enumerate(good):
   check_membership(*r);assert check_bound(r,lo,hi)
   c,p=pp(r)
   if p.degree()==0:G=math.gcd(G,c)
   for t in good[:i]:G=math.gcd(G,pair_obs(r,t))
  assert G==g and 0<G<2**BITS
  total+=len(good);print('VERIFIED',lo,hi,'rows',len(good),'g',g,flush=True)
 assert prev==ENDS[-1]
 print('COMPLETE',BITS,'intervals',len(records),'rows',total,flush=True)

if __name__=='__main__':
 if len(sys.argv)>1 and sys.argv[1]=='--verify':verify(json.load(open(sys.argv[2])));sys.exit()
 rec=json.load(open('recipe15_160_32.json'));assert rec['bits']==160 and rec['den']==32
 jobs={z['lo']:z for z in rec['intervals']};rows=[]
 for n in KEYS:rows.extend(work(jobs[n]))
 rows=list(dict.fromkeys(rows));records=[]
 for lo,hi in zip(ENDS,ENDS[1:]):
  g,rs=select(rows,lo,hi);records.append([lo,hi,g,rs])
 out=[BITS,DEN,records];verify(out)
 raw=json.dumps(out,separators=(',',':')).encode();open('heightbands80_agent24.json','wb').write(raw)
 print('SHA256',hashlib.sha256(raw).hexdigest(),flush=True)
