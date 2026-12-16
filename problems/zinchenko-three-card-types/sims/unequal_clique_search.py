import itertools as I, collections as C, functools as F, sys, time, random

@F.lru_cache(maxsize=64)
def pairs(n): return tuple(I.combinations(range(n),2))
@F.lru_cache(maxsize=64)
def perm_maps(n):
 p=pairs(n); ix={x:i for i,x in enumerate(p)}
 return [(q,tuple(ix[tuple(sorted((q[i],q[j])))] for i,j in p)) for q in I.permutations(range(n))]
@F.lru_cache(maxsize=200000)
def canon(s,w):
 n=len(s); ss=tuple(sorted(s));return (ss,min(tuple(w[j] for j in qmap) for q,qmap in perm_maps(n) if tuple(s[i] for i in q)==ss))
def build(s,w):
 b=[];offs=[]
 for i,k in enumerate(s):offs.append(len(b));b.extend([i]*k)
 u=offs[:];es=[]
 for (i,j),k in zip(pairs(len(s)),w):
  for _ in range(k):es.append((u[i],u[j]));u[i]+=1;u[j]+=1
 return b,es

def descriptor(b,es,delete=-1):
 m=max(b)+1;s=[0]*m;w=[0]*len(pairs(m));ix={p:i for i,p in enumerate(pairs(m))}; used=set()
 for v,j in enumerate(b):
  if v!=delete:s[j]+=1
 for u,v in es:
  if delete in (u,v):continue
  if u in used or v in used:return None
  used|={u,v};w[ix[tuple(sorted((b[u],b[v])))]]+=1
 return canon(tuple(s),tuple(w))

def target_cards(s,w):
 b,es=build(s,w);return C.Counter(descriptor(b,es,v) for v in range(len(b)))

def extension_profiles(card,target,counts):
 s,w=card;b,es=build(s,w);n=len(b); mate={u:v for u,v in es for u,v in ((u,v),(v,u))}
 for i in range(len(s)):
  bx=b+[i];cats=C.defaultdict(list)
  for v,k in enumerate(b):
   if i!=k:cats[k,b[mate[v]] if v in mate else -1].append(v)
  cats=list(cats.values()); options=[()]+[(a[0],) for a in cats]
  options += [(a[0],b[0]) for a,b in I.combinations(cats,2)]+[(a[0],a[1]) for a in cats if len(a)>1]
  for op in options:
   ey=es+[(n,v) for v in op]
   if descriptor(bx,ey)==target:continue
   deg=C.Counter(v for e in ey for v in e)
   wedges=[{v,*[z if y==v else y for y,z in ey if v in (y,z)]} for v,k in deg.items() if k>=2]
   if any(deg[v]>=3 for v in deg):continue
   goods=set.intersection(*wedges) if wedges else set(range(n+1))
   if len(goods)<3:continue
   d=C.Counter()
   for v in goods:
    c=descriptor(bx,ey,v)
    if c in counts:d[c]+=1
   if sum(min(counts[c],k) for c,k in d.items())>=3:yield d

def check(s,w):
 target=canon(s,w);counts=target_cards(*target)
 # test triples with at least two deletion sizes: enough to prove rn3 if found
 cards=list(counts)
 triples=[t for x in I.combinations_with_replacement(range(len(cards)),3) if all(x.count(i)<=counts[cards[i]] for i in set(x)) for t in [C.Counter(cards[i] for i in x)]]
 # use many distinct types first
 triples.sort(key=lambda t:-len(t)); alive=list(range(len(triples)))
 for c in sorted(cards,key=lambda a:counts[a]):
  check_ids=[j for j in alive if c in triples[j]]
  if not check_ids:continue
  for d in extension_profiles(c,target,counts):
   check_ids=[j for j in check_ids if not all(d[k]>=v for k,v in triples[j].items())]
   if not check_ids:break
  # any surviving triple containing c has been tested against every rival containing c
  if check_ids:return True,len(counts),triples[check_ids[0]]
  alive=[j for j in alive if c not in triples[j]]
 return False,len(counts),None

def conn(s,w):
 seen={0}
 for _ in s:
  for (i,j),k in zip(pairs(len(s)),w):
   if k and (i in seen or j in seen):seen|={i,j}
 return len(seen)==len(s)

def cases(s):
 n=len(s);p=pairs(n);r=list(s);w=[0]*len(p)
 def go(k):
  if k==len(p):
   if conn(s,w) and canon(s,tuple(w))==(s,tuple(w)):yield tuple(w)
   return
  i,j=p[k]
  for a in range(min(r[i],r[j])+1):
   w[k]=a;r[i]-=a;r[j]-=a
   yield from go(k+1)
   r[i]+=a;r[j]+=a
 yield from go(0)

if __name__=='__main__':
 st=time.time();tot=0;bad=0;hist=C.Counter();m=int(sys.argv[1]) if len(sys.argv)>1 else 3
 for s in I.combinations_with_replacement(range(4,7),m):
  if len(set(s))==1:continue
  for w in cases(s):
   ok,t,cert=check(s,w);tot+=1;hist[(ok,t)]+=1
   if not ok:
    print('EX',s,w,'t',t,flush=True);bad+=1
   if tot%100==0:print('STATUS',tot,bad,'elapsed',round(time.time()-st,2),file=sys.stderr,flush=True)
  print('DONE',s,tot,bad,flush=True)
 print('SUMMARY',tot,bad,hist,flush=True)
