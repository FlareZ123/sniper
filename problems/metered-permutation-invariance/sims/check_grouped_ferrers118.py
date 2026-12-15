"""Literal FIFO oracle for grouped Ferrers age projection. No transfer formulas reused."""
import itertools as it,subprocess,sys,random
CAP=32760
EXE=sys.argv[1]
def check(n,t,caps,K,B,K1,Aold,Y,sgn,A,D):
 L=sum(caps);groups=[g for g,c in enumerate(caps) for _ in range(c)];m=len(caps);stride=[];q=1
 for c in caps:stride.append(q);q*=c+1
 def proj(q):
  p=len(q);S=sum(1<<j for j,x in enumerate(q) if x<L)
  ages=[(groups[x],a) for a,x in enumerate(x for x in q if x<L)]
  b=len(ages);c=[sum(g==j for g,a in ages) for j in range(m)];k=max(K,sum(c[:B])+K1)
  U=set(range(b));packed=0;j=0
  for g in range(m):
   if not c[g]:continue
   selected={a for gg,a in ages if gg==g and (j<k or a<Aold or b-1-a<Y)}
   hide={a for a in U if j>=k and Aold<=a<b-Y}
   chosen=selected|set(sorted(hide,reverse=True)[:c[g]-len(selected)])
   assert len(chosen)==c[g] and chosen<=U
   for a in sorted(chosen):packed|=a<<(4*j);j+=1
   U-=chosen
  assert not U
  return p,S,sum(x*y for x,y in zip(c,stride)),packed
 states={}
 for p in range(t+1):
  for q in it.permutations(range(n),p):states.setdefault(proj(q),[]).append(q)
 keys=sorted(states);ind={k:i for i,k in enumerate(keys)}
 arg=[EXE,*map(str,(n,t,K,B,K1,Aold,Y)),','.join(map(str,caps)),*map(str,(sgn,A,D,1))]
 result=subprocess.run(arg,check=True,text=True,capture_output=True,env={'OMP_NUM_THREADS':'2'}).stdout.splitlines()
 init,rand,after=[list(map(int,l.split())) for l in result[1:4]]
 assert len(init)==len(rand)==len(after)==len(keys)
 den=max(1,A,abs(A-D*t))
 def row(q):
  occ=set(q);z=0
  for y in range(n):
   x=y
   while x>=0 and x in occ:x-=1
   if x>=0:z+=rand[ind[proj((q+(x,))[-t:])]]
  return z//n
 for i,k in enumerate(keys):
  lo=min(CAP*sgn*(A-D*next(x for x in range(n) if x not in q))//den for q in states[k])
  assert init[i]==lo,(arg,k,init[i],lo)
  rr=min(row(q) for q in states[k]);assert after[i]==rr,(arg,k,after[i],rr)
 return len(keys),sum(map(len,states.values()))
if __name__=="__main__":
 rng=random.Random(118)
 for mode in (0,1):
  kcnt=qcnt=0
  for j in range(120):
   n=rng.randrange(2,9);t=min(n-1,rng.randrange(1,5));L=rng.randrange(1,n+1)
   cuts=sorted(rng.sample(range(1,L),rng.randrange(min(L,4))));caps=[b-a for a,b in zip([0]+cuts,cuts+[L])]
   K=rng.randrange(t+1);B=rng.randrange(len(caps)+1);K1=rng.randrange(t+1)
   if mode:K1=0;K=min(K,1)
   Aold=rng.randrange(t+1);Y=rng.randrange(t+1)
   k,q=check(n,t,caps,K,B,K1,Aold,Y,(-1)**j,3,7);kcnt+=k;qcnt+=q
  print(f"PASS 120 configurations {kcnt} projected rows {qcnt} literal queues")
