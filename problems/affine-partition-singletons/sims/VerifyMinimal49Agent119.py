from itertools import combinations
from functools import lru_cache
from pathlib import Path
I=range(7); P=list(combinations(I,2))
Y10=[-99999978,52939707,47058322,41175840,35295448,29411160,23530139,17647147,-11764379,-23528979,-35293317,-47059090,-58822320,-70588465,-82352975,-17646624,-23528789,-29411145,-35293180,-41175510,-47057683,-29411173,-35293751,-41175687,-47058212,-52940423,-41176037,-47057793,-52940433,-58822603,-52940859,-58823806,-64706125,-64705252,-70587400,-76470736,100000000,99976853,100000000,100000000,100000000,100000000,100000000,100000000,100000000,100000000]
Y11=[100000008,40275213,-89140101,-5970235,-27814434,-48833376,-69057221,-88442322,-10912649,26909456,-27709253,-33604212,-37791656,-40375037,-41738438,-4185285,-20990630,-26033112,-31075325,-36107364,-41122624,10944700,18502506,26064588,33643112,41250892,-31070575,-34430683,-37758799,-41093867,-36115836,-38607547,-41086358,-39453867,-41171281,-41307828,57344464,100000000,-100000000,100000000,100000000,-100000000,-100000000,100000000,100000000,100000000]
@lru_cache(None)
def profiles(total,slots=18,k=7):
 if total<0 or slots<0:return ()
 if k==1:return ((total,),) if total<=slots else ()
 return tuple(p+(n,) for n in range(min(total//k,slots)+1) for p in profiles(total-n*k,slots-n,k-1))
def read(n):return {tuple(map(int,l.split()[1:8])) for l in Path(n+'.out').read_text().splitlines() if l.startswith('P ')}
def feat(a,p):return (1,*p,*(x*(x-1)//2 for x in p),*(p[i]*p[j] for i,j in P),*(int(a==i) for i in range(3)),*(a*x for x in p))
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def hist(k,v):
 n=36+k;W=18*n-614;W2=17*(n+2*v)+n*n-72*n+1228;B=(W2-W)//2
 def rec(i,w,b,h):
  if i==2:
   h2=b;h1=w-2*h2
   if h1>=0 and h2>=0:yield (h1,h2,*h[::-1])
   return
  for x in range(min(w//i,b//(i*(i-1)//2))+1):
   w1=w-i*x;b1=b-i*(i-1)//2*x
   if 2*b1>w1*(i-2):continue
   yield from rec(i-1,w1,b1,h+(x,))
 for h in rec(7,W,B,()):
  if 2*(307-sum(h))>=(17-k)*(n-2*v)+2*(16-k)*v:yield h
def rhs(k,v,h):
 n=36+k
 return (307,*(18*x for x in h),*(x*(x-1)//2 for x in h),*(h[i]*h[j] for i,j in P),307-n+v,n-2*v,v,*(h[i]*(i+3) for i in I))
def run(k,Y):
 assert len(Y)==46
 U=read('unit'+str(k)); D=profiles(34+k,k+2) if k==10 else read('double11')
 assert (len(U),len(D))==({10:(12,1634),11:(97,4)}[k])
 C=[feat(a,p) for a,pp in enumerate([profiles(k),U,D]) for p in pp]
 mn=min(dot(c,Y) for c in C);assert mn>=0
 print('k',k,'cols',len(C),'min',mn,flush=True)
 for v in range(0 if k==10 else 2,k+1):
  count=0;mx=-10**100
  for h in hist(k,v):count+=1;mx=max(mx,dot(rhs(k,v,h),Y))
  assert count and mx<0;print(v,count,mx,flush=True)
if __name__=='__main__':
 run(10,Y10)
 run(11,Y11)
