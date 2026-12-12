#!/usr/bin/env python3
"""Exact refinement of A109's quotient-15 cutoff; run inside the extracted
q15_symbolic109 archive after compiling its rectlll. The old recipe and
LLL/nullspace output are only untrusted discovery data. All acceptance
checks use integer polynomial divisibility and exact integer arithmetic.
"""
from search15 import *
from concurrent.futures import ProcessPoolExecutor,as_completed
from fractions import Fraction as F
from gen15 import reduce_at
import hashlib,sys,subprocess
SCALE=1<<40
BITS=136

@lru_cache(None)
def multiplier(h,m,u,v,j,s,alpha):
 L=2**max(h,u,v)*7**max(u,v) if h and (u or v) else 1
 mult=F(9,10) if alpha==F(1,2) else (F(11,10) if alpha==3 else F(1))
 z=F(100,99)**(h+m+v)*L*mult**(j-s)*SCALE
 return z.numerator,z.denominator

def strip(row):
 hs,H=row;d=min(i for i,j,c in H)
 return (tuple(hs),tuple((i-d,j,c) for i,j,c in H))

def check_bound(row,bits,lo,hi):
 (h,m,u,v),H=row;T=h+2*m+v;s=m+u+v
 for alpha in (lo,hi):
  vals=[[0]*2 for _ in range(4)]
  for i,j,c in H:
   e=F(T-i)+alpha*(s-j)
   if e<0:return False
   p,q=multiplier(h,m,u,v,j,s,alpha)
   den=q*floor_power(bits,e);num=p*abs(c);z=(num+den-1)//den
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

def select(rows,bits,lo,hi):
 good=[];used=set();g=0
 for row in rows:
  r=strip(row)
  if r in used:continue
  used.add(r)
  if not check_bound(r,bits,lo,hi):continue
  c,p=pp(r)
  if p.degree()==0:g=math.gcd(g,c)
  for t in good:g=math.gcd(g,pair_obs(r,t))
  good.append(r)
  if 0<g<2**bits:return g,good
 return None

def endpoint_rows(B,mons,hs,lo,hi,scale):
 h,m,u,v=hs;T=h+2*m+v;s=m+u+v
 ex=[int(scale*max(F(i-T)+lo*(j-s),F(i-T)+hi*(j-s))) for i,j in mons];mn=min(ex)
 factors=[2**(e-mn) for e in ex]
 raw=f'{len(B)} {len(mons)}\n'+'\n'.join(' '.join(str(x*f) for x,f in zip(row,factors)) for row in B)+'\n'
 out=[]
 for line in subprocess.check_output(['./rectlll'],input=raw.encode(),timeout=120).decode().splitlines():
  r=[int(x) for x in line.split()];assert len(r)==len(mons) and all(x%f==0 for x,f in zip(r,factors));r=[x//f for x,f in zip(r,factors)];g=math.gcd(*r);assert g
  H=[(i,j,int(x//g)) for (i,j),x in zip(mons,r) if x];row=strip((hs,H));check_membership(*row);out.append(row)
 return out

# Explicit adjacent intervals, denominator 256. Three original intervals
# were subdivided; all others are left at their original endpoints.
ENDS=(128,152,176,200,216,232,240,272,280,296,304,312,320,328,344,352,360,368,376,380,384,392,396,400,408,416,424,432,472,520,552,600,664,760,768)

def work(z):
 b,h,m,u,v,w,scale,N,free=z['recipe'];hs=(h,m,u,v);b,w=F(b),F(w)
 mons,M=matrix((*hs,w),b);B=kernel(M,len(mons));assert B
 l,r=8*z['lo'],8*z['hi'];ends=[p for p in ENDS if l<=p<=r];assert ends[0]==l and ends[-1]==r
 seed=[];out=[]
 for a,b0 in zip(ends,ends[1:]):
  lo,hi=F(a,256),F(b0,256)
  got=select(seed,BITS,lo,hi)
  if not got:
   # Try the scale choices that generated the original refinement. Cache
   # all candidate rows per old interval, not acceptance verdicts.
   for sc in dict.fromkeys((scale,72,48,32,100,160)):
    rows=reduce_at(B,mons,b,sc)
    for coeff in rows:
     rr=strip((hs,[(i,j,int(c)) for (i,j),c in zip(mons,coeff) if c]));check_membership(*rr);seed.append(rr)
    got=select(seed,BITS,lo,hi)
    if got:break
  if not got:
   for sc in dict.fromkeys((BITS,72,48,96,128,160,32)):
    rows=endpoint_rows(B,mons,hs,lo,hi,sc)
    got=select(seed+rows,BITS,lo,hi)
    if got:break
  assert got,('missing interval',lo,hi)
  g,rows=got;out.append(dict(lo=a,hi=b0,rows=rows,g=g))
 return out

def verify(rows):
 assert BITS>=8
 prev=128;total=0;maxg=0
 for z in rows:
  a,b=z['lo'],z['hi'];assert prev==a and a<b<=768;prev=b
  lo,hi=F(a,256),F(b,256);rs=[strip(r) for r in z['rows']]
  assert all(r[1] for r in rs)
  for r in rs:
   check_membership(*r);assert check_bound(r,BITS,lo,hi)
  g=0
  for i,r in enumerate(rs):
   c,p=pp(r)
   if p.degree()==0:g=math.gcd(g,c)
   for t in rs[:i]:g=math.gcd(g,pair_obs(r,t))
  assert 0<g<2**BITS and g==z['g'];total+=len(rs);maxg=max(maxg,g)
  print('VERIFIED',str(lo),str(hi),len(rs),g,flush=True)
 assert prev==768
 print('COMPLETE',BITS,'intervals',len(rows),'rows',total,'maxG',maxg,flush=True)

if __name__=='__main__':
 if len(sys.argv)>1 and sys.argv[1]=='--verify':
  verify(json.load(open(sys.argv[2])));sys.exit()
 rec=json.load(open('recipe15_160_32.json'));assert rec['bits']==160 and rec['den']==32
 out=[];t=time.time()
 with ProcessPoolExecutor(max_workers=4) as ex:
  for f in as_completed([ex.submit(work,z) for z in rec['intervals']]):out+=f.result()
 out.sort(key=lambda z:z['lo']);verify(out)
 raw=json.dumps(out,separators=(',',':')).encode();open('refine15_136_agent24.json','wb').write(raw)
 print('SHA256',hashlib.sha256(raw).hexdigest(),'seconds',round(time.time()-t,2),flush=True)
