"""Close the exceptional four-exception good-cross family.
Exact certificates for p=11,13,17,19 and b=2,p>=23.
Remaining b>=3 is the analytic interpolation argument in the proof.
"""
import itertools as I
from fractions import Fraction as F
from math import gcd,lcm,prod
import numpy as np
from mass_p1_three_exceptions_agent44 import dot,profiles,primes
E=(4,5,8,12);Q=(6,7)
G=dict(profiles(E))[Q]
MODE={}
for w,g in enumerate(G):
 u=tuple(dot(w,t)for t in E);MODE[u]=min(g,MODE.get(u,100))
assert sorted(MODE.values())==[0,0,1,1,1,2,2,3]
def comps(n,k):
 if k==1:yield(n,);return
 for a in range(n+1):
  for b in comps(n-a,k-1):yield(a,)+b
def cols(d):return [(u,e)for u,g in MODE.items()if g<=3 for s in range(4-g)for e in comps(s,d)]
def sign(u,par):return (-1)**sum(x*y for x,y in zip(u,par))
def row(cs,z,par):return [sign(u,par)*prod(a**b for a,b in zip(z,e))for u,e in cs]
def cert_mod(A,b,p):
 A=np.asarray(A,dtype=np.int64)%p;b=np.asarray(b,dtype=np.int64)%p
 n,d=A.shape
 piv=[];vs=[];rhs=[];certs=[];ids=[]
 for i,v0 in enumerate(A):
  v=v0.copy();z=int(b[i]);alpha=np.zeros(len(ids)+1,dtype=np.int64);alpha[-1]=1
  for k,j in enumerate(piv):
   a=int(v[j])
   if a:
    v=(v-a*vs[k])%p;z=(z-a*rhs[k])%p
    alpha[:len(certs[k])]=(alpha[:len(certs[k])]-a*certs[k])%p
  rem=np.flatnonzero(v)
  if len(rem):
   j=int(rem[0]);inv=pow(int(v[j]),-1,p)
   piv.append(j);vs.append(v*inv%p);rhs.append(z*inv%p);certs.append(alpha*inv%p);ids.append(i)
  elif z:
   support=ids+[i]
   assert np.all(alpha@A[support]%p==0)
   assert int(alpha@b[support])%p==z
   return len(piv),int(np.count_nonzero(alpha)),z
 return None
def cert_Q(A,b):
 d=len(A[0]);piv={}
 for i,r in enumerate(A):
  v=list(map(F,r))+[F(b[i])];cert={i:F(1)}
  for j in range(d):
   a=v[j]
   if not a:continue
   if j not in piv:
    piv[j]=([x/a for x in v],{k:x/a for k,x in cert.items()});break
   w,c=piv[j];v=[x-a*y for x,y in zip(v,w)]
   for k,x in c.items():cert[k]=cert.get(k,0)-a*x
  else:
   if not v[-1]:continue
   den=lcm(*(x.denominator for x in cert.values()));c={k:int(x*den)for k,x in cert.items()if x};g=gcd(*c.values());c={k:x//g for k,x in c.items()}
   assert all(sum(x*A[k][j]for k,x in c.items())==0 for j in range(d))
   rhs=sum(x*b[k]for k,x in c.items());assert rhs
   return rhs,c
 return None
def b2_matrix():
 # n4=(p-2,p-1), n5=5. Eliminate second type4 count.
 # Coordinates x,y,c,d. For every central k, y in [0,5], all x-coefficients vanish.
 cs=cols(4);A=[];b=[];tags=[]
 for c,d in I.product(range(2),range(4)):
  j=c+d;ks=(1-(j//2)%2,) if j%2==0 else (0,1)
  for kpar in ks:
   for y in range(6):
    par=((kpar-y)%2,y%2,c%2,d%2)
    for i in range(4):
     A.append([sign(u,par)*y**e[1]*c**e[2]*d**e[3] if e[0]==i else 0 for u,e in cs]);b.append(0);tags.append(('central',c,d,kpar,y,i))
 # Low even-j points and their actual complements. All entries use residues -2,-1,5,1,3.
 ns=(-2,-1,5,1,3)
 for c,d in I.product(range(2),range(4)):
  j=c+d
  if j%2:continue
  k=j//2
  for x,x2,y in comps(k,3):
   par=((x+x2)%2,y%2,c%2,d%2)
   z=(x,y,c,d)
   A.append(row(cs,z,par));b.append(int(j==0));tags.append(('low',x,x2,y,c,d))
   par2=(1-par[0],1-par[1],1-par[2],1-par[3])
   z2=(ns[0]-x,ns[2]-y,1-c,3-d)
   A.append(row(cs,z2,par2));b.append(-int(j==0));tags.append(('high',x,x2,y,c,d))
 return A,b,tags
def check_b2():
 A,b,tags=b2_matrix();ans=cert_Q(A,b);assert ans is not None
 rhs,c=ans;print('b2 rational',len(A),len(A[0]),'rhs',rhs,'support',len(c),'prime factors',primes(abs(rhs)),flush=True)
 assert (len(A),len(A[0]),abs(rhs))==(314,126,1)
 return rhs,c,tags
def chunks(n,p):
 k=(n+p-2)//(p-1)
 return tuple(n//k+(i<n%k)for i in range(k))
def check_finite(p,a,b):
 n4=chunks(2*a+1,p);n5=chunks(2*b+1,p);ns=n4+n5+(1,3);ts=(4,)*len(n4)+(5,)*len(n5)+(8,12)
 rows=[];rhs=[]
 for x in I.product(*(range(n+1)for n in ns)):
  if (2*sum(x[:-2])-sum(x[-2:]))%p:continue
  rows.append(x);rhs.append(int(not any(x))-int(x==ns))
 X=np.array(rows,dtype=np.int64);Y=np.array(rhs)
 z=np.delete(X,len(ns)-3,axis=1);cs=cols(z.shape[1])
 pc={e:np.prod(np.power(z,np.array(e),dtype=np.int64)%p,axis=1)%p for u,e in cs}
 sg={u:1-2*(X@np.array([u[E.index(t)]for t in ts])%2)for u,e in cs}
 A=np.column_stack([sg[u]*pc[e] for u,e in cs]);ans=cert_mod(A,Y,p)
 assert ans is not None,(p,a,b)
 print('finite',p,b,'rows',len(rows),'cols',len(cs),'certificate',ans,flush=True)
 return ans
if __name__=='__main__':
 check_b2();n=0
 for p in (11,13,17,19):
  for b in range(2,(p-1)//2+1):
   check_finite(p,p-b,b);n+=1
 assert n==24
 print('PASS: uniform b=2 and every finite boundary',flush=True)
