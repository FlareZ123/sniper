"""Independent literal FIFO check of two_ferrers118; enumeration by actual queues."""
import itertools as it,subprocess,sys,random,math
from fractions import Fraction
CAP=32760
EXE=sys.argv[1] if len(sys.argv)>1 else './two_ferrers118-oracle'
def check(n,t,L,K,B,K1,board,young,sgn,A,D):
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
 arg=[EXE,*map(str,(n,t,L,K,B,K1)),','.join(map(str,board)),','.join(map(str,young)),*map(str,(sgn,A,D,1))]
 result=subprocess.run(arg,check=True,text=True,capture_output=True,env={'OMP_NUM_THREADS':'2'}).stdout.splitlines()
 init,rand,after=[list(map(int,l.split())) for l in result[1:4]]
 assert len(init)==len(rand)==len(after)==len(keys)
 den=max(1,A,abs(A-D*t))
 def succ(q):
  occ=set(q)
  for y in range(n):
   x=y
   while x>=0 and x in occ:x-=1
   if x>=0:yield (q+(x,))[-t:]
 def row(q):
  return sum(rand[ind[proj(q2)]] for q1 in succ(q) for q2 in succ(q1))//(n*n)
 for i,k in enumerate(keys):
  lo=min(CAP*sgn*(A-D*next(x for x in range(n) if x not in q))//den for q in states[k])
  assert init[i]==lo,(arg,k,init[i],lo)
  rr=min(row(q) for q in states[k])
  assert after[i]==rr,(arg,k,after[i],rr)
 return len(keys),sum(map(len,states.values()))
if __name__=='__main__':
 for dense in (False,True):
  rng=random.Random(118);kcnt=qcnt=0
  for j in range(80):
   t=rng.randrange(2,5); L=rng.randrange(1,6)
   n=(max(t+1,L) if dense else L+t+1)+rng.randrange(2)
   K=rng.randrange(t+1);B=rng.randrange(L+1);K1=rng.randrange(t+1);board=tuple(sorted([rng.randrange(t+1) for _ in range(rng.randrange(1,4))],reverse=True))
   young=tuple(sorted([rng.randrange(t+1) for _ in range(rng.randrange(1,4))],reverse=True))
   k,q=check(n,t,L,K,B,K1,board,young,(-1)**j,3,7);kcnt+=k;qcnt+=q
  print('PASS 80 configurations',kcnt,'projected rows',qcnt,'literal queues')
