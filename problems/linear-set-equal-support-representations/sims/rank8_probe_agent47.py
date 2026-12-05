"""Finite exact witnesses for binomial obstruction; sampling may only prove positive coverage."""
from rank6_orbit_agent47 import primitive
from math import gcd
import random,sys
from collections import defaultdict
class E:
 def __init__(self,p,m,n):
  self.p=p;self.q=p**m;self.Q=p**(m*n);self.N=self.Q-1;self.c,self.ex,self.lg=primitive(p,m*n);self.ex*=2
  self.n=n;self.m=m
  if p!=2:
   self.packed=[];self.rev={};k=m*n;self.bits=(2*p-2).bit_length();self.mask=(1<<self.bits)-1;self.lane=sum(1<<(self.bits*i) for i in range(k));self.top=self.lane<<(self.bits-1);self.offset=((1<<(self.bits-1))-p)*self.lane
   for a in range(self.Q):
    z=0;x=a
    for i in range(k):z|=(x%p)<<(self.bits*i);x//=p
    self.packed.append(z);self.rev[z]=a
 def add(self,a,b):
  if self.p==2:return a^b
  s=self.packed[a]+self.packed[b];k=((s+self.offset)&self.top)>>(self.bits-1);return self.rev[s-self.p*k]
 def mul(self,a,b):return self.ex[self.lg[a]+self.lg[b]] if a and b else 0
 def pw(self,a,n):return 1 if n==0 else self.ex[(self.lg[a]*n)%self.N] if a else 0
 def neg(self,a):return a if self.p==2 else self.mul(self.p-1,a)
 def sub(self,a,b):return self.add(a,self.neg(b))
 def div(self,a,b):return self.ex[(self.lg[a]-self.lg[b])%self.N] if a else 0

def run(p,m,n):
 f=E(p,m,n);q=f.q;Q=f.Q;N=f.N;pw,mul,sub,div=f.pw,f.mul,f.sub,f.div
 rng=random.Random(471+n+q);F=[0]+[f.ex[i*(N//(q-1))] for i in range(q-1)]
 pairs=[(i,j,gcd(n,j-i)) for i in range(2,n) for j in range(i+1,n) if gcd(n,j-i)>1]
 holes={pair:set(f.ex[k*(N//(q**pair[2]-1))] for k in range(q**pair[2]-1)) for pair in pairs}
 seen=defaultdict(set);first={};special={};allw=defaultdict(int)
 for it in range(200000):
  if not any(holes.values()):break
  # first 30k sample one point in a proper subfield
  u=rng.randrange(1,Q)
  if it<30000 and n%2==0:
   d=n//2;u=f.ex[rng.randrange(q**d-1)*(N//(q**d-1))]
  if u in F:continue
  v=rng.randrange(1,Q)
  if any(v==f.add(a,mul(b,u)) for a in F for b in F):continue
  uq=sub(pw(u,q),u);vq=sub(pw(v,q),v)
  dct=[0,0]+[sub(mul(uq,sub(pw(v,q**i),v)),mul(vq,sub(pw(u,q**i),u))) for i in range(2,n)]
  assert dct[2]
  for pair in pairs:
   i,j,d=pair
   if not holes[pair]:continue
   if not dct[i] and not dct[j]:
    allw[pair]+=1;special[pair]=(u,v);holes[pair].clear();continue
   if dct[i] and dct[j]:
    nu=pw(f.neg(div(dct[i],dct[j])),N//(q**d-1))
    if nu in holes[pair]:holes[pair].remove(nu);first[pair]=it
 print('q',q,'n',n,'primitive',f.c,'iters',it+1,flush=True)
 for pair in pairs:
  print('pair',pair,'unwitnessed',len(holes[pair]),'last new',first.get(pair),'all-witness',special.get(pair),'remaining_normF',sorted(set(pw(z,(q**pair[2]-1)//(q-1)) for z in holes[pair])),flush=True)
if __name__=='__main__':
 for q,p,m in [(2,2,1),(3,3,1),(4,2,2),(5,5,1)]:
  if len(sys.argv)>1 and q!=int(sys.argv[1]):continue
  run(p,m,8)
