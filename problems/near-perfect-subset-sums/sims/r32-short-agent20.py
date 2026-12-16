"""Q12 r=32 independent terminal shortening. Python 3 standard library only.
Conditional on the independently reviewed 161 signed C42 census and C9 scalar classification.
Optional --frontier path checks the 161-to-23 reduction from Agent49's Lean data.
"""
from math import comb,prod
N=comb(64,32); C=N//42; P=[3,7,11,17,19,37,41,43,47,53,59,61]
B=[
[0,0,0,1,0,0,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0],
[1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0],
[1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0,2,0,0],
[2,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0],
[0,1,1,1,1,1,1,1,1,0,1,1,1,1,1,0,1,1,0,1,1],
[3,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0],
[3,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0,2,0,0],
[1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1],
[4,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0],
[4,0,0,1,0,0,1,0,0,2,0,0,1,0,0,2,0,0,2,0,0],
[0,2,2,1,2,2,1,2,2,0,2,2,1,2,2,0,2,2,0,2,2],
[5,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0,2,0,0],
[1,1,1,1,1,1,1,2,1,1,1,1,1,1,2,1,1,1,1,1,1],
[2,1,1,1,1,1,1,1,1,1,1,1,1,1,2,1,1,1,1,1,1],
[2,1,1,1,1,1,1,2,1,1,1,1,1,1,1,1,1,1,1,1,1],
[3,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1],
[6,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0],
[6,0,0,1,0,0,1,0,0,2,0,0,1,0,0,2,0,0,2,0,0],
[2,1,1,1,1,1,1,2,1,2,1,1,1,1,2,2,1,1,2,1,1],
[4,1,1,1,1,1,1,1,1,2,1,1,1,1,1,2,1,1,2,1,1],
[7,0,0,1,0,0,1,0,0,3,0,0,1,0,0,3,0,0,3,0,0],
[4,1,1,1,1,1,1,2,1,2,1,1,1,1,2,2,1,1,2,1,1],
[6,1,1,1,1,1,1,1,1,2,1,1,1,1,1,2,1,1,2,1,1]]

def incidence(n):
 d=len(n);f=[[0]*d for _ in range(33)];f[0][0]=1
 for i,c in enumerate(n):
  for _ in range(c):
   for k in range(32,0,-1):f[k]=[x+f[k-1][(j-i)%d] for j,x in enumerate(f[k])]
 assert set(f[32])=={N//d}
 I=[i for i,x in enumerate(n) if x];D=[]
 for i in I:
  e=f[0][:]
  for k in range(1,32):e=[x-e[(j-i)%d] for j,x in enumerate(f[k])]
  D.append([e[(y-i)%d] for y in range(d)])
 return I,list(map(list,zip(*D)))

def affine(D,p,h):
 a=[[x%p for x in row]+[b%p] for row,b in zip(D,h)];r=0;m=len(a[0])-1;piv=[]
 for j in range(m):
  k=next((k for k in range(r,len(a)) if a[k][j]),None)
  if k is None:continue
  a[r],a[k]=a[k],a[r];u=pow(a[r][j],-1,p);a[r]=[x*u%p for x in a[r]]
  for i in range(len(a)):
   if i!=r and a[i][j]:c=a[i][j];a[i]=[(x-c*y)%p for x,y in zip(a[i],a[r])]
  piv.append(j);r+=1
 if any(row[-1] for row in a[r:]):return None,None
 part=[0]*m
 for i,j in enumerate(piv):part[j]=a[i][-1]
 basis=[]
 for j in range(m):
  if j not in piv:
   v=[0]*m;v[j]=1
   for i,k in enumerate(piv):v[k]=-a[i][j]%p
   basis.append(v)
 assert all(sum(x*y for x,y in zip(row,part))%p==b%p for row,b in zip(D,h))
 assert all(sum(x*y for x,y in zip(row,v))%p==0 for v in basis for row in D)
 return part,basis

def first(n,I,D,p):
 h=[(C*(y%p)-sum(x*n[i]*(i%p) for x,i in zip(row,I)))%(p*p) for y,row in enumerate(D)]
 assert all(x%p==0 for x in h)
 return affine(D,p,[x//p for x in h])

def profile(b):
 u=[3]*21;u[0]=7
 for i in [3,6,12]:u[i]=2
 return [b[i%21] if i%2 else u[i%21]-b[i%21] for i in range(42)]

from itertools import product
import json
W={0:([8,16],[2,22]),1:([8,16],[2,22]),2:([14,16],[2,28]),6:([8,16],[2,22]),8:([8,16],[2,22]),9:([8,16],[2,22]),11:([32,34,38,40],[4,10,20,26]),16:([4,16,20,38],[2,10,32,34]),17:([8,16],[2,22]),20:([8,10,16,20],[2,22,34,38]),5:([4,16,20,22,26,38],[2,8,10,32,34,40])}

def check_rows():
 certs=[]
 for j,(A,Z) in sorted(W.items()):
  b=B[j];n=profile(b);I,D=incidence(n)
  assert all(n[i]>0 for i in A+Z) and set(A).isdisjoint(Z)
  k=sum(n[i] for i in A);assert 0<k==sum(n[i] for i in Z)<=32
  v=[int(i in A)-int(i in Z) for i in I]
  assert sum(n[i]*i*x for i,x in zip(I,v))%42==0
  ws=[]
  for p in P:
   w,_=affine(list(zip(*D)),p,v);assert w is not None
   assert all((sum(w[y]*D[y][z] for y in range(42))-v[z])%p==0 for z in range(len(I)))
   if p in [3,7]:
    h=[(C*(y%p)-sum(x*n[i]*(i%p) for x,i in zip(row,I)))%(p*p) for y,row in enumerate(D)]
    assert all(x%p==0 for x in h)
    assert (sum(x*n[i]*(i%p) for i,x in zip(I,v))+sum(x*y for x,y in zip(w,h)))%(p*p)==0
   ws.append(w)
  certs.append((j,A,Z,ws))
  print('row certificate',j,'size',k,A,Z,flush=True)
 # explicit left nullspace witness at p=3 for 2 more profiles
 rejects=[]
 for j in [13,14]:
  n=profile(B[j]);I,D=incidence(n)
  h=[(C*(y%3)-sum(x*n[i]*(i%3) for x,i in zip(row,I)))%9 for y,row in enumerate(D)]
  assert all(x%3==0 for x in h)
  w,_=affine([*list(zip(*D)),[x//3 for x in h]],3,[0]*len(I)+[1]);assert w is not None
  assert all(sum(x*y for x,y in zip(w,col))%3==0 for col in zip(*D))
  assert sum(x*y for x,y in zip(w,h))%9==3
  rejects.append((j,w))
 print('direct both-type exclusions',len(certs),'cyclic inconsistency',len(rejects),flush=True)
 return certs,rejects

def tomography():
 def rot(b,u):
  c=[0]*21
  for i,x in enumerate(b):c[(7*(i%3)+3*u*(5*i%7))%21]=x
  return tuple(c)
 def col(b,z):return sum(b[(7*u+3*z)%21] for u in range(3))
 profiles={rot(b,u) for j,b in enumerate(B) if j not in W for u in [1,2,4]}
 groups={}
 for b in profiles:groups.setdefault(tuple(col(b,z) for z in range(7)),[]).append(b)
 tests=valid=0
 for t,bs in groups.items():
  for mats in product(bs,repeat=4):
   tests+=1;ok=True
   for x,y,z in product(range(3),range(3),range(7)):
    v=sum(b[(7*(u%3)+3*z)%21] for b,u in zip(mats,(x,y,x+y,x+2*y)))-t[z]
    cap=1 if (x,y)!=(0,0) else (5,0,0,1,0,1,1)[z]
    if not 0<=v<=3*cap or v%3:ok=False;break
   valid+=ok
 print('remaining elementary tomography',len(profiles),len(groups),tests,valid,flush=True);assert valid==0

def polycell(n,b,x,w,p):
 F=[1]+[0]*32;a=pow(w,x,p)
 for i in range(n):
  v=a if i>=b else -a
  for k in range(min(i+1,32),0,-1):F[k]=(F[k]+v*F[k-1])%p
 return F

def multiply(a,b,p):
 return [sum(a[i]*b[k-i] for i in range(k+1))%p for k in range(33)]

def root9(p):
 for w in range(2,p):
  if pow(w,9,p)==1 and pow(w,3,p)!=1:
   assert sum(pow(w,j,p) for j in range(9))%p==0;return w
 raise AssertionError(p)

def eval_signed(n,b,p,w):
 f=[1]+[0]*32
 for i in range(9):f=multiply(f,polycell(n[i],b[i],i,w,p),p)
 return f[32]

def cyclic():
 targets=sorted({tuple(sum(b[i] for i in range(u,21,3)) for u in range(3)) for j,b in enumerate(B) if j not in W and j not in [13,14]})
 print('remaining cyclic row targets',targets,flush=True)
 n=[8]+[7]*8;p=1009;w=root9(p);q=109;v=root9(q);s=127;z=root9(s)
 test=par=first=second=third=0
 for R in targets:
  opts=[]
  for u in range(3):
   out=[]
   for a in range(n[u]+1):
    for b in range(8):
     c=R[u]-a-b
     if not 0<=c<=7:continue
     pol=[1]+[0]*32
     for i,h in zip([u,u+3,u+6],[a,b,c]):pol=multiply(pol,polycell(n[i],h,i,w,p),p)
     out.append(((a,b,c),pol))
   opts.append(out)
  for A,fa in opts[0]:
   for D,fd in opts[1]:
    f=multiply(fa,fd,p)
    for E,fe in opts[2]:
     test+=1
     b=[A[0],D[0],E[0],A[1],D[1],E[1],A[2],D[2],E[2]]
     if (b[3]+b[6])%2!=1 or (b[1]+b[8])%2!=(b[4]+b[5])%2 or (b[1]+b[8])%2!=(b[7]+b[2])%2:continue
     par+=1
     if sum(f[k]*fe[32-k] for k in range(33))%p:continue
     first+=1
     if eval_signed(n,b,q,v):continue
     second+=1
     if eval_signed(n,b,s,z):continue
     third+=1
     # exact signed cyclic DP for any final modular zero
     dp=[[0]*9 for _ in range(33)];dp[0][0]=1
     for i,h in enumerate(n):
      for j in range(h):
       sg=-1 if j<b[i] else 1
       for k in range(32,0,-1):dp[k]=[x+sg*dp[k-1][(y-i)%9] for y,x in enumerate(dp[k])]
     assert any(dp[32]),(R,b)
 print('remaining cyclic signed C9',test,par,first,second,third,'->0',flush=True)
if __name__=='__main__':
 import argparse
 parser=argparse.ArgumentParser(description=__doc__)
 parser.add_argument('--frontier',help='Agent49 R32LiftAgent49.lean containing the 161 literal profiles')
 parser.add_argument('--json',help='optional output of checked row witnesses')
 args=parser.parse_args()
 if args.frontier:
  s=open(args.frontier).read(); x=s[s.index('def signedCensus'):]; x=x[:x.index('def liftRejects')]
  arr=json.loads(x[x.index('[['):x.rindex(']]')+2]);assert len(arr)==161
  passed=[]
  for b in arr:
   n=profile(b);I,D=incidence(n)
   if first(n,I,D,7)[0] is not None:passed.append(b)
  assert passed==B
  print('independently reconstructed frontier: 161 -> 23',flush=True)
 c,r=check_rows();tomography();cyclic()
 if args.json:
  with open(args.json,'w') as f:json.dump({'collisions':c,'inconsistent':r},f)
