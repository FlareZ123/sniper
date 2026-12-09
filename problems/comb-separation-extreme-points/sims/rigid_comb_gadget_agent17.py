from fractions import Fraction
from functools import lru_cache

# Weights doubled. R root 1, L root 6.
HALF=[(0,1),(1,2),(2,3),(1,3),(1,4),(4,5),(5,6),(6,7),(7,8),(8,9),(9,10),(0,10)]
UNIT=[(2,6),(3,10),(5,9),(0,7),(4,8)]
LHALF=[(0,1),(1,2),(3,4),(4,5),(0,6),(2,6),(3,6),(5,6)]
LUNIT=[(0,3),(1,4),(2,5)]

def rank(rows):
 a=[[Fraction(x) for x in row] for row in rows];r=0
 for j in range(len(a[0])):
  p=next((i for i in range(r,len(a)) if a[i][j]),None)
  if p is None:continue
  a[r],a[p]=a[p],a[r];d=a[r][j];a[r]=[v/d for v in a[r]]
  for i in range(r+1,len(a)):
   if a[i][j]:
    d=a[i][j];a[i]=[x-d*y for x,y in zip(a[i],a[r])]
  r+=1
 return r

def data(n,half,unit):
 edges=half+unit; weights=[1]*len(half)+[2]*len(unit);N=(1<<n)-1
 assert len(set(tuple(sorted(e)) for e in edges))==len(edges)
 assert all(sum(w for e,w in zip(edges,weights) if v in e)==4 for v in range(n))
 cuts=[0]*(N+1); masks=[0]*(N+1)
 for s in range(N+1):
  for j,((u,v),w) in enumerate(zip(edges,weights)):
   if (s>>u^s>>v)&1: cuts[s]+=w;masks[s]|=1<<j
 assert min(cuts[1:N])==4
 tight=[s for s in range(1,N) if cuts[s]==4];ts=set(tight)
 dom=[]
 for T in tight:
  A=(T-1)&T
  while A:
   B=T^A
   if A<B and A in ts and B in ts:
    sem=masks[A]&masks[B]
    assert sum(w for j,w in enumerate(weights) if sem>>j&1)==2
    dom.append((T,A,B,sem))
   A=(A-1)&T
 return edges,weights,cuts,masks,tight,dom

def covering(cross,cands):
 @lru_cache(None)
 def rec(left,used):
  if not left:return frozenset([0])
  b=left&-left;out=set()
  for T,sem in cands:
   if sem&b and sem&left==sem and not T&used:
    out.update(1+k for k in rec(left^sem,used|T))
  return frozenset(out)
 return rec(cross,0)

def check(n,half,unit,root,ports,want_extreme):
 edges,weights,cuts,masks,tight,dom=data(n,half,unit);N=(1<<n)-1
 rt=1<<root
 if want_extreme: assert rank([[masks[s]>>j&1 for j in range(len(edges))] for s in tight if not s&rt])==len(edges)
 cnt=0
 for H in range(1,N):
  if H&rt or cuts[H]<6 or cuts[H]%4!=2:continue
  cands=[(T,sem) for T,A,B,sem in dom if H&T in (A,B)]
  counts=covering(masks[H],cands)
  assert not any(k>=3 and k%2 for k in counts),(H,counts)
  cnt+=1
 itmask=sum(1<<j for j,(u,v) in enumerate(edges) if root not in (u,v))
 ldom=[(T,A,B,sem) for T,A,B,sem in dom if not T&rt]
 relation={};real={};hcount=0
 for H in range(N+1):
  if H&rt:continue
  cands=[(T,sem) for T,A,B,sem in ldom if H&T in (A,B)]
  counts=covering(masks[H]&itmask,cands)
  if counts:
   hcount+=1
   bits=''.join(str(H>>v&1) for v in ports)
   relation.setdefault(bits,set()).update(counts)
   real.setdefault(bits,[]).append(([i for i in range(n) if H>>i&1],sorted(counts)))
 print('n',n,'edges',len(edges),'cuts',N-1,'tight shores',len(tight),'dominoes',len(dom),'rooted handles tested',cnt,'local dominoes',len(ldom),'local admissible handles',hcount)
 print('tight root-free',[[v for v in range(n) if s>>v&1] for s in tight if not s&rt])
 print('relation',relation)
 print('realizations',real)
 return relation

if __name__=='__main__':
 R=check(11,HALF,UNIT,1,[0,2,3,4],True)
 assert R=={'0000':{0},'0110':{2},'1001':{2},'1111':{0}}
 L=check(7,LHALF,LUNIT,6,[0,5,2,3],False)
 assert L=={'0000':{0},'1111':{0},'1010':{3},'0101':{3},'1001':{1},'0110':{1}}
 print('PASS')
