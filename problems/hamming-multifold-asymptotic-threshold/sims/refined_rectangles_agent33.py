from itertools import product
import time
M=10000*2**20;D=345*(M//10000)
# p weights tenths; use strongest first based on likely optimizing small u
PS=[(a,b,10-a-b) for a in range(10) for b in range(10-a+1) if 0<=10-a-b<10 and b<10]
PS.sort(key=lambda p: (-p[0], -p[1]))
# scaled u coordinates
cnt=[0]*9;maxdepth=0

def check(L,U):
 if L[0]>U[1] or L[1]>U[2]:return 1
 # Tighten sorted ranges
 L=(L[0],max(L[0],L[1]),max(L)); U=(min(U),min(U[1:]),U[2])
 # u_i >= 4D from heavy capacity; s_i<= (1-u_i)/3 so U_i <= M-3D
 L=tuple(max(x,4*D) for x in L);U=tuple(min(x,M-3*D) for x in U)
 if any(l>u for l,u in zip(L,U)):return 1
 t=[0,0,0]
 for k in range(60):
  a=[(t[i]+D)**2//(M-L[i]) for i in range(3)]
  tt=[max(t[i],2*(a[(i+1)%3]+a[(i+2)%3])+t[i]*t[i]//U[i]) for i in range(3)]
  for A in (4,5,6,7,8,9,10,11,12,13,14,16,18,20):
   B=200
   v=[max(0,B*(t[i]+D)-A*(M-L[i])) for i in range(3)]
   for i in range(3):
    tt[i]=max(tt[i],8*A*(sum(v)-v[i])//(B-A)**2)
  if any(3*(tt[i]+D)>M-L[i] for i in range(3)):return 2
  if any(tt[i]+2*(tt[(i+1)%3]+tt[(i+2)%3]+2*D)>U[i] for i in range(3)):return 3
  if any((D+tt[i]+tt[j])*M>U[i]*U[j] for i,j in [(0,1),(0,2),(1,2)]):return 4
  if tt==t:break
  t=tt
 # exact ceil rational terms, so upper bound RHS
 B=[U[0]*U[2],U[1]*U[2],U[2]*U[1]]
 left=2*D+sum(t)
 for p in PS:
  # RHS in scaled units, ceiling of each rational contribution
  rhs=0
  for i in range(3):
   x=p[i]; den=40*(10-x)*M
   rhs+=(4*x*(10-x)*B[i]+x*x*U[i]*U[i]+den-1)//den
  if left>rhs:return 5
 Lnorm=[]
 for i in range(3):
  j,k=(i+1)%3,(i+2)%3
  Lnorm.append((t[j]+D)*M*M//(U[i]*U[j])+(t[k]+D)*M*M//(U[i]*U[k])+t[i]*M*M//(U[i]*max(U[j],U[k])))
 for p in PS:
  left=sum(p[i]*Lnorm[i] for i in range(3))
  rhs=10*M+sum((M*x*x+4*(10-x)-1)//(4*(10-x)) for x in p)
  if left>rhs:return 6
 # Refined normalized rectangle bound.  p_i<=2/5 ensures monotonicity on [0,1].
 X=[t[i]*M*M//(U[i]*max(U[j] for j in range(3) if j!=i)) for i in range(3)]
 Y=[sum((t[j]+D)*M*M//(U[i]*U[j]) for j in range(3) if j!=i) for i in range(3)]
 if any(x>M for x in X):return 4
 for p,Q in [((1,1,1),3),((2,4,4),10),((4,2,4),10),((4,4,2),10),((3,3,4),10),((3,4,3),10),((4,3,3),10)]:
  # Multiply inequality by Q*M.  For p_i=a/Q,
  # Q*(p_i*r-p_i^2*r^2/(4*(1-2*p_i))) scaled by M.
  left=0
  for i,a in enumerate(p):
   den=4*(Q-2*a)*M
   left+=a*(X[i]+Y[i])-(a*a*X[i]*X[i]+den-1)//den
  if left>Q*M:return 7
 return 0

def main():
 global maxdepth
 # sorted; clip by d-based bounds before split
 stack=[((4*D,)*3,(M-3*D,)*3,0)];start=time.monotonic()
 while stack:
  L,U,depth=stack.pop();cnt[0]+=1;maxdepth=max(maxdepth,depth)
  r=check(L,U)
  if r:cnt[r]+=1;continue
  k=max(range(3),key=lambda j:U[j]-L[j]);mid=(L[k]+U[k])//2
  if mid==L[k] or depth>70: print('FAIL',L,U,depth);return
  a=list(L);b=list(U);a[k]=mid;b[k]=mid
  stack.append((L,tuple(b),depth+1));stack.append((tuple(a),U,depth+1))
  if cnt[0]%100000==1: print(cnt,maxdepth,len(stack),time.monotonic()-start,flush=True)
 assert cnt[0]==2*sum(cnt[1:])-1
 print('PASS',cnt,'depth',maxdepth,'seconds',time.monotonic()-start)
if __name__=='__main__':main()
