#!/usr/bin/env python3
import sys,math
q=23;attempts=feasible=solutions=0
for line in sys.stdin:
 if not line.startswith('SMALL '):continue
 _,which,*numbers=line.split();K,a,b,c,s,v=map(int,numbers)
 A=(a,b,0,c,1);u=[0]*q;u[-2]=1;ai=pow(a,-1,K)
 for j in range(1,q):
  t=-ai*sum(A[l]*u[(j-l)%q] for l in range(5))%K
  if j>=q-4:assert t==(j==q-2)
  u[j]=t
 assert all(sum(A[l]*u[(j-l)%q] for l in range(5))%K==0 for j in range(q))
 if which=='X':
  X=[s*z%K for z in A];assert X[1]==v
  cap=K//max(X);d=X[4];B=X[1];r=(K*pow(B,-1,d))%d if d>1 else 0
  for t in range(r or d,cap+1,d):
   if math.gcd(t,K)>1:continue
   attempts+=1;Y=[t*z%K for z in u]
   if max(Y)>cap or not Y[-5] or B*t+d*Y[-5]!=K:continue
   if math.gcd(*Y)!=1 or len(set(Y)-{0})<2:continue
   feasible+=1
   if all(sum(X[l]*Y[(j-l)%q] for l in range(5))==(0 if j==0 else K) for j in range(q)):
    print('WITNESS',K,X,Y);solutions+=1
 else:
  assert which=='Y';Y=[s*z%K for z in u];assert Y[-5]==-v
  cap=K//max(Y);B=Y[-5];d=s;r=(K*pow(B,-1,d))%d if d>1 else 0
  for t in range(r or d,cap+1,d):
   if math.gcd(t,K)>1:continue
   attempts+=1;X=[t*z%K for z in A]
   if max(X)>cap or s*X[1]+B*t!=K:continue
   if min(X[i] for i in [0,1,3,4])<1 or math.gcd(*X)!=1 or len(set(X)-{0})<2:continue
   feasible+=1
   if all(sum(X[l]*Y[(j-l)%q] for l in range(5))==(0 if j==0 else K) for j in range(q)):
    print('WITNESS',K,X,Y);solutions+=1
print('counterpart scalar tests',attempts,'feasible pairs',feasible,'witnesses',solutions)
assert (attempts,feasible,solutions)==(507,0,0)
