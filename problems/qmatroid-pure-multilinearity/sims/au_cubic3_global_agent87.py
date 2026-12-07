K=27
M=K**3
from itertools import product

def digs(x):return [x//3**i%3 for i in range(3)]
D=[digs(x) for x in range(K)]
A=[[sum(((u+v)%3)*3**i for i,(u,v) in enumerate(zip(D[x],D[y]))) for y in range(K)] for x in range(K)]
N=[A[x][x] for x in range(K)]
def mult(x,y):
 c=[0]*5
 for i,u in enumerate(D[x]):
  for j,v in enumerate(D[y]):c[i+j]+=u*v
 for i in [4,3]:c[i-2]+=c[i];c[i-3]+=c[i]
 return sum(c[i]%3*3**i for i in range(3))
B=[[mult(x,y) for y in range(K)] for x in range(K)]
def power(x,n):
 r=1
 for _ in range(n):r=B[r][x]
 return r
P={e:[power(x,e) for x in range(K)] for e in [1,3,9]}
def cols(c):return [c//K**i%K for i in range(3)]
def code(v):return sum(x*K**i for i,x in enumerate(v))
def app(c,u):
 a,b,d=cols(c);i,j,k=D[u];return A[A[B[i][a]][B[j][b]]][B[k][d]]
Q=2432;r=17
O={code([B[alpha][P[jj][app(Q,B[beta][P[j][u]])]] for u in [1,3,9]]) for alpha,beta in product(range(1,K),repeat=2) for j,jj in [(1,1),(3,9),(9,3)]}
S=[x for x in sorted(O) if x%K==r]
print('orbit size',len(O),'S',len(S),S)
for R in [887,1663]:
 pairs=list(product(S,[x for x in range(M) if x%K==0]))
 print('R',R,'start',len(pairs))
 for z in range(1,K):
  def qz(s,h):
   return code([A[A[app(R,B[z][u])][app(s,u)]][N[B[z][A[app(Q,B[z][u])][app(h,u)]]]] for u in [1,3,9]])
  pairs=[(s,h) for s,h in pairs if qz(s,h) in O]
  print('z',z,'left',len(pairs))
  if not pairs:break

def coeff(c):
 return next((a,b,d) for a,b,d in product(range(K),repeat=3) if all(A[A[B[a][u]][B[b][P[3][u]]]][B[d][P[9][u]]]==v for u,v in zip([1,3,9],cols(c))))
qcoef=coeff(Q)
J=B[B[qcoef[2]][power(qcoef[0],3)]][power(power(qcoef[1],4),25)]
print('Q coeff',qcoef,'J',J,'frobs',P[3][J],P[9][J])
def orbit_pred(a,b,c):
 return a!=0 and b!=0 and c!=0 and power(B[b][power(a,25)],13)==2 and B[c][power(a,3)] in [B[j][power(b,4)] for j in [J,P[3][J],P[9][J]]]
Scoef=[(a,b,A[N[A[a][b]]][r]) for a,b in product(range(K),repeat=2) if orbit_pred(a,b,A[N[A[a][b]]][r])]
print('Scoef',len(Scoef),Scoef)
for R in [887,1663]:
 Rcoef=coeff(R);print('Rcoef',Rcoef)
 survivors=[]
 for s in Scoef:
  for h0,h1 in product(range(K),repeat=2):
   h=(h0,h1,N[A[h0][h1]])
   ok=True
   for z in [1,2,3,4]:
    zz=[z,P[3][z],P[9][z]]
    qz=tuple(A[A[B[Rcoef[i]][zz[i]]][s[i]]][N[B[z][A[B[qcoef[i]][zz[i]]][h[i]]]]] for i in range(3))
    if not orbit_pred(*qz):ok=False;break
   if ok:survivors.append((s,h))
 print('coef survivors',len(survivors))
