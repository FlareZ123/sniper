#!/usr/bin/env python3
from collections import Counter
import sys
P=[1,3,9,27,81];N=243
A=[[sum(p*((a//p+b//p)%3) for p in P) for b in range(N)] for a in range(N)]
neg=[A[x][x] for x in range(N)]
D=[[sum((a//p%3)*(b//p%3) for p in P)%3 for b in range(N)] for a in range(N)]
def cf(a):
 q=[0]*N;q[0]=1
 for x in a:
  old=q;q=[(old[t]-old[A[t][neg[x]]])%3 for t in range(N)]
 return q
def rank(M):
 M=[r[:] for r in M];k=0
 for j in range(len(M[0])):
  i=next((i for i in range(k,len(M)) if M[i][j]),None)
  if i is None:continue
  M[i],M[k]=M[k],M[i]
  if M[k][j]==2:M[k]=[2*x%3 for x in M[k]]
  for i in range(k+1,len(M)):
   v=M[i][j]
   if v:M[i]=[(a-v*b)%3 for a,b in zip(M[i],M[k])]
  k+=1
 return k
hist=Counter();hh=Counter();mult=Counter()
for line in open(sys.argv[1]):
 if not line[0].isdigit():continue
 a=P+list(map(int,line.split()[:4]));q=cf(a)
 l=sum(p*((q[p]-1)%3) for p in P)
 assert all(q[t]==(1+D[l][t])%3 for t in range(N))
 b=[D[l][x] for x in a];m=sum(x!=0 for x in b);mult[m]+=1
 if m!=3:continue
 h=[x for x,v in zip(a,b) if v==0];e=[x for x,v in zip(a,b) if v==1];f=[x for x,v in zip(a,b) if v==2][0];assert len(e)==2
 W={0};B=[]
 for x in range(1,N):
  if D[l][x] or x in W:continue
  B.append(x);W|={A[y][x] for y in W}|{A[y][neg[x]] for y in W}
  if len(B)==4:break
 qh=cf(h);T=0
 for x in h:T=A[T][x]
 center=neg[T];c=qh[center]
 Q=lambda x:(qh[A[center][x]]-c)%3
 M=[[(Q(A[x][y])-Q(x)-Q(y))%3 for y in B] for x in B]
 r=rank(M)
 br=rank([[x//p%3 for p in P] for x in h])
 if r==1:assert br==3 and c==1 and sum(Q(x)==0 for x in W)==27
 if r==2:assert br==4 and c==0 and sum(Q(x)==0 for x in W)==45
 s=A[e[0]][f];t=A[e[1]][f];z=A[s][t]
 assert all((Q(A[z][x])-Q(z)-Q(x))%3==0 for x in B)
 if r==4:assert z==0
 hist[r,c,z==0]+=1;hh[r]+=1
assert dict(mult)=={1:122,3:503,4:75,5:865,6:216,7:785,8:154,9:324}
assert dict(hh)=={1:190,2:240,3:59,4:14}
print('multiplicity',sorted(mult.items()),'quadratic rank',sorted(hh.items()),'rank,center constant,s+t zero',sorted(hist.items()))
