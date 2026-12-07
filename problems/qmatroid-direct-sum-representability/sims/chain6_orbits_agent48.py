# Primitive polynomial two-chain five-spaces in P6 over F3, exact PGL coverage.
from itertools import product
P=[3**i for i in range(16)]
def dec(a,n=7):return [(a//P[i])%3 for i in range(n)]
def enc(a):return sum(x%3*P[i] for i,x in enumerate(a))
def add(a,b):return enc([x+y for x,y in zip(dec(a),dec(b))])
def neg(a):return enc([-x for x in dec(a)])
def mul(a,b):
 c=[0]*7
 for i,x in enumerate(dec(a)):
  for j,y in enumerate(dec(b)):
   if x*y:
    assert i+j<7
    c[i+j]+=x*y
 return enc(c)
def deg(a):
 if not a:return -1
 for d in range(6,-1,-1):
  if a>=P[d]:return d

def mon(a):return a if not a or a//P[deg(a)]==1 else neg(a)
def rem(a,b):
 b=mon(b);d=deg(b)
 while a and deg(a)>=d:
  k=deg(a)-d;v=b*P[k]
  a=add(a,neg(v) if a//P[deg(a)]==1 else v)
 return a

def gcd(a,b):
 while b:a,b=b,rem(a,b)
 return mon(a)
def rref(vs):
 piv=[0]*7
 for x in vs:
  while x:
   d=deg(x)
   if piv[d]:x=add(x,neg(piv[d]) if x//P[d]==1 else piv[d])
   else:piv[d]=mon(x);break
 for i in range(7):
  if piv[i]:
   for j in range(i+1,7):
    z=(piv[j]//P[i])%3
    if z:piv[j]=add(piv[j],neg(piv[i]) if z==1 else piv[i])
 return tuple(x for x in piv if x)

fam={}
for d in range(5):
 for g in range(P[d],2*P[d]):
  free=[i for i in range(6) if i not in (d,d+1)]
  for j in range(4):
   for cs in product(range(3),repeat=j):
    f=P[free[j]]+sum(c*P[i] for c,i in zip(cs,free))
    if gcd(f,g)!=1:continue
    A=rref([g,g*3,g*9,f,f*3])
    if len(A)!=5 or deg(A[-1])!=6:continue
    fam.setdefault(A,(g,f))
print('family',len(fam))
ms=[]
for a,b,c,d in product(range(3),repeat=4):
 if (a*d-b*c)%3==0:continue
 if next(v for v in (a,b,c,d) if v)!=1:continue
 t=[]
 for i in range(7):
  p=1
  for _ in range(i):p=mul(p,b+3*a)
  for _ in range(6-i):p=mul(p,d+3*c)
  t.append(p)
 ms.append(t)
assert len(ms)==24

def transform(A,t):
 out=[]
 for a in A:
  x=0
  for i,v in enumerate(dec(a)):
   if v:x=add(x,t[i] if v==1 else neg(t[i]))
  out.append(x)
 return rref(out)
seen=set();reps=[]
for A in sorted(fam):
 if A in seen:continue
 orb={transform(A,t) for t in ms}
 assert orb<=fam.keys() and A in orb and not (orb&seen)
 seen|=orb
 reps.append((A,fam[A],len(orb)))
assert len(seen)==len(fam)
print('reps',len(reps))
with open('chain6_reps.txt','w') as f:
 for A,(g,h),n in reps:
  f.write(' '.join(map(str,(*A,g,h,n)))+'\n')
print('sizes', {n:sum(r[2]==n for r in reps) for n in {r[2] for r in reps}})
