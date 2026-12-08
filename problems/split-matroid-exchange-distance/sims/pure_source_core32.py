#!/usr/bin/env python3
"""Pure-source paired sparse-paving local certificates, actual labels throughout."""
from itertools import combinations as comb
from functools import lru_cache
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
import argparse,hashlib,json,time

def bits(m):
 while m:
  x=m&-m;yield x;m^=x

def mask(xs):return sum(1<<x for x in set(xs))
def labels(m):return tuple(x.bit_length()-1 for x in bits(m))
A=mask((0,1,2));H=mask((3,4,5));B2=mask((0,3,4))

def low_profiles():
 D=mask((3,4,5))
 for l in range(4):
  for old in comb((3,4,5),l):
   yield (A,D,mask(old+tuple(range(6,9-l)))),(((0,B2),),),(3,),(),()
 D=mask((3,5,6))
 for l in range(2):
  for old in comb((5,6),l):
   yield (A,D,mask((4,)+old+tuple(range(7,9-l)))),(((0,B2),),),(3,),(),()
 E=mask((4,5,6))
 for l in range(3):
  for old in comb((3,4,5,6),l):
   if {3,4}<=set(old) or {5,6}<=set(old):continue
   yield (A,D,E,mask(old+tuple(range(7,10-l)))),(((0,B2),),),(3,),(),()
 yield (A,D,E),(((0,B2),),),(3,),(),(mask((1,5,6)),mask((2,5,6)))

def grouped_profiles():
 # A pure, fully wrong: select a donor containing >=2 desired labels.
 B=mask((3,4,5))
 yield (A,B),(((0,B),),),(3,),(),()
 D=mask((3,4,6))
 # E contains 5; it can also contain some of 3,4,6.
 for l in range(3):
  for old in comb((3,4,6),l):
   if {3,4}<=set(old):continue # E would be all of B, preceding case
   yield (A,D,mask((5,)+old+tuple(range(7,9-l)))),(((0,B),),),(3,),(),()

def token_groups(tokens,B,C):
 """All canonical partitions of occurrence tokens into distinct donor rows.
 Tokens can carry equal labels but never in the same row."""
 def go(i,rows):
  if i==len(tokens):yield tuple(rows);return
  x=1<<tokens[i]
  for j,r in enumerate(rows):
   rr=r|x
   if r&x or rr.bit_count()>2 or (rr&B).bit_count()>1 or (rr&C).bit_count()>1:continue
   yield from go(i+1,rows[:j]+[rr]+rows[j+1:])
  yield from go(i+1,rows+[x])
 yield from go(0,[])

def pair_profiles():
 """Pure sources both hard and fully wrong; actual target labels may repeat."""
 seen=set()
 for h in (None,3,4):
  bl=tuple(range(6,9 if h is None else 8))
  B=mask(bl+(() if h is None else (h,)))
  for ov in range(3):
   cl=bl[:ov]+tuple(range(9,11-ov));C=mask((0,)+cl)
   K0={A,H,B,C};F0={mask((3,1,2))}
   if h is not None:F0.add((H^(1<<h))|1)
   if F0&K0 or any((x&y).bit_count()>1 for x,y in comb(F0,2)):continue
   fixed=tuple(sorted(set(bl+cl)))
   for marks in set(token_groups(bl+cl,B,C)):
    def go(j,rs,F,nxt):
     if j==len(marks):
      # Sort outside rows; all target occurrences are simultaneously supplied.
      key=(tuple([A,H]+sorted(rs)),B,C,tuple(sorted(F)))
      if key not in seen:
       seen.add(key)
       yield key[0],(((0,B),),((1,C),),((0,B),(1,C))),(3,3,6),key[3],()
      return
     r=marks[j];need=3-r.bit_count();pool=tuple(x for x in fixed+tuple(range(11,nxt)) if not r>>x&1)
     for l in range(need+1):
      for old in comb(pool,l):
       D=r|mask(old+tuple(range(nxt,nxt+need-l)))
       if (D&B).bit_count()>1 or (D&C).bit_count()>1:continue
       Fs=set(F)
       if D&B:Fs.add((D^(D&B))|1)
       if D&C:Fs.add((D^(D&C))|8)
       if Fs&(K0|set(rs)|{D}) or any((x&y).bit_count()>1 for x,y in comb(Fs,2)):continue
       yield from go(j+1,rs+[D],Fs,nxt+need-l)
    yield from go(0,[],F0,11)

def neighbors(s,F):
 for i,j in comb(range(len(s)),2):
  for x in bits(s[i]&~s[j]):
   for y in bits(s[j]&~s[i]):
    p,q=s[i]^x^y,s[j]^x^y
    if p in F or q in F:continue
    z=list(s);z[i],z[j]=p,q
    yield (i,j,x,y,p,q),tuple(z)

def novel(p,F,K):return p not in K and all((p&f).bit_count()<2 for f in F)

def find_mono(rs,targets,budget,F,K):
 seen=set();td=dict(targets)
 def go(s,b):
  d=sum((t&~s[i]).bit_count() for i,t in targets)
  if not d:return ()
  if (d+1)//2>b or (s,b) in seen:return None
  seen.add((s,b));opts=[]
  for i,t in targets:
   for x in bits(s[i]&~t):
    for y in bits(t&~s[i]):
     for j,r in enumerate(s):
      if j==i or x&r or not y&r or (j in td and y&td[j]):continue
      p,q=s[i]^x^y,r^x^y
      if p in F or q in F:continue
      z=list(s);z[i],z[j]=p,q
      gain=1+(j in td and bool(x&td[j]))
      opts.append((-gain,sum(novel(v,F,K) for v in (p,q)),(i,j,x,y,p,q),tuple(z)))
  for _,_,m,z in sorted(opts):
   p=go(z,b-1)
   if p is not None:return (m,)+p
  return None
 return go(rs,budget)

def find_general(rs,targets,budget,F,K,strong=True):
 seen=set()
 def lb(s):
  ds=[(t&~s[i]).bit_count() for i,t in targets]
  if len(targets)==1:return ds[0]
  (i,a),(j,b)=targets
  q0=((s[i]&~a)&b).bit_count();q1=((s[j]&~b)&a).bit_count()
  return max(max(ds),sum(ds)-min(q0,q1)) if strong else max(max(ds),(sum(ds)+1)//2)
 def go(s,b):
  d=lb(s)
  if not d:return ()
  if d>b or (s,b) in seen:return None
  seen.add((s,b));opts=[]
  for m,z in neighbors(s,F):
   ll=lb(z)
   if ll>b-1:continue
   dd=sum((t&~z[i]).bit_count() for i,t in targets)
   opts.append((ll,dd,sum(novel(v,F,K) for v in m[4:]),m,z))
  for _,_,_,m,z in sorted(opts):
   p=go(z,b-1)
   if p is not None:return (m,)+p
  return None
 return go(rs,budget)

def replay(c):
 rs,targets,budgets,K,F0,nodes,root=c;K=set(K)
 assert 0<=root<len(nodes)
 for i,(F,oi,moves,ch) in enumerate(nodes):
  F=set(F);assert len(moves)<=budgets[oi]
  s=[set(labels(m)) for m in rs];visited=set()
  for j,k,x,y in moves:
   assert j!=k and 0<=j<len(s) and 0<=k<len(s)
   assert x in s[j]-s[k] and y in s[k]-s[j]
   s[j]=s[j]-{x}|{y};s[k]=s[k]-{y}|{x}
   visited.update((mask(s[j]),mask(s[k])))
  assert all(mask(s[j])==t for j,t in targets[oi]) and not visited&F
  for v in visited-K-F:
   if all(len(set(labels(v))&set(labels(f)))<=1 for f in F):
    assert any(0<=j<i and set(nodes[j][0])<=F|{v} for j in ch)
 assert set(nodes[root][0])<=set(F0)

def certify(item):
 rs,targets,budgets,initial,extra=item;K=frozenset(rs)|frozenset(t for T in targets for _,t in T)|frozenset(extra);F0=frozenset(initial)
 assert not K&F0 and all((a&b).bit_count()<2 for a,b in comb(F0,2))
 nodes=[];memo={}
 def go(F):
  if F in memo:return memo[F]
  p=None
  for finder in (find_mono,find_general):
   for oi,(T,b) in enumerate(zip(targets,budgets)):
    p=finder(rs,T,b,F,K)
    if p is not None:break
   if p is not None:break
  if p is None:
   for oi,(T,b) in enumerate(zip(targets,budgets)):
    p=find_general(rs,T,b,F,K,False)
    if p is not None:break
  if p is None:raise RuntimeError(('COUNTERPROFILE',tuple(map(labels,rs)),tuple(tuple((i,labels(t)) for i,t in T) for T in targets),tuple(map(labels,sorted(F)))))
  cand=sorted({v for m in p for v in m[4:] if v not in F and novel(v,F,K)})
  ch=tuple(go(F|{v}) for v in cand);n=len(nodes);memo[F]=n
  moves=tuple((i,j,x.bit_length()-1,y.bit_length()-1) for i,j,x,y,_,_ in p)
  nodes.append((tuple(sorted(F)),oi,moves,ch));return n
 root=go(F0);c=(rs,targets,budgets,tuple(sorted(K)),initial,nodes,root);replay(c);return c

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--group',choices=('low','grouped','pair'),default='pair');ap.add_argument('--jobs',type=int,default=4);ap.add_argument('--offset',type=int,default=0);ap.add_argument('--limit',type=int);ap.add_argument('--count-only',action='store_true');ap.add_argument('--output',default='/tmp/pure32cert.jsonl');a=ap.parse_args()
 gen={'low':low_profiles,'grouped':grouped_profiles,'pair':pair_profiles}[a.group]
 ps=sorted(set(gen()),key=lambda x:(len(x[0]),x));print('profiles',a.group,len(ps),Counter(len(p[0]) for p in ps),flush=True)
 if a.count_only:return
 ps=ps[a.offset:None if a.limit is None else a.offset+a.limit];h=hashlib.sha256();n=0;t=time.time()
 with ProcessPoolExecutor(max_workers=a.jobs) as ex,open(a.output,'wb') as f:
  for i,c in enumerate(ex.map(certify,ps,chunksize=1)):
   n+=len(c[-2]);line=(json.dumps(c,separators=(',',':'))+'\n').encode();h.update(line);f.write(line)
   if (i+1)%100==0:print(i+1,'nodes',n,'sec',round(time.time()-t,1),flush=True)
 print('PASS',len(ps),'nodes',n,'sha256',h.hexdigest(),'sec',round(time.time()-t,1),flush=True)
if __name__=='__main__':main()
