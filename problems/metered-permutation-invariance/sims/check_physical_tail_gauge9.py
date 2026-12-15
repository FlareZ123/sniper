"""Literal signed FIFO oracle for affine physical-tail weights (Agent9)."""
import itertools as it,subprocess,sys,random,math
CAP=32760
EXE=sys.argv[1] if len(sys.argv)>1 else './stream43-oracle'
def check(n,t,L,K,B,K1,board,young,sgn,a,b):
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
 arg=[EXE,*map(str,(n,t,L,K,B,K1)),','.join(map(str,board)),','.join(map(str,young)),*map(str,(sgn,0,1,1,a,b,1))]
 result=subprocess.run(arg,check=True,text=True,capture_output=True,env={'OMP_NUM_THREADS':'2'}).stdout.splitlines()
 init,rand,after=[list(map(int,l.split())) for l in result[1:4]]
 assert len(init)==len(keys)==len(rand)==len(after),(arg,len(keys),len(init))
 QW=256
 def weight(x):return QW if x<L else QW+a+b*(x-L)
 d=(n*max(weight(x) for x in range(n))+QW-1)//QW
 for i,k in enumerate(keys):
  actual=min((CAP*sgn*QW**len(q))//math.prod(map(weight,q)) for q in states[k])
  assert actual==init[i],(arg,k,actual,init[i])
  def row(q):
   occ=set(q); z=0
   for y in range(n):
    x=y
    while x>=0 and x in occ:x-=1
    if x>=0:
     nq=(q+(x,))[-t:];z+=weight(x)*rand[ind[proj(nq)]]
   den=weight(q[0]) if len(q)==t else QW
   return z//(d*den)
  actual=min(row(q) for q in states[k]);assert actual==after[i],(arg,k,actual,after[i])
 return len(keys),sum(map(len,states.values()))
if __name__=='__main__':
 for dense in (False,True):
  rng=random.Random(118);kcnt=qcnt=0
  for j in range(150):
   t=rng.randrange(1,5); L=rng.randrange(1,6)
   n=(max(t+1,L) if dense else L+t+1)+rng.randrange(2)
   K=rng.randrange(t+1);B=rng.randrange(L+1);K1=rng.randrange(t+1);board=tuple(sorted([rng.randrange(t+1) for _ in range(rng.randrange(1,4))],reverse=True))
   young=tuple(sorted([rng.randrange(t+1) for _ in range(rng.randrange(1,4))],reverse=True))
   b=rng.choice((-7,-3,-1,0,1,3,7));a=rng.randrange(0,5)+max(0,-b*(n-L-1));k,q=check(n,t,L,K,B,K1,board,young,(-1)**j,a,b);kcnt+=k;qcnt+=q
  print('PASS 150 configurations',kcnt,'projected rows',qcnt,'literal queues')
