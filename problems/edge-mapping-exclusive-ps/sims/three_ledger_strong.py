from itertools import product
from collections import defaultdict

def cases(q,k):
 Q=sum(q)
 for mask in range(64):
  bits=iter([(mask>>j)&1 for j in range(6)])
  R=[[0 if i==j else next(bits) for j in range(3)] for i in range(3)]
  b=[sum(row) for row in R]; m=[sum(R[i][j]*R[j][i] for j in range(3)) for i in range(3)];B=sum(m)//2
  sz=[q[i]-b[i] for i in range(3)]
  kap=[1 if q[i]<=4 else 2 for i in range(3)]
  Z=[min(2*q[i],10*k[i]-2*q[i],4*k[i],2*q[i]-q[i]*(q[i]-1)//2 if kap[i]==1 else 2*q[i]) for i in range(3)]
  ub=[sum(min(q[j]-m[j]-(1 if R[j][i] and not R[i][j] else 0), (q[j]-1 if R[j][i] else Z[j])) for j in range(3) if j!=i)//2 for i in range(3)]
  for Dbits in product(range(2),repeat=3):
   D=sum(Dbits)
   lb=[]
   for i in range(3):
    if q[i]<=4:lb.append(int(q[i]>m[i]))
    elif q[i]==8:lb.append(int(m[i]<2))
    elif q[i]==7:lb.append(int(Dbits[i] and m[i]<2))
    else:lb.append(0)
   for p in product(*(range(lb[i],ub[i]+1) for i in range(3))):
    H=sum(p)
    for S in range(7-D,Q+1,2):
     for L in range(S+1):
      if any(L>3*kap[i]*p[i] for i in range(3)):continue
      low=[max(0,L-kap[i]*p[i],L-Z[i]) for i in range(3)]
      high=[min(L,2*kap[i]*p[i],sz[i],sz[i]+2*kap[i]*p[i]-L,2 if q[i]==4 and b[i]==0 else L) for i in range(3)]
      if q==(4,8,8) and mask==63:continue
      if q==(4,8,8) and mask==0 and 4*H+3*S-L>29:continue
      if any(a>b for a,b in zip(low,high)):continue
      for n in range(max(S,max(sz),(sum(sz)+2)//3),Q-2*B-2*S+L-H+1):
       if any(sz[i]>n for i in range(3)):continue
       lows=[max(low[i],sz[i]-(n-L)) for i in range(3)]
       if any(a>b for a,b in zip(lows,high)):continue
       extSite=sum(max(0,2*p[i]-sum(q[j]-1 for j in range(3) if j!=i and R[j][i])) for i in range(3))
       if extSite+3*L-sum(high)>sum(Z):continue
       yield mask,(Dbits,p,S,L,n,tuple(lows),tuple(high),B)
