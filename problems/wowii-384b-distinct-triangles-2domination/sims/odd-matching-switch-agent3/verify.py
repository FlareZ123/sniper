"""Exact replay of odd matching maximum-cut profiles; standard library only.
See odd-matching-switch-agent3.md. Each certificate has
(h,m,profile,[(p,x,y,positive_integer_weight),...],[three signed integers]).
"""
from itertools import product
from functools import lru_cache
from math import comb,lcm
from fractions import Fraction
import json,gzip,sys
from pathlib import Path
C=lambda a,b:comb(a,b) if 0<=b<=a else 0

def profiles(q):
 for a,u,z,b in product(range(3),range(2),range(4),range(3)):
  if a+u+b>2 or a+u+z>2 or (u and z>1):continue
  for s in range(q-a-u-z+1):
   gmax=max(0,4-a-u-z-b)
   if u and s>2*b+1-z+2*min(1,gmax):continue
   if z and s>2*b+3-u-z+2*min(2,gmax):continue
   p=max(0,s-2*b)
   E=max(min(p,C(p,2)),3*(p-1)//2 if p>=2 else 0,2*p-4 if p>=2 else 0)
   if C(p,2)-E>3*(9-a-u-z-b):continue
   for t in range(min(q-1-b,2*a+u+2*z)+1):
    gt=a+u+z-b-1;slack=2*a+u+2*z-t
    if z==2 and a+u+b==2 and slack==0:continue
    gu=min(1,gmax,slack);gz=min(2,gmax,slack)
    if u and (gu<gt or s>2*b+1-z+2*gu):continue
    if z and (gz<gt or s>2*b+3-u-z+2*gz):continue
    if z==1 and not u and a+b==2 and gz<=1 and s>2*b+2+gz:continue
    if u and gu==gt and s>t+1-gt:continue
    if z and gz==gt and s>t+2-gt:continue
    if u+z:
     needu=max(0,gt,(s-2*b-(1-z)+1)//2)
     needz=max(0,gt,(s-2*b-(3-u-z)+1)//2)
     if u*needu+z*needz>slack:continue
    yield (a,u,z,b,s,t)

@lru_cache(None)
def ebound(n,heavy,exception,marked,used,minexception=0,guard=0):
 mx=0
 for j in range(min(n,heavy)+1):
  for k in range(minexception,min(n-j,exception)+1):
   if guard==1 and j==n:continue
   if guard==2 and j+k==n:continue
   v=n-j-k;deg=(2-used)*k+(1-used)*v
   ext=min(j+marked,2-used)*k+min(j+marked,1-used)*v
   add=min((deg+ext)//2,C(k+v,2)+(k+v)*(j+marked))
   mx=max(mx,C(j,2)+j*marked+add)
 return mx

@lru_cache(None)
def raw_options(h,m):
 q=(h+1)//2-m;A=q;B=q-1;rows=[[] for _ in range(9)]
 for side in range(2):
  own,opp=(A,B) if side==0 else (B,A)
  for i,c,p1,p2 in product(range(own),range(opp+1),range(m+1),range(m+1)):
   if c<i+(side==1) or p1+p2>m:continue
   e=p1+2*p2;d=i+c+e
   if d<3 or c+e<2:continue
   if c+e==2:
    if side==1:typ=5
    elif (i,c,e)==(1,2,0):typ=0
    elif (i,c,e)==(1,1,1):typ=1
    elif (i,c,e)==(2,2,0):typ=2
    else:raise AssertionError((i,c,e))
   elif i+e>=2:typ=3 if side==0 else 6
   else:typ=4 if side==0 else 7
   bal=(c,e,0) if side==0 else (-c,0,e)
   f=(A-1,B,m,i,c,p1,p2,0) if side==0 else (A,B-1,m,c,i,p1,p2,1)
   rows[typ].append((i,c,e,f,bal))
 for x,y,p1,p2 in product(range(A+1),range(B+1),range(m),range(m)):
  if p1+p2>=m:continue
  dm=p1+2*p2+1;d=x+y+dm
  if d<2:continue
  rows[8].append((x,y,dm,(A,B,m-1,x,y,p1,p2,2),(0,-x,-y)))
 return rows

def opts(h,m,prof):
 q=(h+1)//2-m;a,u,z,b,s,t=prof
 slots=[a,u,z,s,q-a-u-z-s,b,t,q-1-b-t,2*m];assert sum(slots)==h
 tabs=[]
 for typ,(n,rs) in enumerate(zip(slots,raw_options(h,m))):
  tab=[]
  if n:
   for i,c,e,f,bal in rs:
    if typ<5:
     cap=i*c+ebound(i,s-(typ==3),u+z-(typ in (1,2)),e,1,u+z-int(typ in (1,2)) if c==i else 0)+ebound(c,t,0,e,0)+C(e,2)
     cap=min(cap,C(i+c+e,2))
     if typ in (0,1):cap=min(cap,3)
     if typ==2:cap=min(cap,4 if u else 5 if z>=2 else 6)
     if c==i and i<u+z-int(typ in (1,2)):continue
    elif typ<8:
     if typ==6 and (a+u+z==0 or (c==i+1 and not a)):continue
     cap=i*c+ebound(i,t-(typ==6),0,e,1)+ebound(c,s,0 if c==i+1 else u+z,e,0,0,(2 if c==i+1 else 1) if typ==6 else 0)+C(e,2)
     cap=min(cap,C(i+c+e,2))
     if typ==5:cap=min(cap,3)
    else:
     cap=i*c+ebound(i,s,u+z,e,1)+ebound(c,t,0,e,1)+C(e,2)+1
     cap=min(cap,C(i+c+e,2)+1)
    if cap>=2:tab.append((min(h+1,cap),f,bal))
  tabs.append(tab)
 return slots,tabs

def capok(h,slots,tabs):
 caps=sorted(max((c for c,*_ in tab),default=0) for n,tab in zip(slots,tabs) for _ in range(n))
 return all(c>=r for c,r in zip(caps,range(2,h+2)))

@lru_cache(None)
def numerator(f,p,x,y):
 A,B,P,a,b,p1,p2,role=f;k=p1+p2
 pp=p-int(role==2);xx=x-int(role==0);yy=y-int(role==1)
 F=C(A-a,xx-a)*C(B-b,yy-b)*C(P-k,pp-k)
 if role!=2:
  F+=a*C(A-a,xx-a+1)*C(B-b,yy-b)*C(P-k,pp-k)
  F+=b*C(A-a,xx-a)*C(B-b,yy-b+1)*C(P-k,pp-k)
  F+=p1*C(A-a,xx-a)*C(B-b,yy-b)*C(P-k,pp-k+1)
 return F

def hungarian(a):
 n=len(a);u=[0]*(n+1);v=[0]*(n+1);p=[0]*(n+1);way=[0]*(n+1)
 for i in range(1,n+1):
  p[0]=i;j0=0;mn=[None]*(n+1);used=[False]*(n+1)
  while True:
   used[j0]=True;i0=p[j0];delta=None;j1=0
   for j in range(1,n+1):
    if used[j]:continue
    cur=a[i0-1][j-1]-u[i0]-v[j]
    if mn[j] is None or cur<mn[j]:mn[j]=cur;way[j]=j0
    if delta is None or mn[j]<delta:delta=mn[j];j1=j
   for j in range(n+1):
    if used[j]:u[p[j]]+=delta;v[j]-=delta
    elif mn[j] is not None:mn[j]-=delta
   j0=j1
   if p[j0]==0:break
  while j0:
   j1=way[j0];p[j0]=p[j1];j0=j1
 val=sum(a[p[j]-1][j-1] for j in range(1,n+1))
 assert sorted(p[1:])==list(range(1,n+1)) and val==sum(u[1:])+sum(v[1:])
 assert all(u[i+1]+v[j+1]<=a[i][j] for i in range(n) for j in range(n))
 return val

def certificate(h,m,slots,tabs,samples,balance):
 assert len(balance)==3 and all(type(v)==int for v in balance)
 q=(h+1)//2-m;den=[]
 for p,x,y,k in samples:
  assert all(type(v)==int for v in (p,x,y,k)) and 0<=p<=m and 0<=x<=q and 0<=y<q and p+x+y>q and k>0
  den.append(C(m,p)*C(q,x)*C(q-1,y)*(p+x+y-q))
 assert len(set(tuple(row[:3]) for row in samples))==len(samples)
 if not capok(h,slots,tabs):return None
 assert samples
 L=lcm(*den);weighted=[(p,x,y,k*(L//d)) for (p,x,y,k),d in zip(samples,den)]
 target=sum(row[3] for row in samples)*L
 mat=[]
 for n,tab in zip(slots,tabs):
  if not n:continue
  row=[None]*h
  for cap,f,bal in tab:
   val=sum(k*numerator(f,p,x,y) for p,x,y,k in weighted)+L*sum(x*y for x,y in zip(bal,balance))
   j=cap-2
   if row[j] is None or val>row[j]:row[j]=val
  for j in range(h-2,-1,-1):
   if row[j+1] is not None and (row[j] is None or row[j+1]>row[j]):row[j]=row[j+1]
  mat.extend([row]*n)
 B=max(abs(v) for row in mat for v in row if v is not None)
 cost=[[2*h*B+1 if v is None else -v for v in row] for row in mat]
 return Fraction(-hungarian(cost),target)

def check_records(records):
 certmap={}
 for h,m,prof,samples,balance in records:
  key=(h,m,tuple(prof));assert key not in certmap;certmap[key]=(samples,balance)
 used=set();counts=[];worst=None;nopts=0
 for h,m in product(range(13,24,2),range(1,4)):
  total=cap=cert=0;opens=[]
  for prof in profiles((h+1)//2-m):
   total+=1;key=(h,m,prof);slots,tabs=opts(h,m,prof);nopts+=sum(map(len,tabs))
   if not capok(h,slots,tabs):
    cap+=1
    if key in certmap:used.add(key)
    continue
   if key not in certmap:opens.append(prof);continue
   used.add(key);bound=certificate(h,m,slots,tabs,*certmap[key]);assert bound is not None and bound<1,(key,bound)
   cert+=1;worst=bound if worst is None else max(worst,bound)
  print(h,m,total,cap,cert,len(opens),flush=True);counts.append((h,m,total,cap,cert,opens))
 assert used==set(certmap),(len(used),len(certmap))
 print('PASS',sum(x[2] for x in counts),'profiles;',sum(x[3] for x in counts),'cap contradictions;',sum(x[4] for x in counts),'integer certificates;',sum(len(x[5]) for x in counts),'open profiles;',nopts,'options; worst',worst,flush=True)
 return counts
if __name__=='__main__':
 data=[]
 for path in sys.argv[1:]:
  p=Path(path);b=p.read_bytes();data+=json.loads(gzip.decompress(b) if p.suffix=='.gz' else b)
 check_records(data)
