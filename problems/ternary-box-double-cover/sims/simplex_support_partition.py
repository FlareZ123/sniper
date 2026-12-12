from itertools import product
from time import time
T={(a,b,(a+b)%3,(a+2*b)%3) for a,b in product(range(3),repeat=2)}
U=[x for x in product(range(3),repeat=4) if x not in T];ids={x:i for i,x in enumerate(U)}
S=[(0,),(1,),(2,),(0,1),(0,2),(1,2)]
B=[];sig=[];desc=[];inc=[[] for _ in U];oddtests=list(product(range(4),repeat=4));pointSig=[]
for x in U:pointSig.append(sum(1<<j for j,t in enumerate(oddtests) if all(a==b or b==3 for a,b in zip(x,t))))
for b in product(range(6),repeat=4):
 pts=list(product(*(S[a] for a in b)))
 if any(x not in ids for x in pts):continue
 m=sum(1<<ids[x] for x in pts);s=0
 for x in pts:s^=pointSig[ids[x]]
 assert s.bit_count()==16
 k=len(B);B.append(m);sig.append(s);desc.append(b)
 for x in pts:inc[ids[x]].append(k)
assert len(B)==675
for ls in inc:ls.sort(key=lambda i:-B[i].bit_count())
full=(1<<72)-1;fsig=0
for s in pointSig:fsig^=s
nodes=0;fail={};start=time()
def dfs(R,rsig,k):
 global nodes
 nodes+=1
 if R==0:return []
 if k<=0 or (rsig.bit_count()+15)//16>k or (R.bit_count()+15)//16>k:return None
 if fail.get(R,-1)>=k:return None
 m=R;best=None;big=0
 while m:
  x=m&-m;m^=x
  ls=[i for i in inc[x.bit_length()-1] if R&B[i]==B[i]]
  if not ls:return None
  if best is None or len(ls)<len(best):best=ls
  big=max(big,B[ls[0]].bit_count())
 if R.bit_count()>k*big:return None
 for i in best:
  ans=dfs(R^B[i],rsig^sig[i],k-1)
  if ans is not None:return [i]+ans
 fail[R]=max(k,fail.get(R,-1));return None
for k in [9,10,11,12,13,14]:
 ans=dfs(full,fsig,k);print(k,'nodes',nodes,'memo',len(fail),'time',time()-start, 'found',ans is not None,flush=True)
 assert (ans is not None)==(k==14)
 if ans:
  print([desc[i] for i in ans],flush=True);break
certificate=['3345','4313','3412','1115','1330','3420','4140','4242','1225','2125','2332','2215','3233','2443']
seen=set()
for b in certificate:
 pts=set(product(*(S[int(a)] for a in b)))
 assert pts<=set(U) and not seen&pts
 seen|=pts
assert seen==set(U)
print('Exact p(U)=14; explicit partition validated.')
