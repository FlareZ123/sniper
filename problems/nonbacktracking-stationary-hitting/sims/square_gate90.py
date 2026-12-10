from fractions import Fraction as Q
from itertools import product

def inv(A):
 n=len(A);B=[[Q(x) for x in row]+[Q(i==j) for j in range(n)] for i,row in enumerate(A)]
 for i in range(n):
  p=next((k for k in range(i,n) if B[k][i]),None)
  if p is None:return None
  B[i],B[p]=B[p],B[i];v=B[i][i];B[i]=[x/v for x in B[i]]
  for j in range(n):
   if j!=i:
    v=B[j][i];B[j]=[x-v*y for x,y in zip(B[j],B[i])]
 return [r[n:] for r in B]

def gate(x,y,a,b,m):
 A=(1-Q(2*(x+y)-b,m))/2; B=(1-Q(2*(x+y)-a,m))/2; C=Q(x-y,2*m); g=Q(1,6)+Q(2*(x+y)-a-b,4*m)
 if A<=0 or B<=0 or A*B-C*C<=0 or g<=0:return None
 U=B/(A*B-C*C); V=A/(A*B-C*C); Z=-C/(A*B-C*C); G=1/g
 if not (4<=G<=5 and 2<=U<=3 and 2<=V<=3 and (U-2)*(V-2)>=Z*Z and (3-U)*(3-V)>=Z*Z):return None
 if G>2*min(U,V) or G/4-abs(Z)/2<1:return None
 f=[1,0,-1,0];q=[0,1,0,-1];h=[1,-1,1,-1]
 K=[[Q(1,4)+(3-U)*f[i]*f[j]/2+(3-V)*q[i]*q[j]/2-Z*(f[i]*q[j]+q[i]*f[j])/2+(5-G)*h[i]*h[j]/4 for j in range(4)] for i in range(4)]
 assert all(sum(r)==1 for r in K)
 if any(z<0 for r in K for z in r):return None
 # Duplicate ports iff exactly equal rows; no adjacent duplicates (triangle-free)
 if any(K[i]==K[(i+1)%4] for i in range(4)):return None
 reps=[];mult=[]
 for i in range(4):
  same=next((j for j,k in enumerate(reps) if K[k]==K[i]),None)
  if same is None:reps.append(i);mult.append(1)
  else:mult[same]+=1
 Kr=[[K[i][j] for j in reps] for i in reps];L=inv(Kr)
 if L is None:return None
 if any(L[i][i]>3 or any(L[i][j]>0 for j in range(len(L)) if i!=j) for i in range(len(L))):return None
 assert all(sum(r)==mult[i] for i,r in enumerate(L))
 return reps,L

# Additional direct-edge and second-shell checks, exact rational arithmetic.
def direct_patterns(L):
 from itertools import combinations
 possible=[(i,j) for i in range(4) for j in range(i+1,4) if L[i][j]<=-1]
 for mask in range(1<<len(possible)):
  E=[e for k,e in enumerate(possible) if mask>>k&1]
  deg=[sum(i in e for e in E) for i in range(4)]
  if any(d>2 for d in deg):continue
  if any(3-L[i][i]<Q(2-deg[i],3) or ((deg[i]==2)!=(L[i][i]==3)) for i in range(4)):continue
  yield E

def main():
 surv=[]
 for x,y,a,b in product((1,2),repeat=4):
  if x>y or a>b:continue
  for m in range(6,40):
   z=gate(x,y,a,b,m)
   if z and (len(z[0])<4 or list(direct_patterns(z[1]))):surv.append((x,y,a,b,m))
 expected=[(1,1,1,1,9),(1,1,1,1,12),(1,2,1,1,22),(2,2,1,1,21),(2,2,1,1,26),
           (2,2,1,1,28),(2,2,1,1,29),(2,2,1,1,30),(2,2,1,1,31),(2,2,1,1,32),
           (2,2,2,2,18),(2,2,2,2,24)]
 assert surv==expected
 for profile in surv:
  reps,L=gate(*profile)
  print('survivor',profile,'reps',reps,'L',L)
 # The forced matching of direct port edges at m=22.
 L=gate(1,2,1,1,22)[1];E=[(0,3),(1,2)]
 assert list(direct_patterns(L))==[E]
 S=[[Q(3 if i==j else -1 if (min(i,j),max(i,j)) in E else 0)-L[i][j] for j in range(4)]for i in range(4)]
 assert len({tuple(row) for row in S})==4 and inv(S) is None
 # At m=26, the forced opposite matching has a forbidden length 7/3.
 L=gate(2,2,1,1,26)[1];assert list(direct_patterns(L))==[[(0,2),(1,3)]];K=inv(L)
 C=[[Q(3 if i==j else -1 if (i-j)%4 in (1,3) else 0)-K[i][j] for j in range(4)] for i in range(4)]
 M=inv([[C[i][j]+Q(1,4) for j in range(4)] for i in range(4)])
 z=[K[k][0]-K[k][2] for k in range(4)]
 R=K[0][0]+K[2][2]-2*K[0][2]+sum(z[p]*M[p][q]*z[q] for p in range(4) for q in range(4))
 assert R==Q(15,26) and 26*(Q(2,3)-R)==Q(7,3)
 # All five profiles with no direct port edges, including the m=28 analytic elimination.
 data=[(28,17,12,5,12),(29,32,25,11,17),(30,45,37,18,17),(31,140,117,65,33),(32,143,118,77,14)]
 for m,dg,d,a,o in data:
  L=gate(2,2,1,1,m)[1];assert list(direct_patterns(L))==[[]]
  S=[[3*(i==j)-L[i][j] for j in range(4)] for i in range(4)]
  assert all(S[i][j]==Q(d if i==j else o if (i-j)%4==2 else a,dg) for i in range(4) for j in range(4))
 print('PASS: 306 scalar profiles, 12 survivors; m=22,26 exact exclusions and 5 second-shell targets')

if __name__=='__main__':main()
