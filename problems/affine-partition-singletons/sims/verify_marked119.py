#!/usr/bin/env python3
"""J=12 marked-normal extension of Agent 5; standard library only.
Run weighted_pencils30.cpp modes 1 12, 1 11, 1 10, 2 12, 3 12 to generate
unit.out, unit11.out, unit10.out, double.out, full2.out, respectively.
Usage: python verify_marked119.py marked119-j12.json [pencil_output_directory]
"""
from pathlib import Path
from itertools import combinations, product
from math import comb
import json,sys

BASE=Path(sys.argv[2]) if len(sys.argv)>2 else Path('.')
CERT=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('marked119-j12.json')
PAIR=list(combinations(range(6),2))

def profiles(total,slots=18,k=6):
 if total<0 or slots<0:return
 if k==1:
  if total<=slots:yield (total,)
  return
 for n in range(min(total//k,slots)+1):
  for p in profiles(total-n*k,slots-n,k-1):yield p+(n,)

def read(name):
 return {tuple(map(int,l.split()[1:7])) for l in (BASE/(name+'.out')).read_text().splitlines() if l.startswith('P ')}
unit=[read('unit'),read('unit11'),read('unit10')]
partial=read('double'); residual=read('full2')
assert list(map(len,unit))==[367,76,12]
assert len(partial)==17 and len(residual)==43
full={(18-sum(p),*p[:5]) for p in residual}
full|={(0,*p) for p in profiles(28,18,5) if sum(p)==18}
doubles=full|partial
assert len(full)==66 and len(doubles)==83

def features(t,p,q):
 return (1,*p,*(comb(x,2) for x in p),*(p[i]*p[j] for i,j in PAIR),*(int(t==i) for i in range(3)),*(t*x for x in p),
         sum(q),comb(sum(q),2),*q[1:],*(t*x for x in q[1:]),*(p[i]*q[j] for i in range(6) for j in range(1,6)))

def columns():
 for t in range(3):
  pp=list(profiles(12)) if t==0 else sorted(unit[0]|{p for p in profiles(29) if sum(p)==18}) if t==1 else sorted(doubles)
  for p in pp:
   assert sum((i+1)*p[i] for i in range(6))==12+17*t and sum(p)<=18
   if (t==0 and sum(p)<3) or sum(p[:5])==0:continue
   for mid in product(*(range(p[j]+1) for j in range(1,5))):
    q=(0,*mid,p[5]); n=sum(q)
    if n>(1 if t==0 else 2 if t==1 else 11):continue
    if t==1:
     p2=tuple(p[i]-q[i]+(q[i+1] if i<5 else 0) for i in range(6))
     assert sum((i+1)*p2[i] for i in range(6))==29-n
     if sum(p2)!=18 and p2 not in unit[n]:continue
    yield t,n,features(t,p,q)

def minmark(v):
 return v+2 if v<=4 else 2

def normal_histograms(v,b):
 # Direct enumeration via W=250 and sum i*(6-i)*h_i=608-34*v.
 E=608-34*v
 for h6 in range(min(24,b)+1):
  for h5 in range((250-6*h6)//5+1):
   for h4 in range((250-6*h6-5*h5)//4+1):
    R=250-6*h6-5*h5-4*h4
    # 5R-E'=2h2+6h3
    D=5*R-(E-5*h5-8*h4)
    if D<0:continue
    for h3 in range(min(R//3,D//6)+1):
     q=D-6*h3
     if q%2:continue
     h2=q//2;h1=R-3*h3-2*h2
     if h1<0:continue
     h=(h1,h2,h3,h4,h5,h6)
     assert sum((i+1)*x for i,x in enumerate(h))==250
     assert sum((i+1)*(5-i)*x for i,x in enumerate(h))==E
     if sum(h[:5])>=34 and sum(h)>=56 and sum(h[minmark(v)-1:])>=b:yield h

def rhs(v,h,bv):
 return (307,*(18*x for x in h),*(comb(x,2) for x in h),*(h[i]*h[j] for i,j in PAIR),259+v,48-2*v,v,*((i+3)*h[i] for i in range(6)),
         18*sum(bv),comb(sum(bv),2),*(18*x for x in bv[1:]),*((i+3)*bv[i] for i in range(1,6)),*(h[i]*bv[j]+(17*bv[j] if i==j else 0) for i in range(6) for j in range(1,6)))

def dot(x,y):
 assert len(x)==len(y)
 return sum(a*b for a,b in zip(x,y))

def max_rhs(v,b,y):
 # For a fixed h, all mark variables occur linearly once b=sum(b_j) is fixed.
 # Assign marks to classes in decreasing order of their coefficient.
 best=None; n=0
 for h in normal_histograms(v,b):
  n+=1
  # Feature positions: base 0:37, aggregate 37:39, q 39:44,
  # t*q 44:49, p_i*q_j 49:79 (i=0..5,j=1..5).
  coefficients=[18*y[38+j]+(j+3)*y[43+j]+sum((h[i]+17*(i==j))*y[48+i*5+j] for i in range(6)) for j in range(1,6)]
  bv=[0]*6;bv[5]=h[5];left=b-h[5]
  for j in sorted(range(minmark(v)-1,5),key=lambda j:-coefficients[j-1]):
   bv[j]=min(left,h[j]);left-=bv[j]
  assert left==0
  value=dot(y,rhs(v,h,bv))
  best=value if best is None else max(best,value)
 return best,n

def main():
 data=json.loads(CERT.read_text());C=list(columns())
 assert len(C)==7040 and [sum(t==i for t,_,_ in C) for i in range(3)]==[141,597,6302]
 assert len(data)==11 and {x['v'] for x in data}==set(range(2,13))
 expected=[(27840,566,0,-14526),(23453,496,0,-7278),(2446,389,0,-6583),(15198,2263,0,-10185),(10938,3056,18,-3752),(7261,3927,89,-20460),(4334,4788,0,-5832),(2099,5570,0,-1534),(640,6206,0,-23359),(84,6687,0,-67339),(1,7040,0,-126487)]
 for x in sorted(data,key=lambda x:x['v']):
  v,js,y=x['v'],x['js'],x['y'];b=v+5
  assert js==[6] and len(y)==79 and all(type(z)==int for z in y)
  vals=[dot(y,c) for t,n,c in C if (t!=2 or n<=v-1) and n<=b and not any(c[39:39+minmark(v)-2])]
  lo=min(vals);hi,nh=max_rhs(v,b,y)
  assert lo>=0 and hi<0,(v,lo,hi)
  assert (nh,len(vals),lo,hi)==expected[v-2],(v,nh,len(vals),lo,hi)
  print('PASS',v,'H',nh,'C',len(vals),'lo/hi',lo,hi,flush=True)
if __name__=='__main__':main()
