# Exact family closure for principal-safe separable tops.
from rooted_binary_rank5_agent30 import *
from nonmonotone_spine_agent30 import monotone, expansions, interleave
from hookfamily30 import hook, hook_family
from itertools import permutations, product
from collections import Counter

DOUBLE={(2,3,1,5,6,4),(3,1,2,6,4,5),(3,2,1,6,5,4)}
DOUBLE.update(tuple(7-x for x in p) for p in list(DOUBLE))
@lru_cache(None)
def principal_safe(t):return not bool(DOUBLE&pat(t))

def groups(t,mobile):
 q=root_sign(t);bs=signblocks(t,q);blocks=[];seg=[]
 for i,b in enumerate(bs):
  if len(b)>=3 and i!=mobile:
   if seg:blocks.append((False,cat(seg,q)));seg=[]
   blocks.append((True,b))
  else:seg.append(b)
 if seg:blocks.append((False,cat(seg,q)))
 return q,tuple(blocks)

@lru_cache(None)
def family(s,t):
 if s==t:return ((),)
 if len(t)<2:return (tuple(co(t)),)
 assert principal_safe(t),t
 q=root_sign(t);bs=signblocks(t,q)
 nonmono=[i for i,b in enumerate(bs) if not monotone(b)]
 choices=([None] if len(nonmono)<=1 else [])+[i for i in nonmono if bs[i] in (hook(len(bs[i])-1,0,q),hook(len(bs[i])-1,1,q))]
 assert choices and len(nonmono)<=2,(t,bs,nonmono)
 out=set()
 for h in choices:
  q,blocks=groups(t,h);bs2=tuple(b for _,b in blocks);lg=[];special=[];sm=[]
  for i,(big,b) in enumerate(blocks):
   v=mandatory(s,bs2,i,q)
   if big:
    opts=tuple(tuple(lift(bs2,i,y,q) for y in o) for o in family(v,b))
    if monotone(b):lg.append(opts)
    else:special.append(opts)
   else:
    opts=hook_family(v,b,q)
    sm.append(tuple(tuple(lift(bs2,i,y,q) for y in o) for o in opts))
  assert len(special)<=1
  for p in permutations(lg):
   for ll in product(*(p+tuple(special))):
    pre=sum(ll,())
    for ss in product(*sm):
     for suff in interleave(ss):out.add(pre+suff)
 expected={c for c in co(t) if s in pat(c)}
 assert all(len(o)==len(set(o)) and set(o)==expected for o in out),(s,t,out,expected)
 return tuple(sorted(out))

@lru_cache(None)
def prefix(s,t,req):
 return any(set(o[:len(req)])==set(req) for o in family(s,t))

def check(n):
 ct=Counter()
 for t in sep(n):
  if n<=7:assert principal_safe(t)==safe((),t),t
  if not principal_safe(t):continue
  ct['tops']+=1
  for s in pat(t):
   ct['intervals']+=1
   for order in family(s,t):
    ct['orders']+=1;prev=[]
    for c in order:
     req=required(s,c,prev)
     assert not any(s in pat(x) and any(x in pat(d) for d in prev) and not any(x in pat(z) for z in req) for x in pat(c)),('R2',s,t,order,c,req)
     if c!=s:
      assert prefix(s,c,req),('R1',s,t,order,c,req)
      ct['roots']+=1
     prev.append(c)
 print(n,dict(ct),flush=True);return ct
if __name__=='__main__':
 import argparse
 p=argparse.ArgumentParser();p.add_argument('--maxn',type=int,default=7);a=p.parse_args();tot=Counter()
 for n in range(1,a.maxn+1):tot+=check(n)
 print('total',dict(tot),flush=True)
