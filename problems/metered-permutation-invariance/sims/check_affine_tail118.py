"""Independent literal FIFO check of affine118; enumeration by actual queues."""
import itertools as it,subprocess,sys,random,math
from fractions import Fraction
CAP=32760
EXE=sys.argv[1] if len(sys.argv)>1 else './affine118-oracle'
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
 def pairs(line):
  a=list(map(int,line.split()));assert len(a)==2*len(keys);return list(zip(a[::2],a[1::2]))
 init,rand,after=map(pairs,result[1:4])
 den=max(1,A,abs(A-D*t));G=n-L
 def hr(q):
  h=sum(x>=L for x in q);occ=set(q);r=next((x-L for x in range(L,n) if x not in occ),G)
  return h,r
 def val(pair,h,r):
  a,b=pair
  return Fraction((h-r)*a+r*b,h) if h else Fraction(a)
 def row(q):
  occ=set(q);z=Fraction(0)
  for y in range(n):
   x=y
   while x>=0 and x in occ:x-=1
   if x>=0:
    nq=(q+(x,))[-t:];h,r=hr(nq);z+=val(rand[ind[proj(nq)]],h,r)
  return z//n
 for i,k in enumerate(keys):
  minima={}
  for q in states[k]:
   h,r=hr(q)
   actual=Fraction(CAP*sgn*(A-D*next(x for x in range(n) if x not in q)),den)
   assert val(init[i],h,r)<=actual,(arg,q,init[i],actual)
   if r==0 or r==h:assert val(init[i],h,r)==actual//1,(arg,q,init[i],actual)
   rr=row(q);minima[r]=min(minima.get(r,rr),rr)
  h=len(states[k][0])-k[1].bit_count()
  assert set(minima)==({h} if h==G else set(range(h+1)))
  a,b=after[i];mn=min(minima.values())
  if h==0 or h==G:
   assert a==b==minima[h],(arg,k,after[i],minima)
  else:
   assert mn<=a<=minima[0] and mn<=b<=minima[h]
   assert all(val((a,b),h,r)<=v for r,v in minima.items()),(arg,k,after[i],minima)
   # Independent optimality characterization: no increment of a is feasible
   # even at smallest allowed b; then no increment of b at the chosen a.
   assert any(val((a+1,mn),h,r)>v for r,v in minima.items())
   assert any(val((a,b+1),h,r)>v for r,v in minima.items())
 return len(keys),sum(map(len,states.values()))
if __name__=='__main__':
 for dense in (False,True):
  rng=random.Random(118);kcnt=qcnt=0
  for j in range(120):
   t=rng.randrange(1,5); L=rng.randrange(1,6)
   n=(max(t+1,L) if dense else L+t+1)+rng.randrange(2)
   K=rng.randrange(t+1);B=rng.randrange(L+1);K1=rng.randrange(t+1);board=tuple(sorted([rng.randrange(t+1) for _ in range(rng.randrange(1,4))],reverse=True))
   young=tuple(sorted([rng.randrange(t+1) for _ in range(rng.randrange(1,4))],reverse=True))
   k,q=check(n,t,L,K,B,K1,board,young,(-1)**j,3,7);kcnt+=k;qcnt+=q
  print('PASS 120 configurations',kcnt,'projected rows',qcnt,'literal queues')
