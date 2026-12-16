import itertools, math, random, json, time, sys
from sympy import isprime
B=int(sys.argv[1]) if len(sys.argv)>1 else 3
r=B+2; K=1<<B
R=tuple(2*i+2*B-1 for i in range(r))
H=max(4,max((abs(a-j)&-abs(a-j)).bit_length() for a in R for j in range(1,B+1)),max((abs(a-b)&-abs(a-b)).bit_length() for a,b in itertools.combinations(R,2)))
# H=largest needed 2-adic order valuation
C=[(0,0),(K,0)]+[(m*(1<<(B-j)),j) for j in range(1,B+1) for m in range(1,1<<j,2)]
P=[]
def patterns(c=[],cost=0):
 if len(c)==r:
  cc=tuple(c)
  if cc not in [(0,)*r,(K,)*r] and cc<=tuple(K-x for x in cc):P.append(cc)
  return
 for x,j in C:
  if cost+j<=B:patterns(c+[x],cost+j)
patterns()
print('B',B,'r',r,'R',R,'H',H,'patterns',len(P),flush=True)
def pool(maxell):
 result={}
 for l in range(101,maxell,2):
  if not isprime(l):continue
  for small in (1,3,5,7):
   for s in range(1,H+3):
    p=(1<<s)*small*l+1
    if not isprime(p): continue
    d=p-1
    if pow(2,d//l,p)==1: continue
    while d%2==0 and pow(2,d//2,p)==1:d//=2
    if small>1 and d%small==0 and pow(2,d//small,p)==1:d//=small
    h=d//l
    if h<=128:result.setdefault(h,[]).append((p,l,d))
 return dict(sorted(result.items()))

def bsgs(g,x,p,L):
 m=math.isqrt(L)+1
 tab={}; y=1
 for j in range(m):tab.setdefault(y,j);y=y*g%p
 step=pow(g,-m,p)
 for i in range(m+1):
  if x in tab:return (i*m+tab[x])%L
  x=x*step%p
 raise ValueError('not in subgroup')

def solve(c,p,l,d,rng,tries=400):
 h=d//l
 rs=[rr%h for rr in R]
 bases=[pow(2,rr,p) for rr in rs]
 inv=[pow(b,-1,p) for b in bases]
 g=pow(2,h,p)
 def in_coset(i,x): return x%p!=0 and pow(x*inv[i]%p,l,p)==1
 # choose pivot pair of distinct coefficients, remaining free; solve equations
 pairs=[(i,j) for i in range(r) for j in range(i+1,r) if c[i]!=c[j]]
 if not pairs:return None
 i,j=pairs[0]
 free=[u for u in range(r) if u not in (i,j)]
 ci=pow(c[i]-c[j],-1,p)
 # if groups are singleton, solve deterministic feasibility first
 for z in range(r):
  other={c[u] for u in range(r) if u!=z}
  if len(other)==1:
   v=next(iter(other))
   x=(2*v-K)*pow(c[z]-v,-1,p)%p
   if not in_coset(z,x):return None
 # if a group of size 2 has required sum zero, check coset opposition
 for a in set(c):
  group=[u for u in range(r) if c[u]==a]
  if len(group)==2 and len(set(c))==2:
   b=next(v for v in set(c) if v!=a)
   S=(2*b-K)*pow(a-b,-1,p)%p
   if S==0 and not in_coset(group[1],-bases[group[0]]):return None
 for _ in range(tries):
  x=[None]*r
  for u in free:x[u]=bases[u]*pow(g,rng.randrange(l),p)%p
  S=(-2-sum(x[u] for u in free))%p
  T=(-K-sum(c[u]*x[u] for u in free))%p
  x[i]=(T-c[j]*S)*ci%p
  x[j]=(S-x[i])%p
  if in_coset(i,x[i]) and in_coset(j,x[j]):
   e=[rs[u]+h*bsgs(g,x[u]*inv[u]%p,p,l) for u in range(r)]
   assert all(pow(2,e[u],p)==x[u] for u in range(r))
   assert (2+sum(x))%p==0 and (K+sum(c[u]*x[u] for u in range(r)))%p==0
   return e
 return None

def main():
 pools=pool(int(sys.argv[2]) if len(sys.argv)>2 else 150000);print('pools',{h:len(v) for h,v in pools.items()},flush=True)
 rng=random.Random(5601)
 used=set(); data=[]
 for c in P:
  found=False
  # use all h, skip repeated ell
  for h,pp in pools.items():
   for p,l,d in pp:
    if l in used:continue
    e=solve(c,p,l,d,rng)
    if e is not None:
     data.append([c,p,l,d,e]);used.add(l);found=True;break
   if found:break
  if not found or len(data)%25==0:print(len(data),c,'->',(p,l,d,e) if found else 'FAIL',flush=True)
  if not found:break
 print('done',len(data),'of',len(P))
 json.dump({'B':B,'H':H,'R':R,'data':data},open('/tmp/chung56-B%d.json'%B,'w'),indent=2)
if __name__=='__main__':main()
