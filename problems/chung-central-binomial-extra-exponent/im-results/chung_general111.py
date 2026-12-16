import itertools, math, random, json, time, sys
from sympy import primerange, isprime
R=int(sys.argv[1]) if len(sys.argv)>1 else 3; C=1<<R; m=R+2; base=tuple(2*i+R+2 for i in range(m)); G=2**6*3*5*7*11*13
rng=random.Random(11120261211+R)
sys.set_int_max_str_digits(0)
def cost(c):return 0 if c in [0,C] else R-((c&-c).bit_length()-1)
bycost=[[c for c in range(C+1) if cost(c)==j] for j in range(R+1)]
def patterns(j,budget,prefix=()):
 if j==m:
  if prefix not in [(0,)*m,(C,)*m] and prefix<=tuple(C-y for y in prefix):yield prefix
 else:
  for w in range(budget+1):
   for c in bycost[w]:yield from patterns(j+1,budget-w,prefix+(c,))
P=list(patterns(0,R)); P.sort(key=lambda c:(-max(c.count(x) for x in set(c)), -sum(map(cost,c)),c))
Q=[]
for l in primerange(17,300000 if R<=3 else 600000):
 for h in range(1,7):
  for odd in (1,3,5,7,11,13):
   co=(1<<h)*odd;p=co*l+1
   if not isprime(p):continue
   d=co*l
   for q in (2,odd):
    if q==1:continue
    while d%q==0 and pow(2,d//q,p)==1:d//=q
   if d%l or pow(2,d//l,p)==1:continue
   g=d//l
   if G%g==0:Q.append((p,g,l))
Q.sort()
print('R',R,'m',m,'patterns',len(P),'prime choices',len(Q),flush=True)
def solve(c,p,g,l,tries=500):
 target=[pow(2,a*l,p) for a in base]
 def member(i,x):return x!=0 and pow(x,l,p)==target[i]
 def draw(i):return pow(2,base[i]%g+g*rng.randrange(l),p)
 vals=set(c)
 if len(vals)==1:
  if (C-2*c[0])%p:return None
  for _ in range(tries):
   x=[draw(i) for i in range(m-1)];x.append((-2-sum(x))%p)
   if member(m-1,x[-1]):return x
  return None
 count={a:c.count(a) for a in vals}
 if max(count.values())==m-1:
  b=next(a for a,n in count.items() if n==m-1);j=next(i for i in range(m) if c[i]!=b)
  y=((2*b-C)*pow(c[j]-b,-1,p))%p
  if not member(j,y):return None
  ii=[i for i in range(m) if i!=j];x=[0]*m;x[j]=y
  for _ in range(tries):
   for i in ii[:-1]:x[i]=draw(i)
   x[ii[-1]]=(-2-y-sum(x[i] for i in ii[:-1]))%p
   if member(ii[-1],x[ii[-1]]):return x
  return None
 i,j=next((i,j) for i in range(m) for j in range(i+1,m) if c[i]!=c[j]); ii=[h for h in range(m) if h not in [i,j]]
 inv=pow(c[i]-c[j],-1,p)
 x=[0]*m
 for _ in range(tries):
  for a in ii:x[a]=draw(a)
  S=(-2-sum(x[a] for a in ii))%p;T=(-C-sum(c[a]*x[a] for a in ii))%p
  x[i]=((T-c[j]*S)*inv)%p;x[j]=(S-x[i])%p
  if member(i,x[i]) and member(j,x[j]):return x
 return None

def discrete_log(x,p,g,l,a):
 h=pow(2,g,p); y=x*pow(pow(2,a%g,p),-1,p)%p
 B=math.isqrt(l)+1;t={};v=1
 for i in range(B):t[v]=i;v=v*h%p
 u=pow(v,-1,p)
 for j in range(B+1):
  if y in t:
   k=(j*B+t[y])%l;z=a%g+g*k
   assert pow(2,z,p)==x
   return z
  y=y*u%p
 raise ValueError('no log')
used=set();rows=[];t0=time.time();M=G;As=list(base)
for idx,c in enumerate(P):
 for p,g,l in Q:
  if l in used:continue
  if p<=C:continue
  x=solve(c,p,g,l)
  if x is None:continue
  logs=[discrete_log(v,p,g,l,a) for v,a in zip(x,base)]
  assert (2+sum(x))%p==0 and (C+sum(ci*xi for ci,xi in zip(c,x)))%p==0
  assert all((a-z)%g==0 for a,z in zip(As,logs))
  As=[a+M*((z-a)*pow(M,-1,l)%l) for a,z in zip(As,logs)]
  M*=l;used.add(l);rows.append([list(c),p,g*l,logs]);break
 else:
  print('FAILED',idx,c,'elapsed',time.time()-t0,flush=True);break
 if (idx+1)%100==0:print(idx+1,'/',len(P),'max p',max(r[1] for r in rows),'elapsed',round(time.time()-t0,2),flush=True)
 if (idx+1)%100==0 or idx+1==len(P):
  with open(f'/tmp/chung_R{R}.json','w') as f:json.dump({'R':R,'base':base,'A':As,'M':M,'rows':rows,'total':len(P)},f)
print('done',len(rows),time.time()-t0,flush=True)
A=[a+(i+1)*M for i,a in enumerate(As)]
assert all(A[i+1]-A[i]>=R+1 for i in range(m-1))
for c,p,d,logs in rows:
 assert M%d==0 and all(a%d==z for a,z in zip(A,logs))
 assert (2+sum(pow(2,a%d,p) for a in A))%p==0
 assert (C+sum(ci*pow(2,a%d,p) for ci,a in zip(c,A)))%p==0
with open(f'/tmp/chung_R{R}.json','w') as f:json.dump({'R':R,'base':base,'A':A,'M':M,'rows':rows,'total':len(P)},f)
