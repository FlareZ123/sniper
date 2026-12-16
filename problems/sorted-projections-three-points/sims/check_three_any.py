"""Independent exact finite-field diagnostics; proof is the analytic construction."""
import numpy as np
import random
P=1000003
rng=random.Random(33)
T=[((1,0),(0,1)),((0,1),(-1,-1)),((-1,-1),(1,0)),((0,1),(1,0)),((1,0),(-1,-1)),((-1,-1),(0,1))]
def rk(rows,n):
 if len(rows)==0:return 0
 a=np.array(rows,dtype=np.int64)%P
 r=0
 for j in range(n):
  ii=np.nonzero(a[r:,j])[0]
  if not len(ii):continue
  i=r+int(ii[0]);a[[r,i]]=a[[i,r]]
  a[r]=(a[r]*pow(int(a[r,j]),-1,P))%P
  a[r+1:]=(a[r+1:]-a[r+1:,j:j+1]*a[r:r+1])%P
  r+=1
  if r==len(a):break
 return r
def bound2(q,d,e):return max(0,4*q,2*(q+d),2*(q+e),q+d+e,3*q+d+e)
def run(k,c):
 m=sum(c);q=2*k-m;E=sum(c[:3]);O=sum(c[3:]);d=max(0,2*max(c[:3])-E);e=max(0,2*max(c[3:])-O)
 b=bound2(q,d,e);assert b%2==0
 rows=[];zeros=[0]*k
 for s,num in enumerate(c):
  for _ in range(num):
   v=[rng.randrange(P) for _ in range(k)]
   for a in range(2):
    row=[-T[s][a][0]*x for x in v]+[-T[s][a][1]*x for x in v]
    row+=v+zeros if a==0 else zeros+v
    rows.append(row)
 dim=4*k-rk(rows,4*k)
 assert dim==b//2,(k,c,dim,b//2)
 for t in range(6):
  # Substitute y=T_t x in the original rows to calculate plane restriction.
  mat=[]
  for row in rows:
   x,y,z,w=[np.array(row[i*k:(i+1)*k]) for i in range(4)]
   mat.append(list(x+T[t][0][0]*z+T[t][1][0]*w)+list(y+T[t][0][1]*z+T[t][1][1]*w))
  P0=E if t<3 else O;oppmax=max(c[3:] if t<3 else c[:3]);dt=2*c[t]-P0
  got=2*k-rk(mat,2*k);exp=max(0,q+dt,k-m+c[t]+oppmax)
  assert got==exp,(k,c,t,got,exp)
 return dim
for k in range(2,13):
 for m in range(0,4*k+1):
  for _ in range(8):
   c=[0]*6
   # both balanced and strongly biased samples
   w=[rng.randrange(1,10)**rng.randrange(1,4) for _ in c]
   for t in rng.choices(range(6),weights=w,k=m):c[t]+=1
   run(k,c)
print('PASS: 2552 patterns, seven exact ranks per pattern' if False else 'PASS: '+str(sum((4*k+1)*8 for k in range(2,13)))+' patterns; seven exact modular ranks per pattern; seed 33, prime 1000003')
