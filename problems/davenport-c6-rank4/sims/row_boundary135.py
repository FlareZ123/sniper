"""Exact Laurent certificates for the two-large-row mass-p boundary exclusion.
Python standard library only. Integer identities, with no field or H-label census.
"""
from collections import defaultdict
from pathlib import Path
import json

def clean(a): return {k:v for k,v in a.items() if v}
def add(a,b):
 c=defaultdict(int,a)
 for k,v in b.items():c[k]+=v
 return clean(c)
def scale(a,n):return clean({k:v*n for k,v in a.items()})
def mul(a,b):
 c=defaultdict(int)
 for e,u in a.items():
  for f,v in b.items():c[tuple(x+y for x,y in zip(e,f))]+=u*v
 return clean(c)
def sub(a,b):return add(a,scale(b,-1))
def sh(a,e):return {tuple(x+y for x,y in zip(k,e)):v for k,v in a.items()}
def prod(*args):
 a={(0,0,0,0):1}
 for b in args:a=mul(a,b)
 return a
one={(0,0,0,0):1}
x={(1,0,0,0):1};y={(0,1,0,0):1};z={(0,0,1,0):1};r={(0,0,0,1):1}
EXPECTED={
 'boundary_rb':prod(sub(x,z),sub(y,one),sub(sub(x,y),one)),
 'boundary_rc':prod(sub(x,y),sub(z,one),sub(add(x,y),one)),
 'row_x_y':sh(prod(sub(r,one),sub(x,y)),(0,-1,0,0)),
 'row_y_1':scale(sh(prod(x,sub(r,one),sub(y,one)),(0,-1,0,0)),-1),
 'row_z_1':scale(sh(prod(sub(r,one),sub(z,one)),(0,0,-1,0)),-1),
 'row_sum':scale(sh(prod(sub(r,one),sub(add(x,y),z)),(0,0,-1,0)),-1),
 'boundary_outside_xy':scale(sh(prod(sub(r,one),sub(x,y)),(0,-1,0,0)),-1),
 'boundary_outside_y1':sh(prod(x,sub(r,one),sub(y,one)),(0,-1,0,0)),
 'boundary_outside_sum':scale(sh(prod(sub(r,one),sub(add(x,y),one)), (0,0,-1,0)),-1),
}

def hit(w,g):return (w&g).bit_count()%2

def check(data):
 E=tuple(data['E']);assert E==(4,5,6,8)
 U=tuple(g for g in range(4,16)if g not in E)
 names=[];nrows=0
 for c in data['certificates']:
  name=c['name'];names.append(name);cap=c['cap'];eff=c['mode']=='effective';j=c['outlier'];left=defaultdict(int);right=defaultdict(int)
  for v,d,b,a,e in c['rows']:
   assert len(d)==len(e)==4 and all(isinstance(q,int)for q in d+e)
   assert 0<=v<16 and all(-k<=t<=k+1 for t,k in zip(d,cap))
   assert b in(0,1) and isinstance(a,int)
   if eff:assert e[2]>=0 and e[3]==0
   else:assert 0<=cap[j]+d[j]-b<=2*cap[j] and e[3]>=0
   Q=set(c['Q0'])^set(g for g in U if hit(v,g));assert sum(d)+len(Q)==3
   gaps=[sum(hit(w,g)*(1-2*(g in Q))for g in U)+sum(hit(w,g)*(1-2*t)for g,t in zip(E,d))for w in range(16)]
   assert min(gaps)==0;right[tuple(e)]+=a;nrows+=1
   for w,G in enumerate(gaps):
    if G:continue
    ds=tuple(1-t if hit(w,g)else t for g,t in zip(E,d));s=sum(ds);assert s<=0
    if eff:assert ds[3]in(0,1)
    if s<-1:continue
    bb=0 if eff else (1-b if hit(w,E[j])else b)
    ex=tuple(e[i]+(ds[i+1]if i<3 else bb)for i in range(4));idx=v^w
    if s==-1:left[idx,0,ex]+=a;continue
    left[idx,1,ex]+=a
    if eff:
     for k in range(2):left[idx,2+k,ex]+=a*ds[k]
     if ds[3]:
      fx=tuple(t-(1 if i==2 else 0)for i,t in enumerate(ex));assert fx[2]>=0
      left[idx,4,fx]+=a
    else:
     for k in range(3):left[idx,2+k,ex]+=a*ds[k]
     if bb:
      fx=ex[:3]+(e[3],);left[idx,5,fx]+=a
  assert not clean(left),(name,clean(left))
  assert clean(right)=={tuple(e):a for e,a in c['rhs']},name
  assert clean(right)==EXPECTED[name],(name,clean(right),EXPECTED[name])
 assert len(names)==len(set(names))==9 and set(names)==set(EXPECTED)
 print(f'PASS: {len(names)} integer Laurent certificates, {nrows} actual-position profiles, {16*nrows} exact gaps; effective scalar may be zero; outlier scalar may be zero')
 return nrows
if __name__=='__main__':check(json.loads(Path(__file__).with_suffix('.json').read_text()))
