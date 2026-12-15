#!/usr/bin/env python3
"""Search for a capped-run recursive coatom-order strategy.
Only a search: verify_smith30.py supplies the independent unbounded proof check.
"""
from functools import lru_cache as memo
from itertools import product,groupby
from pathlib import Path
import json,sys,time
from verify_smith30 import CAP, runs, clip, safe, alltypes

def canon(w):return w if '21' in w else '0'*len(w)
@memo(None)
def coat(w):return tuple(dict.fromkeys(canon(w[:i]+w[i+1:]) for i in range(len(w))))
@memo(None)
def pats(w):
 if not w:return frozenset({''})
 return frozenset({w})|frozenset().union(*(pats(c) for c in coat(w)))
@memo(None)
def signature(w):
 c=coat(w);n=len(c);pc=[pats(a) for a in c];C=[coat(a) for a in c];z=[set(a) for a in C];out=[]
 for i,a in enumerate(c):
  q=[]
  for x in pc[i]:
   if not x or x==a:continue
   m=0;good=0
   for j in range(n):
    if i!=j and x in pc[j]:
     m|=1<<j
     if any(x in pats(v) for v in z[i]&z[j]):good|=1<<j
   if m!=good:q.append((m,good))
  q=set(q);ok=0
  for e in range(1<<n):
   if e>>i&1:continue
   if all(not e&m or e&g for m,g in q):ok|=1<<e
  r=tuple(sum(1<<k for k,b in enumerate(C[i]) if b in z[j]) for j in range(n))
  out.append((ok,r))
 return tuple(out)

def expansions(w):
 rs=runs(w)
 for e in product(*[range(n,n+2) if n==CAP else (n,) for _,n in rs]):
  yield ''.join(a*i for (a,_),i in zip(rs,e))

def abstract():
 D={};cnt=0;st=time.time()
 for w in sorted(alltypes(),key=lambda w:(len(w),w)):
  cc=coat(w);n=len(cc);ok=[(1<<(1<<n))-1]*n;trans=[set() for _ in cc]
  for v in expansions(w):
   assert safe(v)
   cv=coat(v);sig=signature(v);assert len(cv)==n
   for i,c in enumerate(cv):
    ok[i]&=sig[i][0];t=clip(c) if '21' in c else '0';trans[i].add((t,sig[i][1]))
   cnt+=1
  D[w]=(ok,trans)
  if len(D)%100==0:print('abstract',len(D),cnt,time.time()-st,flush=True)
 return D

def solve(D):
 viable={w:set(range(1<<len(aa))) for w,(aa,_) in D.items()};st=time.time();it=0
 while True:
  killed=0;orders={}
  for w,(ok,trans) in D.items():
   n=len(ok);full=(1<<n)-1;allowed=[0]*n
   for i in range(n):
    a=ok[i]
    while a:
     b=a&-a;e=b.bit_length()-1;a-=b;good=True
     for t,maps in trans[i]:
      if t=='0':continue
      r=0;z=e
      while z:
       b2=z&-z;j=b2.bit_length()-1;z-=b2;r|=maps[j]
      if r not in viable[t]:good=False;break
     if good:allowed[i]|=b
   def order(r):
    @memo(None)
    def go(e):
     if e==full:return ()
     L=(r&~e) or (full&~e)
     while L:
      b=L&-L;L-=b;i=b.bit_length()-1
      if allowed[i]>>e&1:
       tail=go(e|b)
       if tail is not None:return (i,)+tail
     return None
    return go(0)
   for r in sorted(viable[w]):
    o=order(r)
    if o is None:viable[w].remove(r);killed+=1
    else:orders[(w,r)]=o
  it+=1;print('it',it,'killed',killed,'viable',sum(map(len,viable.values())),'emptybad',sum(0 not in v for v in viable.values()),'sec',time.time()-st,flush=True)
  if not killed:return viable,orders

def main():
 out=Path(sys.argv[1] if len(sys.argv)>1 else 'smith-certificate.json');D=abstract();v,o=solve(D)
 assert all(0 in s for s in v.values())
 todo=[(w,0) for w in D];seen=set(todo)
 while todo:
  w,r=todo.pop();e=0
  for i in o[(w,r)]:
   for t,maps in D[w][1][i]:
    if t=='0':continue
    rr=0
    for j in range(len(maps)):
     if e>>j&1:rr|=maps[j]
    if (t,rr) not in seen:seen.add((t,rr));todo.append((t,rr))
   e|=1<<i
 cert={w:{} for w in D}
 for w,r in seen:cert[w][str(r)]=o[(w,r)]
 out.write_text(json.dumps(cert,sort_keys=True,separators=(',',':'))+'\n');print('needed',len(seen),flush=True)
if __name__=='__main__':main()
