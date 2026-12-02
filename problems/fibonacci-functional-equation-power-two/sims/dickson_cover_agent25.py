from math import lcm
from orbit_label_multiplicity_agent25 import order,prime

def mul(A,B,p):
 C=[0]*(len(A)+len(B)-1)
 for i,a in enumerate(A):
  for j,b in enumerate(B): C[i+j]=(C[i+j]+a*b)%p
 return C

def dickson(n,w,p):
 A,B=[2],[0,1]
 for k in range(2,n+1):
  C=[0]+B
  for j,a in enumerate(A): C[j]=(C[j]-w*a)%p
  A,B=B,C
 return B if n else A

def test(p):
 a,b=[a for a in range(p) if (a*a-a-1)%p==0]
 A,B=order(a,p),order(b,p)
 if A>B: a,b,A,B=b,a,B,A
 L=lcm(A,B); n=L//2
 d=order(a*pow(b,-1,p)%p,p)
 H={pow(a*pow(b,-1,p)%p,k,p) for k in range(d)}
 seen=set();count=0
 for v in range(1,p):
  if v in seen: continue
  seen.update(v*h%p for h in H)
  xs=[(pow(a,k,p)+v*pow(b,k,p))%p for k in range(L)]
  if 0 in xs or len(set(xs))!=L:continue
  # Orbit representatives (u=1,v); any scalar multiple follows by homogeneity.
  w=v;c=(1+pow(v,n,p))%p;c1=(pow(a,n,p)+pow(b*v,n,p))%p
  f=dickson(n,w,p);f[0]=(f[0]-c)%p
  g=dickson(n,-w,p);g[0]=(g[0]-c1)%p
  actual=[1]
  for x in xs:actual=mul(actual,[-x%p,1],p)
  assert actual==mul(f,g,p),(p,v)
  if A==B and d%2==1:
   assert all(x==0 for k,x in enumerate(actual) if k%4)
   assert actual[0]==-pow(1+pow(v,d,p),4,p)%p
  count+=1
 return count

counts={}
for p in range(7,522):
 if prime(p) and len([a for a in range(p) if (a*a-a-1)%p==0])==2: counts[p]=test(p)
print('small split primes',len(counts),'admissible ratio prototypes',sum(counts.values()))
for p in (2161,3001,3571):print(p,test(p))
