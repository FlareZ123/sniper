import itertools as it, random, functools
rng=random.Random(20261207)
k=4
B=6
mask=sum(1<<(B*i) for i in range(k))
@functools.lru_cache(None)
def mons(d):
 return [sum(x<<(B*i) for i,x in enumerate(a)) for a in it.product(range(d+1),repeat=k) if sum(a)==d]
@functools.lru_cache(None)
def monidx(d):return {m:i for i,m in enumerate(mons(d))}
@functools.lru_cache(None)
def degree(m):return sum(m>>(B*i)&((1<<B)-1) for i in range(k))
def mul(P,Q):
 T=set()
 for p in P:
  for q in Q:
   x=p+q
   if x in T:T.remove(x)
   else:T.add(x)
 return T
def insert(piv,x):
 while x:
  p=x.bit_length()-1
  if p in piv:x^=piv[p]
  else:piv[p]=x;return
def nonzero(piv,x):
 while x:
  p=x.bit_length()-1
  if p not in piv:return True
  x^=piv[p]
 return False
def verify(ps):
 P={0}
 for f in ps:P=mul(P,f)
 if not P:return False
 components={}
 for m in P:
  r=m&mask; n=(m-r)>>1; d=degree(n)
  components[r]=components.get(r,0)^(1<<monidx(d)[n])
 degree_cache={}
 for r,x in components.items():
  if not x:continue
  d=(sum(degree(f[0]) for f in ps)-degree(r))//2
  if d not in degree_cache:
   piv={};idx=monidx(d)
   for f in ps:
    fd=degree(f[0])
    if fd>d:continue
    for a in mons(d-fd):insert(piv,sum(1<<idx[a+b] for b in f))
   degree_cache[d]=piv
  if nonzero(degree_cache[d],x):return True
 return False
for j in range(50000):
 ds=rng.choice([(2,)*5,(3,)*5,(2,2,2,3,3),(2,2,3,3,3),(2,2,2,2,3),(3,3,3,4,4),(2,)*6])
 ps=[rng.sample(mons(d),rng.randint(1,min(4,len(mons(d))))) for d in ds]
 if verify(ps):print('FOUND',j,ds,[[hex(x) for x in f] for f in ps],flush=True);break
 if j%5000==0:print(j,flush=True)
else:print('none')
