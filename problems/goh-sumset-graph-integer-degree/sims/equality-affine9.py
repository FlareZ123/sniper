#!/usr/bin/env python3
"""Exact finite equality sieve for admissible orders 20..999.
Stdout: six rows for the literal equality census."""
from math import gcd
from functools import lru_cache
from collections import Counter
import hashlib,sys
from pathlib import Path
here=Path(__file__).parent
def pinned(name,sha):
 data=(here/name).read_bytes()
 assert hashlib.sha1(("blob %d\0"%len(data)).encode()+data).hexdigest()==sha
 return data.decode()
@lru_cache(None)
def divs(q):return [j for j in range(1,q+1) if q%j==0]
@lru_cache(None)
def K(q,x,y):return min(((x+j-1)//j+(y+j-1)//j-1)*j for j in divs(q))
@lru_cache(None)
def T(q,x,y,k):
 assert 1<=k<=min(x,y)
 if k==1:return K(q,x,y)
 cap=q if q%2 else q//2
 mu=max(j for j in divs(q) if j<cap)
 ans=k*(x+y)-(4*k*k-2*k)//3
 for j in divs(q)[1:]:
  if j<=k:continue
  r=(x-k+j)//j;v=(y-k+j)//j
  if r*j>x+j-k-1 or v*j>y+j-k-1 or r+v-1>q//j:continue
  d=max(0,x-r*j)+max(0,y-v*j)
  rho=max(0,r*j-x)+max(0,v*j-y)
  if d>=k or rho+k>=j:continue
  val=max(k*(x+y-j),k*(x+y-k)-(k-d)*(j-rho-k),k*(r+v-1)*j)
  ans=min(ans,val)
 return max(k*max(x,y),k*min(cap,x+y-k)-mu*mu//4,ans)
def rows(q):
 for s in range(1,q):
  x=(4*q-17)*s
  if x%68:continue
  M=x//68
  for b in range(q//17+1,(s-1)//2+1):
   if M%b:continue
   t=M//b
   if not 0<t<=q-s:continue
   for c in range(t+1,s-2*b+2):
    yield q,b,c,s,t,s-2*b-c+1
def first(row):
 q,b,c,s,t,e=row;u=q-s;g=c-t;L=K(q,c,c)
 if (L-1)*max(0,2*t-u)>c*(c-1):return 'R'
 if any(T(q,c,c,k)>k*u+c*g for k in range(1,c+1)):return 'CC'
 if 2*t-u>g:
  if any(2*T(q,b,c,k)>max(k,2*g)*(q-L) for k in range(1,min(b,c)+1)):return 'BP'
 for l in range(g+1,c+1):
  for k in range(max(1,g,(2*g*(l-g)+l-1)//l),min(b,c)+1):
   if k*T(q,c,c,l)+2*(l-g)*T(q,b,c,k)>l*k*q:return 'W'
 return None
def cd(x,j):return (x+j-1)//j
def X(b,j):return 2*b-1 if j==1 else (2*cd(b+1,j)-1)*j
def Y(b,c,k):return b+c-1 if k==1 else max(b+c-(k==2),(cd(b+1,k)+cd(c,k)-1)*k)
def disjoint(q,b,c,s,t):
 J=divs(q)
 for j in J:
  if 2*j>=q:continue
  for k in J:
   if 2*k>=q or j*k>q:continue
   if X(b,j)+Y(b,c,k)>s:continue
   L=min((2*cd(c,d)-1)*d for d in J if 2*d!=q)
   if (L-1)*max(0,2*t-(q-s))<=c*(c-1):return True
   if q%2:continue
   n=q//2
   if c>n:continue
   if t<=n-c-(3*b+1)//2+2*(n//17):return True
   if n%j==0 and n%k==0 and j*k<=n and t<=n-X(b,j):return True
 return False
src=pinned("composite-mixed-terminal-finite37.py","3ed703225bddbfe0637747ecaacc3f93768cab60")
old="ceildiv(s*D,17*B)"
assert src.count(old)==1
src=compile(src.replace(old,"ceildiv((4*D-17)*s,68*B)"),"A37 equality finite","exec")
N=Counter();M=Counter();bad=[];dis=[]
for q in range(20,1000):
 if q%4==0 or gcd(q,15015)>1:continue
 T.cache_clear();K.cache_clear();close=None
 for row in rows(q):
  N['all']+=1
  q,b,c,s,t,e=row
  if e==0:N['critical']+=1;continue
  if q>=239 and e>=min(b-1,t-1):N['high']+=1;continue
  r=first(row)
  if r:N[r]+=1;continue
  N['survivors']+=1
  if disjoint(q,b,c,s,t):dis.append(row);M['disjoint_possible']+=1
  if t>s-b-c:M['not_overlap']+=1;continue
  if e>=min(b-1,t-1):bad.append(row);M['high_small']+=1;continue
  if close is None:
   argv=sys.argv[:];sys.argv=['A37',str(q)];d={'__name__':'library'}
   exec(src,d);sys.argv=argv;close=d['close']
  r=close((b,b,c,c,s,s));M[r]+=1
  if r is None:bad.append(row)
print(N,M,'disjoint',dis,'bad',bad,file=sys.stderr)
assert N=={'all':116469,'R':52973,'BP':34089,'CC':14101,'survivors':10999,'critical':2651,'W':1656}
assert M=={'not_overlap':5609,'terminal-start':2828,'terminal-sliced':1049,'full-Y':544,'mixed-terminal-W':539,'BP':236,'W':191,None:3}
assert not dis and bad==[(34,7,6,20,5,1),(34,7,8,24,6,3),(34,7,9,24,6,2)]
p=pinned("parity-affine-filter9.py","1f9ce29deee5733155a075d9259fc289bc1bff25")
sep="data=Path(__file__).with_name("
assert p.count(sep)==1
d={};exec(p.split(sep)[0],d)
P=Counter()
for row in bad:
 q,b,c,s,t,e=row
 assert s-q//2<b+(t+1)//2-(q//2)//17
 for sp in d['splits'](q,b,c,s,t):
  P['splits']+=1
  if d['inverse_excludes'](q//2,sp,t):continue
  P['old']+=1
  if d['hull_excludes'](row,sp):continue
  P['hull']+=1;print('BAD',*row,*sp)
print(P,file=sys.stderr)
assert P=={'splits':35,'old':18,'hull':6}
