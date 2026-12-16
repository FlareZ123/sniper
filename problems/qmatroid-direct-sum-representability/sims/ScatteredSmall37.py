from itertools import product

def rem(a,b,q):
 a=list(a)
 for i in range(len(a)-1,len(b)-2,-1):
  c=a[i]
  for j,x in enumerate(b): a[i-len(b)+1+j]=(a[i-len(b)+1+j]-c*x)%q
 return a[:len(b)-1]

def check(q,p,W):
 d=5
 vals=list(product(range(q),repeat=d)); one=(1,0,0,0,0)
 assert all(any(rem(p,(*c,1),q)) for k in (1,2) for c in product(range(q),repeat=k))
 def mul(a,b):
  c=[0]*9
  for i,x in enumerate(a):
   for j,y in enumerate(b): c[i+j]=(c[i+j]+x*y)%q
  return tuple(rem(c,p,q))
 def add(a,b):return tuple((x+y)%q for x,y in zip(a,b))
 def scl(a,b):return tuple(x*b%q for x in a)
 def scale(l,v):return sum((mul(l,v[i:i+d]) for i in (0,d,2*d)),())
 def rank(a):
  a=[list(r) for r in a];r=0
  for j in range(len(a[0])):
   k=next((k for k in range(r,len(a)) if a[k][j]),None)
   if k is None:continue
   a[r],a[k]=a[k],a[r];a[r]=[x*pow(a[r][j],-1,q)%q for x in a[r]]
   for k in range(r+1,len(a)):
    c=a[k][j];a[k]=[(x-c*y)%q for x,y in zip(a[k],a[r])]
   r+=1
   if r==len(a):break
  return r
 ls=[v for v in vals if any(v[1:])]
 assert all(rank(W+[scale(l,v) for v in W])==14 for l in ls)
 # independently check PGL orbit classification, each orbit of a representative is all ratios of independent vectors of <1,l>.
 def inv(a):return next(b for b in vals if mul(a,b)==one)
 S=set(ls); reps=[]
 while S:
  a=min(S);reps.append(a)
  orbit={add(scl(one,b),scl(a,c)) for b in range(q) for c in range(1,q)}
  for c in range(q):
   ia=inv(add(a,scl(one,c)))
   orbit.update(add(scl(one,b),scl(ia,e)) for b in range(q) for e in range(1,q))
  assert len(orbit)==q*(q*q-1) and orbit<=S
  S-=orbit
 assert len(reps)==q*q+1
 print('q',q,'rank checks',len(ls),'PGL reps',reps)
 return reps

if __name__=='__main__':
 W3=[(0,0,1,1,2,2,1,2,2,1,1,0,1,0,2),(2,2,1,2,1,1,1,1,0,2,2,1,1,1,1),(1,1,1,1,2,1,2,0,1,0,0,1,0,1,0),(2,0,0,2,1,2,2,2,0,2,2,0,0,0,0),(1,0,0,2,2,2,2,2,0,2,2,1,1,0,0),(0,1,2,2,2,1,0,2,0,1,0,0,0,0,1),(1,2,0,1,1,2,2,2,2,0,0,0,2,1,0)]
 W2=[tuple((v>>i)&1 for i in range(15)) for v in [1,32,1024,16882,28885,535,28339]]
 check(2,[1,0,1,0,0,1],W2)
 check(3,[1,2,0,0,0,1],W3)
