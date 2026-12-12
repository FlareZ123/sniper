"""Exact standard-library replay of A28 seven-collinear octic pole elimination.
Compile OcticSevenCollinear28.cpp alongside OcticJet12.cpp; redirect to rich.out.
python verify_octic_rich28.py rich.out
"""
from pathlib import Path
from collections import Counter
from math import comb,prod
from itertools import product
import sys
q=17
vs=[(j,h) for j in range(1,9) for h in range(j+1)]
def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,u in enumerate(a):
  for j,v in enumerate(b):c[i+j]=(c[i+j]+u*v)%q
 return c
def trim(a):
 while len(a)>1 and a[-1]==0:a.pop()
 return a
def div(a,b):
 a=trim(a[:]);b=trim(b[:]);c=[0]*max(1,len(a)-len(b)+1)
 while len(a)>=len(b) and any(a):
  d=len(a)-len(b);v=a[-1]*pow(b[-1],-1,q)%q;c[d]=v
  for j,z in enumerate(b):a[d+j]=(a[d+j]-v*z)%q
  trim(a)
 return trim(c),a
def rref(A,n):
 A=[[a%q for a in row] for row in A];assert all(len(a)==n for a in A);k=0;piv=[]
 for j in range(n):
  i=next((i for i in range(k,len(A)) if A[i][j]),None)
  if i is None:continue
  A[k],A[i]=A[i],A[k];A[k]=[a*pow(A[k][j],-1,q)%q for a in A[k]]
  for i in range(len(A)):
   if i!=k and A[i][j]:
    z=A[i][j];A[i]=[(a-z*b)%q for a,b in zip(A[i],A[k])]
  piv.append(j);k+=1
 return A[:k],piv
def null(A,n):
 R,piv=rref(A,n);out=[]
 for j in range(n):
  if j in piv:continue
  v=[0]*n;v[j]=1
  for i,t in enumerate(piv):v[t]=-R[i][j]%q
  out.append(v)
 return out
def vm(v,M,n):return [sum(a*b for a,b in zip(v,col))%q for col in zip(*M)] if M else [0]*n
def transpose(A,n):return [list(col) for col in zip(*A)] if A else [[] for _ in range(n)]
def projective(B):
 for i in range(len(B)):
  for vals in product(range(q),repeat=len(B)-i-1):yield vm([0]*i+[1]+list(vals),B,len(B[0]))
L=iter(Path(sys.argv[1] if len(sys.argv)>1 else 'rich.out').read_text().splitlines())
stats=Counter();highstats=Counter();leading=Counter();tests=Counter();Ntypes=0
for line in L:
 if not line.startswith('TYPE '):continue
 _,*t=line.split();s=list(map(int,t[:8]));k=int(t[-1]);C=[list(map(int,next(L).split())) for _ in range(k)]
 assert s[7]==17 and len(set(s[:7]))==7 and all(len(w)==44 for w in C)
 stats[k]+=1;Ntypes+=1;ps=[divmod(p,17) for p in s];data=[]
 for W in C:
  sl=[]
  for i,(x,y) in enumerate(ps[:7]):
   den=[1]
   for j,(u,v) in enumerate(ps):
    if i!=j:den=mul(den,[(y-v)%q,(x-u)%q])
   num=[0]*9
   for c,(j,h) in zip(W,vs):
    for t in range(9-j):num[j-h+t]=(num[j-h+t]-c*comb(8-j,t)*x**t*y**(8-j-t))%q
   a,b=div(num,den);assert len(a)<=6 and len(b)==1;sl.append((a+[0]*(6-len(a)),b[0]))
  data.append(sl)
 pole=[[sl[i][1] for sl in data] for i in range(7)]
 coeff={d:[[sl[i][0][d] for i in range(7)] for sl in data] for d in range(2,6)}
 hi,pp=rref(coeff[5],7);assert len(hi)<=1
 normal=[[w[vs.index((j,0))] for w in C] for j in range(3,9)]
 assert len(rref(normal+transpose(coeff[5],7),k)[0])==len(rref(normal,k)[0])
 if hi:
  z=sum(v==0 for v in hi[0])
  if z>1:
   assert z==2 and k==6
   zero=[i for i,v in enumerate(hi[0]) if not v]
   A=[pole[i] for i in zero]
   B=null(A,k);assert len(B)==4
   lead=coeff[5];S=[a for a in range(q) if a not in s[:7] or a in [s[i] for i in zero]];assert len(S)==12
   weights=[pow(prod((a-b)%q for b in S if b!=a)%q,-1,q) for a in S]
   den=[prod((s[i]-s[j])%q for j in range(7) if j!=i)%q for i in range(7)]
   tested=survive=0
   for v in projective(B):
    if not any(vm(v,lead,7)):continue
    tested+=1;valid=True
    for i,y in enumerate(s[:7]):
     pol=[sum(v[j]*data[j][i][0][d] for j in range(k))%q for d in range(6)]
     rem=sum(v[j]*data[j][i][1] for j in range(k))%q
     vals=[]
     for a in S:
      if a==y:assert rem==0;vals.append(0);continue
      r=(sum(pol[d]*pow(a,d,q) for d in range(6))+rem*pow(den[i]*(y-a)%q,-1,q))%q
      vals.append((y-a)*r*r%q)
     if any(sum(w*u*pow(a,h,q) for w,u,a in zip(weights,vals,S))%q for h in (0,1)):
      valid=False;break
    if valid:survive+=1;print('HIGH SURV',v)
   print('special high-degree cases',tested,survive)
   assert tested==4913 and survive==0
  highstats[z]+=1
 N=null(pole+transpose(coeff[5],7),k)
 for d in (4,3,2):
  Ld=[vm(v,coeff[d],7) for v in N];R,piv=rref(Ld,7);r=len(R)
  leading[d,r]+=1
  for c in projective(R):
   tests[d]+=1
   violated=False
   for h in range(2,10):
    if d*h+1>10:break
    for ell in range(min((d-1)*h,11-h)):
     if sum(pow(y,ell,q)*pow(u,h,q) for y,u in zip(s[:7],c))%q:violated=True;break
    if violated:break
   assert violated,(s,d,c)
  N=[vm(v,N,k) for v in null(transpose(Ld,7),len(N))]
 assert not N,(s,N)
assert Ntypes==75 and stats=={5:57,6:17,8:1}
assert highstats=={0:12,1:4,2:1}
print('PASS: types',Ntypes,'complement dimensions',dict(stats),'degree-five nonzero types',dict(highstats))
print('leading ranks',dict(sorted(leading.items())),'projective vectors checked',dict(tests))
