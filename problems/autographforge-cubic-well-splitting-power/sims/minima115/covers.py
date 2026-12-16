"""Deterministic connected-patch cover certificates for GP(8,3), GP(10,2)."""
from itertools import combinations
import json,sys
from pathlib import Path

def gp(p,t):
 n=2*p; a=[0]*n
 def edge(i,j): a[i]|=1<<j;a[j]|=1<<i
 for i in range(p):edge(i,(i+1)%p);edge(i,p+i);edge(p+i,p+(i+t)%p)
 assert all(x.bit_count()==3 for x in a)
 return a

def bits(m):
 while m:
  x=m&-m;m^=x;yield x.bit_length()-1

def mask(vs): return sum(1<<v for v in vs)

def conn_order(a,m):
 if not m:return []
 v=next(bits(m));order=[v];seen=1<<v
 while seen!=m:
  front=0
  for x in order:front|=a[x]
  front &= m&~seen
  if not front:return None
  v=next(bits(front));order.append(v);seen|=1<<v
 return order

def component_sizes(a,s):
 rem=((1<<len(a))-1)^s;out=[]
 while rem:
  c=f=rem&-rem
  while f:
   nb=0
   for v in bits(f):nb|=a[v]
   f=nb&rem&~c;c|=f
  rem^=c;out.append(c.bit_count())
 return sorted(out,reverse=True)

def cover(a,t):
 n=len(a);allm=(1<<n)-1
 dels=[mask(c) for c in combinations(range(n),5)]
 idx={s:i for i,s in enumerate(dels)}
 cands=[]
 for C in combinations(range(n),t):
  m=mask(C);order=conn_order(a,m)
  if order is None:continue
  covered=0
  for S in combinations(list(bits(allm^m)),5): covered |= 1<<idx[mask(S)]
  cands.append((m,order,covered))
 uncovered=(1<<len(dels))-1;chosen=[]
 while uncovered:
  m,order,b=max(cands,key=lambda z:(z[2]&uncovered).bit_count())
  hit=b&uncovered;assert hit
  chosen.append({'mask':m,'nodes':order,'count':len(order),'new':hit.bit_count()})
  uncovered^=hit
 print('n',n,'connected',len(cands),'cover',len(chosen),'first hits',[x['new'] for x in chosen[:10]],flush=True)
 # Add two large patches for q=0,1 and use actual strict threshold for every q.
 # Any singleton deletion is avoided by its own connected complement.  A
 # smaller number suffice: two complementary-root exclusions do not necessarily
 # cover every singleton; simply add all n complements, exact and transparent.
 large=[]
 for v in range(n):
  m=allm^(1<<v);o=conn_order(a,m);assert o is not None
  large.append({'mask':m,'nodes':o,'count':len(o),'new':0})
 chosen=large+chosen
 # Verify all 0..5 subsets with exact source threshold.
 tested=0
 for q in range(6):
  for S in combinations(range(n),q):
   s=mask(S);assert any(not s&x['mask'] and x['count']>(n-q+1)//2 for x in chosen)
   tested+=1
 print('cover all 0..5',tested,flush=True)
 return chosen

def power(a):
 n=len(a);allm=(1<<n)-1
 for D in combinations(range(n),2):
  b=mask(D)
  for v in D:b|=a[v]
  initial=b;trace=[]
  while b!=allm:
   for v in bits(b):
    w=a[v]&~b
    if w and not w&(w-1):
     trace.append([v,w.bit_length()-1]);b|=w;break
   else:break
  if b==allm:return {'seeds':list(D),'initial':list(bits(initial)),'trace':trace}
 raise AssertionError('no power pair')

def main():
 data={}
 for p,t,patch in [(8,3,8),(10,2,10)]:
  a=gp(p,t);n=len(a);P=cover(a,patch);D=power(a);print('power',D,flush=True)
  census=[];upper=None
  for q in range(7):
   m=n;arg=[]
   for S in combinations(range(n),q):
    mx=component_sizes(a,mask(S))[0]
    if mx<m:m=mx;arg=list(S)
   census.append({'q':q,'min_largest':m,'argmin':arg,'threshold':(n-q+1)//2})
   if m<=(n-q+1)//2:upper=arg;break
  print('census',census,flush=True)
  data[str(n)]={'p':p,'t':t,'adj':a,'patterns':P,'power':D,'census':census,'separator':upper}
 Path('covers.json').write_text(json.dumps(data,indent=2)+'\n')
if __name__=='__main__':main()
