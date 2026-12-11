#!/usr/bin/env python3
"""Exact parity split, inverse-hull and terminal rectangle filters.
Input the concatenation of the two q2p-affine-finite9.cpp runs.
Output the 26 small parity splits for census-parity9.cpp.
"""
import sys,hashlib
from pathlib import Path
from collections import Counter
from functools import lru_cache
@lru_cache(None)
def G(p,a,b,u):
 return min(a*b,min(a,b)*u,a*b-max(k*(min(p,a+b-k)-u) for k in range(min(a,b)+1)))
def support(p,a,b):return min(p,a+b-1) if min(a,b)>0 else 0
def splits(q,b,c,s,t):
 p=q//2
 for c0 in range((c+1)//2,min(c,p)+1):
  c1=c-c0
  if c1>p:continue
  for b0 in range(max(0,b+c1-p),min(b,p-c0)+1):
   b1=b-b0;a0,a1=b0+c0,b1+c1
   even=max(support(p,a0,b0),support(p,a1,b1))
   odd=max(support(p,a0,b1),support(p,a1,b0))
   for s0 in range(max(even,s-p+1),min(p-1,s-odd)+1):
    s1=s-s0;u0,u1=p-s0,p-s1
    if c0 and min(c0,u0)+min(c1,u1)<t:continue
    if c1 and min(c1,u0)+min(c0,u1)<t:continue
    if c0*t>G(p,c0,c0,u0)+G(p,c0,c1,u1):continue
    if c1*t>G(p,c1,c1,u0)+G(p,c0,c1,u1):continue
    yield b0,b1,c0,c1,s0,s1
def inverse_excludes(p,sp,t):
 b=sp[:2];c=sp[2:4];s=sp[4:];a=tuple(b[i]+c[i] for i in range(2))
 for i in range(2):
  for j in range(2):
   if not(b[i] and c[i] and b[j]):continue
   e=s[i^j]-a[i]-b[j]+1
   assert e>=0
   if e>2 or (e==2 and p<53):continue
   if min(a[i],b[j],p-s[i^j])<e+3:continue
   if t>c[1-j]+(3 if i==j else 4)*e+1:return True
 return False
def hull(p,a,b,u,e):
 if e==0:return min(a,b,u)>=2
 if e==1:return min(a,b,u)>=4
 if e==2:return p>=53 and min(a,b,u)>=5
 X=2*1963*p-9253*(20*e+33)
 return min(a,b,u)>=9*(e+2) and X>=0 and X*X>=9253**2*(8*e+9)
def hull_excludes(row,sp):
 q,B,C,S,t,ell=row;p=q//2;b=sp[:2];c=sp[2:4];s=sp[4:];a=tuple(b[i]+c[i] for i in range(2));u=(p-s[0],p-s[1])
 for i in range(2):
  for j in range(2):
   if not(b[i] and c[i] and b[j]):continue
   e=s[i^j]-a[i]-b[j]+1
   if hull(p,a[i],b[j],u[i^j],e) and t>min(c[1-i],u[1])+e+1:return True
 return False
data=Path(__file__).with_name("composite-mixed-terminal-finite37.py").read_bytes()
assert hashlib.sha1(("blob %d\0"%len(data)).encode()+data).hexdigest()=="3ed703225bddbfe0637747ecaacc3f93768cab60"
source=data.decode();old="ceildiv(s*D,17*B)"
assert source.count(old)==1
source=compile(source.replace(old,"(4*D-17)*s//(68*B)+1"),"A37 affine finite","exec")
@lru_cache(None)
def load(q):
 orig=sys.argv[:];sys.argv=["A37",str(q)]
 d={"__name__":"library"};exec(source,d);sys.argv=orig
 return d["close"]
@lru_cache(None)
def rect(row):
 q,b,c,s,t,e=row
 return load(q)((b,b,c,c,s,s))
N=Counter();out=[];rowset=set();hullrowset=set();reason=Counter()
for l in sys.stdin:
 if not l.startswith("ROW "):continue
 row=tuple(map(int,l.split()[1:]));q,b,c,s,t,e=row
 N["rows"]+=1
 for sp in splits(q,b,c,s,t):
  N["splits"]+=1
  if inverse_excludes(q//2,sp,t):continue
  N["old_inverse_survivors"]+=1
  if hull_excludes(row,sp):continue
  N["hull_survivors"]+=1
  hullrowset.add(row)
  r=rect(row)
  if r is not None:continue
  N["rect_survivors"]+=1
  rowset.add(row);out.append((row,sp));print("BAD",*row,*sp)
for row in hullrowset:reason[rect(row)]+=1
print(N,"distinct hull rows",len(hullrowset),"rectangle reasons",reason,"final distinct rows",len(rowset),file=sys.stderr)
assert N=={"rows":1381,"splits":31481,"old_inverse_survivors":378,"hull_survivors":100,"rect_survivors":26}
assert len(hullrowset)==67 and len(rowset)==16 and {r[0] for r in rowset}=={34,38,46}
