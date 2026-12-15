"""Independent literal FIFO check of age_affine118; enumeration by actual queues."""
import itertools as it,subprocess,sys,random,math
from fractions import Fraction
CAP=32760
EXE=sys.argv[1] if len(sys.argv)>1 else './affine118-oracle'
def check(n,t,L,K,B,K1,board,young,sgn,A,D,Q):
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
 G=n-L
 arg=[EXE,*map(str,(n,t,L,K,B,K1)),','.join(map(str,board)),','.join(map(str,young)),*map(str,(sgn,A,D,1,Q))]
 result=subprocess.run(arg,check=True,text=True,capture_output=True,env={'OMP_NUM_THREADS':'2'}).stdout.splitlines()
 def types(h):return [((1<<min(Q,h))-1)] if h==G else list(range(1<<min(Q,h)))
 def span(h):return 0 if h==G else h-min(Q,h)
 def first(h,M):return h if h==G else M.bit_count()
 def parse(line):
  a=iter(map(int,line.split()));out=[]
  for p,S,_,_ in keys:
   h=p-S.bit_count();out.append({M:tuple(next(a) for _ in range(1+(span(h)>0))) for M in types(h)})
  assert next(a,None) is None
  return out
 init,rand,after=map(parse,result[1:4])
 den=max(1,A,abs(A-D*t))
 def hr(q):
  hidden=[x-L for x in q if x>=L];h=len(hidden);occ=set(hidden)
  r=next((x for x in range(G) if x not in occ),G)
  M=sum(1<<j for j,x in enumerate(hidden[:Q]) if x<r)
  return h,M,r
 def val(pair,h,M,r):
  d=span(h);x=r-first(h,M)
  if not d:return Fraction(pair[0])
  a,b=pair;return Fraction((d-x)*a+x*b,d)
 def row(q):
  occ=set(q);z=Fraction(0)
  for y in range(n):
   x=y
   while x>=0 and x in occ:x-=1
   if x>=0:
    nq=(q+(x,))[-t:];h,M,r=hr(nq);z+=val(rand[ind[proj(nq)]][M],h,M,r)
  return z//n
 for i,k in enumerate(keys):
  minima={}
  for q in states[k]:
   h,M,r=hr(q)
   actual=Fraction(CAP*sgn*(A-D*next(x for x in range(n) if x not in q)),den)
   assert val(init[i][M],h,M,r)<=actual,(arg,q,init[i],actual)
   if r in (first(h,M),first(h,M)+span(h)):assert val(init[i][M],h,M,r)==actual//1,(arg,q,init[i],actual)
   rr=row(q);f=minima.setdefault(M,{});f[r]=min(f.get(r,rr),rr)
  h=k[0]-k[1].bit_count()
  assert set(minima)==set(types(h))
  for M,f in minima.items():
   lo=first(h,M);d=span(h)
   assert set(f)==set(range(lo,lo+d+1))
   pair=after[i][M];mn=min(f.values())
   if not d:
    assert pair==(f[lo],),(arg,k,M,pair,f)
   else:
    a,b=pair
    assert mn<=a<=f[lo] and mn<=b<=f[lo+d],(arg,k,M,pair,f)
    assert all(val(pair,h,M,r)<=v for r,v in f.items()),(arg,k,M,pair,f)
    assert any(val((a+1,mn),h,M,r)>v for r,v in f.items()),(arg,k,M,pair,f)
    assert any(val((a,b+1),h,M,r)>v for r,v in f.items()),(arg,k,M,pair,f)
 return len(keys),sum(map(len,states.values()))
if __name__=='__main__':
 for dense in (False,True):
  rng=random.Random(118);kcnt=qcnt=0
  for j in range(120):
   t=rng.randrange(1,5); L=rng.randrange(1,6)
   n=(max(t+1,L) if dense else L+t+1)+rng.randrange(2)
   K=rng.randrange(t+1);B=rng.randrange(L+1);K1=rng.randrange(t+1);board=tuple(sorted([rng.randrange(t+1) for _ in range(rng.randrange(1,4))],reverse=True))
   young=tuple(sorted([rng.randrange(t+1) for _ in range(rng.randrange(1,4))],reverse=True))
   k,q=check(n,t,L,K,B,K1,board,young,(-1)**j,3,7,1+j%4);kcnt+=k;qcnt+=q
  print('PASS 120 configurations',kcnt,'projected rows',qcnt,'literal queues')
