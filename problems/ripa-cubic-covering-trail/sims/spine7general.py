from itertools import product, permutations, combinations
from fractions import Fraction as F
from math import gcd
import json
from collections import Counter
G=list(product(range(4),repeat=3))
def inside(p):return all(0<=x<=3 for x in p)
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def add(a,b,k=1):return tuple(x+k*y for x,y in zip(a,b))
def cross(a,b):return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
lines=set()
for a,b in combinations(G,2):
 d=sub(b,a);g=gcd(*d);d=tuple(x//g for x in d)
 while inside(add(a,d,-1)):a=add(a,d,-1)
 lines.add((a,d))
rowpts={}
for z,r in product((0,3),range(4)):
 a=(r,0,z) if z==3 else (0,r,z);d=(0,1,0) if z==3 else (1,0,0)
 pts=set()
 for b,e in lines:
  c=cross(d,e)
  if c==(0,0,0) or sum(x*y for x,y in zip(sub(b,a),c)):continue
  k=next(i for i in range(3) if c[i]);t=F(cross(sub(b,a),e)[k],c[k]);pts.add(add(a,d,t))
 for side in range(2):rowpts[z,r,side]={p for p in pts if (p[1 if z==3 else 0]>=3 if side else p[1 if z==3 else 0]<=0)}
opts={}
for X,Y,ts,bs in product(range(4),range(4),range(2),range(2)):
 apts=rowpts[3,X,ts];bpts=rowpts[0,Y,bs];dd={}
 for x,y,z in product(range(4),range(4),(1,2)):
  a=(X,F(3*y-(3-z)*Y,z),3);b=(F(3*x-z*X,3-z),Y,0)
  if a not in apts or b not in bpts:continue
  m=0
  for j in (1,2):
   p=tuple(F((3-j)*b[k]+j*a[k],3) for k in range(3))
   if inside(p) and all(x.denominator==1 for x in p):
    xx,yy,zz=map(int,p);m|=1<<(16*xx+4*yy+zz)
  assert m;dd[m]=(a,b)
 for a in sorted(apts):
  if 0 in dd:break
  for b in sorted(bpts):
   m=0
   for j in (1,2):
    p=tuple(F((3-j)*b[k]+j*a[k],3) for k in range(3))
    if inside(p) and all(x.denominator==1 for x in p):
     xx,yy,zz=map(int,p);m|=1<<(16*xx+4*yy+zz)
   if not m:dd[0]=(a,b);break
 opts[X,Y,ts,bs]=sorted(dd.items(),key=lambda x:-x[0].bit_count())
print('options',sum(map(len,opts.values())), 'max',max(map(len,opts.values())),flush=True)
spines={};valid=0
for t in permutations(range(4)):
 if t[0]>1:continue
 for b in permutations(range(4),3):
  rows=[t[0],b[0],t[1],b[1],t[2],b[2],t[3]]
  outer=0
  for i,r in enumerate(rows):
   outer|=sum(1<<(16*p[0]+4*p[1]+p[2]) for p in [(r,j,3) if i%2==0 else (j,r,0) for j in range(4)])
  for side in product(range(2),repeat=7):
   if side[0]!=0:continue
   options=[]
   for i in range(6):
    if i%2==0:key=(rows[i],rows[i+1],1-side[i],side[i+1])
    else:key=(rows[i+1],rows[i],side[i+1],1-side[i])
    options.append([(m,a,b) if i%2==0 else (m,b,a) for m,(a,b) in opts[key]])
   maxs=[0]*7
   for i in reversed(range(6)):maxs[i]=maxs[i+1]+max(m.bit_count() for m,*_ in options[i])
   if maxs[0]<9:continue
   first=(16*rows[0]+4*side[0]*3+3,16*rows[0]+4*(1-side[0])*3+3)
   last=(16*rows[-1]+4*side[-1]*3+3,16*rows[-1]+4*(1-side[-1])*3+3)
   def rec(i,m,verts):
    global valid
    if m.bit_count()+maxs[i]<9:return
    if i==6:
     valid+=1;k=(m|outer,first,last)
     if k not in spines:spines[k]=verts
     return
    for n,a,b in options[i]:
     if (m|n).bit_count()+maxs[i+1]>=9:rec(i+1,m|n,verts+[a,b])
   rec(0,0,[])
print('valid',valid,'unique',len(spines),flush=True)
print('coverage',Counter(m.bit_count() for m,*_ in spines),flush=True)
assert valid==1107686 and len(spines)==651669
with open('/tmp/spines7general.txt','w') as f,open('/tmp/spines7general.jsonl','w') as j:
 for (m,first,last),verts in sorted(spines.items(),key=lambda x:-x[0][0].bit_count()):
  print(m,*first,*last,file=f);print(json.dumps([[str(x) for x in p] for p in verts]),file=j)
