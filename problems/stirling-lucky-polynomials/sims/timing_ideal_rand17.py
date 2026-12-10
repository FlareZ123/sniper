from timing_ideal17 import *
import random,sys
rng=random.Random(int(sys.argv[1]) if len(sys.argv)>1 else 17261210)
limit=int(sys.argv[2]) if len(sys.argv)>2 else 6816
@lru_cache(None)
def direct(c,w):
 if not w:return int(not any(c))
 return sum(direct(z,w[1:]) for d,j,b,z in moves(c) if d==w[0])
checked=0
for i in range(100000):
 if i%2:
  n=rng.randrange(8,21);c=tuple(rng.choices(range(3),weights=(4,2,5),k=n))
 else:
  c=[]
  for _ in range(rng.randrange(1,6)):
   m=rng.randrange(1,5);z=[2]*m+[0]*m
   for _ in range(m*3):
    j=rng.randrange(len(z)-1);z[j],z[j+1]=z[j+1],z[j];q=0
    if any((q:=q+a-1)<0 for a in z):z[j],z[j+1]=z[j+1],z[j]
   if rng.randrange(3)==0:z.insert(rng.randrange(len(z)+1),1)
   c+=z
  c+=rng.choices((0,2),weights=(1,3),k=rng.randrange(2,7));c=tuple(c)
 if sum(c)>29:continue
 z=c;w=[]
 while any(z):
  d,j,b,z=rng.choice(moves(z));w.append(d)
 w=tuple(w);p=sum(c)-profile(c)[len(c)-1];h=(p+1)//2;cap=factorial(h)
 if sum(d>=2 for d in w)>13:continue
 raw,up,k=count(c,w);actual=direct(c,w)
 assert k==actual,(c,w,k,actual)
 if up>cap:print('FAIL',i,c,w,p,raw,up,k,cap,flush=True);break
 checked+=1
 if checked%1000==0:
  moves.cache_clear();norm.cache_clear();layouts.cache_clear();direct.cache_clear()
 if checked>=limit:print('PASS',checked,flush=True);break
