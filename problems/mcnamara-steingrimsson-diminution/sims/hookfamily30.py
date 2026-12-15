# Exact family closure for extended binary segments with one hook.
from rooted_binary_rank5_agent30 import *
from nonmonotone_spine_agent30 import expansions, interleave
from collections import Counter

@lru_cache(None)
def hook(a,side,q):
 h=cat((tuple(range(1,a+1)),(1,)) if side==0 else ((1,),tuple(range(1,a+1))),-1)
 return h if q==1 else tuple(len(h)+1-x for x in h)

@lru_cache(None)
def parse(t,q):
 bs=signblocks(t,q);big=[i for i,b in enumerate(bs) if len(b)>=3]
 if not big:return (t,None,())
 if len(big)>1:return None
 i=big[0];b=bs[i];a=len(b)-1
 if b not in (hook(a,0,q),hook(a,1,q)):return None
 return (cat(bs[:i],q),b,cat(bs[i+1:],q))

@lru_cache(None)
def hook_family(s,t,q):
 if s==t:return ((),)
 data=parse(t,q)
 assert data is not None,(s,t,q)
 L,H,R=data
 if H is None:
  return expansions(tuple(c for c in ordered_co(t) if s in pat(c)))
 a=len(H)-1
 side=0 if H==hook(a,0,q) else 1
 r=hook(a-1,side,q);e=tuple(range(1,a+1)) if q==1 else tuple(range(a,0,-1))
 bs=(L,H,R)
 ls=tuple(y for y in ordered_co(L) if s in pat(lift(bs,0,y,q)))
 rs=tuple(y for y in ordered_co(R) if s in pat(lift(bs,2,y,q)))
 hs=tuple(y for y in (r,e) if s in pat(lift(bs,1,y,q)))
 out=set()
 for lo in expansions(ls):
  lo=tuple(lift(bs,0,y,q) for y in lo)
  for ro in expansions(rs):
   ro=tuple(lift(bs,2,y,q) for y in ro)
   for ho in (hs,tuple(reversed(hs))):
    ho=tuple(lift(bs,1,y,q) for y in ho)
    for tail in interleave((lo,ro)):out.add(ho+tail)
   hr=tuple(lift(bs,1,y,q) for y in hs)
   out.add(lo+hr+ro);out.add(ro+hr+lo)
   if L and len(signblocks(L,q)[-1])==1:out.add(lo+tuple(reversed(hr))+ro)
   if R and len(signblocks(R,q)[0])==1:out.add(ro+tuple(reversed(hr))+lo)
 expected={c for c in co(t) if s in pat(c)}
 assert all(len(o)==len(set(o)) and set(o)==expected for o in out),(s,t,q,data,out,expected)
 return tuple(sorted(out))

@lru_cache(None)
def prefix(s,t,q,req):
 return any(set(o[:len(req)])==set(req) for o in hook_family(s,t,q))

def check(n):
 ct=Counter()
 for t in sep(n):
  for q in (-1,1):
   dat=parse(t,q)
   if dat is None or dat[1] is None:continue
   ct['tops']+=1
   for s in pat(t):
    if not safe(s,t):continue
    ct['intervals']+=1
    for order in hook_family(s,t,q):
     ct['orders']+=1;prev=[]
     for c in order:
      req=required(s,c,prev)
      assert not any(s in pat(x) and any(x in pat(d) for d in prev) and not any(x in pat(z) for z in req) for x in pat(c)),('R2',s,t,q,dat,order,c,req)
      if c!=s:
       assert prefix(s,c,q,req),('R1',s,t,q,dat,order,c,req)
       ct['roots']+=1
      prev.append(c)
 print(n,dict(ct),flush=True);return ct
if __name__=='__main__':
 import argparse
 p=argparse.ArgumentParser();p.add_argument('--maxn',type=int,default=8);a=p.parse_args();tot=Counter()
 for n in range(3,a.maxn+1):tot+=check(n)
 print('total',dict(tot),flush=True)
