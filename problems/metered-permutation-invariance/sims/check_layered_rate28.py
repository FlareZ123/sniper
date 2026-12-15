"""Literal full-queue ratio, layerwise rounding, and rolling-mask storage oracle.
Adapted from A118 raw-ratio oracle; literal queues are independent of C++ schedule.
"""
import itertools as it,subprocess,sys,random,math
from fractions import Fraction
CAP=32760
EXE=sys.argv[1] if len(sys.argv)>1 else './stream43-oracle'
def check(n,t,L,K,B,K1,board,young,sgn,A,D,batch):
 def proj(q):
  vis=[(x,i) for i,x in enumerate(q) if x<L]
  S=sum(1<<i for x,i in vis);M=sum(1<<x for x,i in vis); b=len(vis)
  idx={a:j for j,a in enumerate(sorted(i for x,i in vis))}
  k=max(min(K,b),min(b,(M&((1<<B)-1)).bit_count()+K1)); U=set(range(b)); code=0
  for j,(_,age) in enumerate(sorted(vis)):
   a=idx[age];T=b if j<k else min(b,board[min(j,len(board)-1)])
   Z=b-min(b,young[min(j,len(young)-1)])
   z=a if not T<=a<Z else max(u for u in U if T<=u<Z);assert z in U;U.remove(z);code|=z<<(4*j)
  return (len(q),S,M,code)
 states={}
 for p in range(t+1):
  for q in it.permutations(range(n),p):states.setdefault(proj(q),[]).append(q)
 keys=sorted(states);ind={k:i for i,k in enumerate(keys)}
 arg=[EXE,*map(str,(n,t,L,K,B,K1)),','.join(map(str,board)),','.join(map(str,young)),*map(str,(sgn,A,D,1,batch))]
 result=subprocess.run(arg,check=True,text=True,capture_output=True,env={'OMP_NUM_THREADS':'2'}).stdout.splitlines()
 init,rand,after=[list(map(int,l.split())) for l in result[1:4]]
 assert len(init)==len(keys)==len(rand)==len(after),(arg,len(keys),len(init))
 slack=10**100; rates=[]
 for i,k in enumerate(keys):
  assert init[i]==CAP*sgn
  def row(q):
   occ=set(q); z=0
   for y in range(n):
    x=y
    while x>=0 and x in occ:x-=1
    if x>=0:
     nq=(q+(x,))[-t:];z+=rand[ind[proj(nq)]]
   return z
  raw=min(row(q) for q in states[k]);p=k[0];div=n+((p if p<t-1 else t)%2);actual=raw//div;assert actual==after[i],(arg,k,actual,after[i])
  if p==t:
   slack=min(slack,D*raw-A*rand[i]);rates.append(Fraction(raw,rand[i]))
 _,sl,_,rn,rd,_,peak,_,keep,_,hidden,_,full=result[4].split();assert 0<=int(keep)<=int(hidden)<=int(full);rate=(min if sgn>0 else max)(rates)
 assert int(sl)==slack and Fraction(int(rn),int(rd))==rate,(arg,result[4],slack,rate)
 return len(keys),sum(map(len,states.values()))
if __name__=='__main__':
 for dense in (False,True):
  rng=random.Random(118);kcnt=qcnt=0
  for j in range(150):
   t=rng.randrange(1,5); L=rng.randrange(1,6)
   n=(max(t+1,L) if dense else L+t+1)+rng.randrange(2)
   K=rng.randrange(t+1);B=rng.randrange(L+1);K1=rng.randrange(t+1);board=tuple(sorted([rng.randrange(t+1) for _ in range(rng.randrange(1,4))],reverse=True))
   young=tuple(sorted([rng.randrange(t+1) for _ in range(rng.randrange(1,4))],reverse=True))
   k,q=check(n,t,L,K,B,K1,board,young,(-1)**j,3,7,(1,2,3,7,32)[j%5]);kcnt+=k;qcnt+=q
  print('PASS 150 configurations',kcnt,'projected rows',qcnt,'literal queues')
