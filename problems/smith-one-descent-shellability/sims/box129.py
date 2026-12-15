#!/usr/bin/env python3
"""Independent rectangular-corner certificate for Smith's Conjecture 4.4.
All symbolic capacities are affine integer forms; x_j >= 3 for capped runs.
No use of A30's verifier or formulas. Certificate order table only.
"""
from itertools import product, combinations
from functools import lru_cache as memo
from itertools import groupby
from pathlib import Path
import json,sys,time,collections

def run(w):return tuple((a,len(list(g))) for a,g in groupby(w))
def word(rs):return ''.join(a*n for a,n in rs)
def desc(w):return '21' in w
def canon(w):return w if desc(w) else '0'*len(w)
def safe(w):
 for pat in ('222111','221211'):
  j=0
  for a in w:
   if a==pat[j]:j+=1
   if j==len(pat):return False
 return True

def alltypes():
 for k in range(2,9):
  for start in ('1','2'):
   letters=[start if i%2==0 else ('2' if start=='1' else '1') for i in range(k)]
   for ls in product((1,2,3),repeat=k):
    w=word(zip(letters,ls))
    if desc(w) and safe(w):yield w

def aff_ge(a,b):
 # Capacity forms (mask of independently nonnegative excess variables, value at cap).
 return (b[0]&~a[0])==0 and a[1]>=b[1]

def aff_add(ls):
 m=0;c=0
 for a,b in ls:
  assert (m&a)==0
  m|=a;c+=b
 return m,c

def dom(a,b):return all(aff_ge(x,y) for x,y in zip(a,b))
def maximal(boxes):
 boxes=tuple(set(boxes));return tuple(a for a in boxes if not any(a!=b and dom(b,a) for b in boxes))

class T:
 def __init__(self,w):
  self.w=w;self.r=run(w);self.k=len(self.r)
  self.varmask=sum(1<<j for j,(_,n) in enumerate(self.r) if n==3)
  self.empty=(0,)*self.k
  self.c=self.children(self.empty)
  self.cc=tuple(self.children(v) for v in self.c)
  self.shapes=[('0',)]+[tuple(str(1+(s+j)%2) for j in range(k)) for k in range(2,self.k+1) for s in (0,1) if '21' in ''.join(str(1+(s+j)%2) for j in range(k))]
 @memo(None)
 def normalize(self,d):
  out=[]
  for j,((a,n),e) in enumerate(zip(self.r,d)):
   assert e<=n
   if n==e:continue
   v=(self.varmask&(1<<j),n-e)
   if out and out[-1][0]==a:
    b,old,idx=out.pop();out.append((a,aff_add([old,v]),idx))
   else:out.append((a,v,j))
  return tuple(out)
 @memo(None)
 def cword(self,d):return canon(''.join(a*n for a,(_,n),_ in self.normalize(d)))
 @memo(None)
 def rawchildren(self,d):
  out=[]
  for _,_,j in self.normalize(d):
   e=list(d);e[j]+=1;out.append(tuple(e))
  return tuple(out)
 @memo(None)
 def children(self,d):
  seen=set();out=[]
  for v in self.rawchildren(d):
   key=self.cword(v)
   if key not in seen:out.append(v);seen.add(key)
  return tuple(out)
 def compare(self,d,e):
  # Return true if equality status at cap is proved uniform by affine bounds.
  a,b=self.normalize(d),self.normalize(e);w,v=self.cword(d),self.cword(e)
  if len(w)!=len(v):return True
  if w.startswith('0') or v.startswith('0'):return True
  if tuple(x[0] for x in a)!=tuple(x[0] for x in b):return True
  if w==v:return tuple(x[1] for x in a)==tuple(x[1] for x in b)
  for (_,p,_),(_,q,_) in zip(a,b):
   if (aff_ge(p,q) and p[1]>q[1]) or (aff_ge(q,p) and q[1]>p[1]):return True
  return False
 def equality(self):
  c=self.rawchildren(self.empty);cc=tuple(set(v for u in c for v in self.rawchildren(u)))
  return [(a,b) for ds in (c,cc) for a,b in combinations(ds,2) if not self.compare(a,b)]
 @memo(None)
 def boxes(self,d,shape):
  a=self.normalize(d);k=len(a)
  if shape==('0',):
   return maximal([(aff_add([v for s,v,_ in a[:j] if s=='1']+[v for s,v,_ in a[j:] if s=='2']),) for j in range(k+1)])
  if not desc(self.cword(d)):return ()
  m=len(shape)
  if m>k:return ()
  out=[]
  for cuts in combinations(range(1,k),m-1):
   b=(0,)+cuts+(k,);ls=[]
   for j,s in enumerate(shape):
    vs=[v for letter,v,_ in a[b[j]:b[j+1]] if letter==s]
    if not vs:break
    ls.append(aff_add(vs))
   if len(ls)==m:out.append(tuple(ls))
  return maximal(out)
 @memo(None)
 def common(self,i,E):
  keys=set(self.cword(v) for j,ls in enumerate(self.cc) if E>>j&1 for v in ls)
  return tuple(v for v in self.cc[i] if self.cword(v) in keys)
 def childtypes(self,d):
  if not desc(self.cword(d)):return {'0'}
  out=set()
  for eps in product(*[(0,1) if n==3 else (0,) for a,n in self.r]):
   raw=''.join(a*(n+e-z) for (a,n),e,z in zip(self.r,eps,d))
   out.add(word((a,min(n,3)) for a,n in run(raw)))
  return out
 def verify_trans(self,cert):
  states=cert[self.w];n=len(self.c);assert '0' in states;edges=set()
  for R,order in states.items():
   R=int(R);assert 0<=R<1<<n and sorted(order)==list(range(n));E=0
   for i in order:
    assert R&~E==0 or R>>i&1
    z=set(self.common(i,E));rr=sum(1<<j for j,v in enumerate(self.cc[i]) if v in z)
    for t in self.childtypes(self.c[i]):
     assert t=='0' or str(rr) in cert[t],(self.w,R,i,E,t,rr)
    if E:edges.add((i,E))
    E|=1<<i
  return edges
 def check_edge(self,i,E):
  z=self.common(i,E);fails=[];ct=0
  for shape in self.shapes:
   A=self.boxes(self.c[i],shape)
   B=maximal([b for j,v in enumerate(self.c) if E>>j&1 for b in self.boxes(v,shape)])
   if not A or not B:continue
   W=maximal([b for v in z for b in self.boxes(v,shape)])
   for a in A:
    for b in B:
     ct+=1
     if not any(all(aff_ge(w,x) or aff_ge(w,y) for w,x,y in zip(c,a,b)) for c in W):
      fails.append((shape,a,b,W))
  return ct,fails

def main():
 p=Path(sys.argv[1] if len(sys.argv)>1 else 'smith-certificate.json');cert=json.loads(p.read_text());W=sorted(alltypes(),key=lambda w:(len(w),w));assert set(W)==set(cert)
 st=time.time();tot=collections.Counter();fail=[];eq=[]
 for h,w in enumerate(W):
  t=T(w);eb=t.equality();eq.extend((w,a,b) for a,b in eb);tot['eqfail']+=len(eb)
  edges=t.verify_trans(cert);tot['states']+=len(cert[w]);tot['edges']+=len(edges)
  for i,E in sorted(edges):
   ct,f=t.check_edge(i,E);tot['corners']+=ct;tot['failed_corners']+=len(f)
   fail.extend((w,i,E,*v) for v in f)
  # Clear memo caches, because methods are keyed by self.
  for fn in (T.normalize,T.cword,T.rawchildren,T.children,T.boxes,T.common):fn.cache_clear()
  if h%100==99 or h+1==len(W):print(h+1,dict(tot),time.time()-st,flush=True)
 Path('box_failures.json').write_text(json.dumps({'eq':eq,'corners':fail},separators=(',',':')))
 print('TOTAL',dict(tot),'time',time.time()-st,flush=True)
 assert not eq and not fail
 assert len(W)==1376 and tot['states']==7801 and tot['edges']==10631 and tot['corners']==864924
 print('PASS: all symbolic rectangular corners and state transitions')
if __name__=='__main__':main()
