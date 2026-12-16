"""Integer-only replay for balanced unmarked-core profile exclusions.
Usage: python odd_wcut_verify.py [path-to-certificates.json]
Each certificate is (h,m,kind,profile,samples,balance), with samples
(p,x,y,nonnegative integer weight), and six signed integer multipliers.
An empty samples list proves infeasibility by sorted triangle caps alone.
"""
from itertools import product
from math import comb,lcm
from pathlib import Path
import gzip,json,sys
C=lambda a,b:comb(a,b) if 0<=b<=a else 0

def profiles(q):
 for a in range(3):
  for b in range(3-a):
   for s in range(min(q-a,2*b)+1):
    for t in range(min(q-b,2*a)+1):
     if (a,s)>=(b,t):yield (a,b,s,t)

def options(h,m,typ,prof,samples,balance):
 K=(h+1)//2;q=K-m;r=m-{'path':2,'loop':1}[typ];z={'path':3,'loop':1}[typ];a,b,s,t=prof
 assert tuple(prof) in set(profiles(q))
 assert len(balance)==6 and all(type(v)==int for v in balance)
 assert all(type(v)==int for row in samples for v in row)
 assert len(set(tuple(row[:3]) for row in samples))==len(samples)
 den=[]
 for p,x,y,k in samples:
  assert 0<=p<=r and 0<=x<=q and 0<=y<=q and p+x+y>q and k>0
  den.append(C(r,p)*C(q,x)*C(q,y)*(p+x+y-q))
 L=lcm(*den);weighted=[(p,x,y,k*(L//d)) for (p,x,y,k),d in zip(samples,den)]
 target=sum(row[3] for row in samples)*L
 slots=[a,s,q-a-s,b,t,q-b-t,2*r]+([1,2] if typ=='path' else [1]);tabs=[[] for _ in slots]
 def score(delta):return L*sum(x*y for x,y in zip(delta,balance))
 def failure(nA,nB,nP,pa,pb,p1,p2,f,role):
  if f>=2 or (role=='P' and f):return 0
  bb=p1+p2;total=0
  for p,x,y,k in weighted:
   pp=p-int(role=='P');xx=x-int(role=='A');yy=y-int(role=='B')
   v=C(nA-pa,xx-pa)*C(nB-pb,yy-pb)*C(nP-bb,pp-bb)
   if role!='P' and f==0:
    v+=pa*C(nA-pa,xx-pa+1)*C(nB-pb,yy-pb)*C(nP-bb,pp-bb)
    v+=pb*C(nA-pa,xx-pa)*C(nB-pb,yy-pb+1)*C(nP-bb,pp-bb)
    v+=p1*C(nA-pa,xx-pa)*C(nB-pb,yy-pb)*C(nP-bb,pp-bb+1)
   total+=k*v
  return total
 for side in range(2):
  ownH,oppH=(s,t) if side==0 else (t,s)
  ownT,oppT=(a,b) if side==0 else (b,a)
  for i,c,p1,p2,f in product(range(q),range(1,q+1),range(r+1),range(r+1),range(z+1)):
   if c<=i or p1+p2>r:continue
   e=p1+2*p2+f;d=i+c+e
   if d<3:continue
   if c+e==2:kind=0
   elif i+e>=2:kind=1
   else:kind=2
   if c+e<2:continue
   k=3*side+kind
   if not slots[k]:continue
   if kind==1 and not oppT:continue
   j=min(i,ownH-int(kind==1));jp=min(c,oppH)
   if j<0:continue
   cap=min(C(d,2),i*c+C(j,2)+j*e+C(jp,2)+jp*e+(c-jp if e+jp else (c-jp)//2)+C(e,2))
   if kind==0:cap=min(cap,3)
   delta=[0]*6
   delta[0]=c if side==0 else -c;delta[1+side]=p1+2*p2;delta[3+side]=f
   if side==0:val=failure(q-1,q,r,i,c,p1,p2,f,'A')
   else:val=failure(q,q-1,r,c,i,p1,p2,f,'B')
   if cap>=2:tabs[k].append((min(h+1,cap),val+score(delta)))
 for k in range(6,len(slots)):
  if not slots[k]:continue
  pair=k==6
  if pair:inc=1;npair=r-1;nf=z;required=0
  else:inc=2 if typ=='path' and k==7 else 1;npair=r;nf=z-1;required=inc if typ=='path' else 0
  for x,y,p1,p2,f in product(range(q+1),range(q+1),range(npair+1),range(npair+1),range(required,nf+1)):
   if p1+p2>npair:continue
   dp=p1+2*p2;dm=dp+f+int(pair);d=x+y+dm
   if d<2:continue
   ja=min(x,s);jb=min(y,t)
   cap=min(C(d,2),x*y+C(ja,2)+C(jb,2)+(ja+jb)*dm+C(dm,2))+inc
   delta=[0]*6
   if pair:delta[1]=-x;delta[2]=-y;delta[5]=f;val=failure(q,q,npair,x,y,p1,p2,f,'P')
   else:delta[3]=-x;delta[4]=-y;delta[5]=-dp;val=0
   if cap>=2:tabs[k].append((min(h+1,cap),val+score(delta)))
 return slots,tabs,target

def hungarian_min(a):
 # Square integer assignment. Returns minimum exact total and assignment.
 n=len(a);u=[0]*(n+1);v=[0]*(n+1);p=[0]*(n+1);way=[0]*(n+1)
 for i in range(1,n+1):
  p[0]=i;j0=0;minv=[None]*(n+1);used=[False]*(n+1)
  while True:
   used[j0]=True;i0=p[j0];delta=None;j1=0
   for j in range(1,n+1):
    if used[j]:continue
    cur=a[i0-1][j-1]-u[i0]-v[j]
    if minv[j] is None or cur<minv[j]:minv[j]=cur;way[j]=j0
    if delta is None or minv[j]<delta:delta=minv[j];j1=j
   for j in range(n+1):
    if used[j]:u[p[j]]+=delta;v[j]-=delta
    elif minv[j] is not None:minv[j]-=delta
   j0=j1
   if p[j0]==0:break
  while j0:
   j1=way[j0];p[j0]=p[j1];j0=j1
 # independently verify primal/dual equality and dual inequalities
 assert sorted(p[1:])==list(range(1,n+1))
 value=sum(a[p[j]-1][j-1] for j in range(1,n+1))
 assert value==sum(u[1:])+sum(v[1:])
 assert all(u[i+1]+v[j+1]<=a[i][j] for i in range(n) for j in range(n))
 return value

def check(cert):
 h,m,typ,prof,samples,balance=cert
 assert h in range(13,24,2) and typ in ('loop','path')
 assert (1 if typ=='loop' else 2)<=m<=(3 if typ=='loop' or h==13 else 4)
 slots,tabs,target=options(h,m,typ,prof,samples,balance)
 assert sum(slots)==h
 caps=sorted(max((cap for cap,val in tab),default=0) for n,tab in zip(slots,tabs) for _ in range(n))
 if any(cap<label for cap,label in zip(caps,range(2,h+2))):return None,sum(map(len,tabs))
 assert samples and target>0
 mat=[]
 for n,tab in zip(slots,tabs):
  if not n:continue
  row=[max((val for cap,val in tab if cap>=label),default=None) for label in range(2,h+2)]
  mat.extend([row]*n)
 B=max(abs(v) for row in mat for v in row if v is not None)
 cost=[[2*h*B+1 if v is None else -v for v in row] for row in mat]
 bound=-hungarian_min(cost)
 assert bound<target,(h,m,typ,prof,bound,target)
 from fractions import Fraction
 return Fraction(bound,target),sum(map(len,tabs))

def main():
 path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('odd-wcut-certs.json.gz')
 certs=json.loads(gzip.decompress(path.read_bytes()) if path.suffix=='.gz' else path.read_text());seen=set();struct=0;worst=None;nopts=0;coverage={}
 for cert in certs:
  h,m,typ,prof,*_=cert;key=h,m,typ,tuple(prof);assert key not in seen;seen.add(key)
  bound,opts=check(cert);nopts+=opts;coverage[h,m,typ]=coverage.get((h,m,typ),0)+1
  if bound is None:struct+=1
  else:worst=bound if worst is None else max(worst,bound)
 for h in range(13,24,2):
  for typ in ('loop','path'):
   for m in range(1 if typ=='loop' else 2,(3 if typ=='loop' or h==13 else 4)+1):
    n=len(list(profiles((h+1)//2-m)));k=coverage.get((h,m,typ),0)
    if (typ=='loop' and (m>=2 or h>=21)) or (typ=='path' and (m>=3 or h==23)):assert k==n
    print(h,m,typ,k,n,'COMPLETE' if k==n else 'OPEN')
 print('PASS',len(seen),'profiles;',struct,'cap infeasibilities;',nopts,'options; worst',worst)
if __name__=='__main__':main()
