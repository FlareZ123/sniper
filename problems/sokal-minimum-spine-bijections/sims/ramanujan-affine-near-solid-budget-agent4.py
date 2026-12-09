from math import comb,factorial
from fractions import Fraction as F

Rmax=64
Vmax=12
fact=[factorial(i) for i in range(2*Rmax+4)]
R=[[0]*(Vmax+1) for _ in range(Rmax+4)];R[0][0]=1
for n in range(1,len(R)):
 for v in range(Vmax+1):R[n][v]=(n-1)*R[n-1][v]+(R[n-1][v-1] if v else 0)
H=[F(0)]
for m in range(1,3*Rmax+5):H.append(H[-1]+F(1,m))
assert H[63]<5
# All positive (1-x) U_k U_b coefficient numerators, scaled by k! b!
D={}
for k in range(1,Rmax):
 for b in range(1,Rmax):
  p=[sum(R[k][j]*R[b][v-j] for j in range(v+1)) for v in range(Vmax+1)]
  D[k,b]=[max(p[v]-p[v-1],0) for v in range(2,Vmax+1)]

def zbound(r,S):
 n=r+S-1
 num=[0]*(Vmax-1)
 for k in range(max(1,S),r):
  for b in range(1,r-1):
   d=min(r-k,r-1-b)
   if d<1:continue
   fac=comb(d+k,k+1)*fact[n-k]*(fact[r]//fact[b+1])
   for v,p in enumerate(D[k,b]):num[v]+=p*fac
 return max((F(a,fact[r]*R[n+1][v]) for v,a in enumerate(num,2) if a),default=F(0))

if __name__=='__main__':
 margins=[]
 for r in range(29,64):
  z=[zbound(r,S) for S in range(4)]
  res=sum(c*a for c,a in zip([1,4,6,4],z))
  costs=[res+44*(H[r+1]+1)+4*r-5+4*H[r+1],
         44*(H[3*r+2]+1)+4*r-1,
         res+32*(H[r+1]+1)+16+F(15*r,16),
         32*(H[3*r+2]+1)+16]
  for cost in costs:
   margin=F(r*(r-1),2)-3-cost
   assert margin>14, (r,margin)
   margins.append(margin)
 print('PASS',len(margins),'exact rational inequalities; minimum margin > 14:',float(min(margins)))
