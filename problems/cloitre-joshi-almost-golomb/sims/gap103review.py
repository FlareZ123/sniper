# Independent reconstruction from A80 manuscript, not its implementation.
from collections import deque
A=[0,1,3,3,4,4,5,5]
for m in range(6,201):
 s=A[m]+A[m-3]
 assert s==len(A) and s>=m+2
 l=A[m+1]+A[m-2]-s
 assert 1<=l<=2
 A.extend([m]*l)
assert len(A)==284 and A[31]==22
assert A[:16]==[0,1,3,3,4,4,5,5,6,7,8,8,9,10,11,11]
assert all(A[A[n]+A[n-3]]==n for n in range(4,201))
D=[b-a for a,b in zip(A,A[1:])]
localwords=set()
def local(w):
 assert len(w)==21 and set(w)<={0,1}
 localwords.add(w)
 L={j:w[j+10]+w[j+7] for j in range(-3,8)}
 assert all(1<=x<=2 for x in L.values())
 H={};p=0
 for j in range(8):
  for i in range(L[j]):H[p+i]=j
  p+=L[j]
 p=0
 for j in range(-1,-4,-1):
  p-=L[j]
  for i in range(L[j]):H[p+i]=j
 W=[H[j]+H[j-3] for j in range(8)]
 assert W[0]<=0 and W[7]>2 and all(a<b for a,b in zip(W,W[1:]))
 J=[max(j for j in range(8) if W[j]<=i) for i in range(3)]
 out=(J[1]-J[0],J[2]-J[1]); corr=(J[0]-L[0],J[1]-L[0])
 assert set(out)<={0,1} and corr in [(0,0),(0,1),(1,1)]
 return out,corr

def state(n):return n if n<55 else tuple(D[n-22:n+23])
def output(s):
 if isinstance(s,int):
  if s>=7:
   corr=tuple(A[2*s+i]-A[s+1]-A[s-2] for i in [0,1]); assert corr in [(0,0),(0,1),(1,1)]
  else:corr=None
  return D[s],corr
 assert len(s)==45 and s[22]+s[19]>=1
 return s[22],local(s[12:33])[1]
def child(s,b):
 if isinstance(s,int):return state(2*s+b)
 ans=[]
 for j in range(-22,23):
  k,i=divmod(b+j,2)
  ans.append(local(s[12+k:33+k])[0][i])
 return tuple(ans)
R=[0]; seen={0}
for s in R:
 output(s)
 for b in [0,1]:
  t=child(s,b)
  if t not in seen:seen.add(t);R.append(t)
assert len(R)==159 and sum(isinstance(s,int) for s in R)==55 and len(localwords)==36
# Prove the compact automata are quotients of the independent large graph.
T=((0,1),(2,3),(4,5),(6,7),(8,9),(10,11),(5,11),(12,8),(4,7),(8,9),(10,11),(5,11),(12,8)); DO=(1,2,0,1,0,1,0,1,1,1,0,1,0)
CT=((0,1),(2,3),(4,5),(6,7),(8,9),(10,11),(12,11),(7,8),(9,7),(8,9),(10,11),(12,11),(10,11)); CO=(None,None,None,None,None,None,None,(1,1),(0,0),(0,1),(1,1),(0,1),(0,0))
M={0:(0,0)};todo=[0]
for s in todo:
 x,y=M[s];assert output(s)==(DO[x],CO[y])
 for b in [0,1]:
  t=child(s,b); q=(T[x][b],CT[y][b])
  if t in M:assert M[t]==q
  else:M[t]=q;todo.append(t)
assert len(M)==159 and len(set(x for x,y in M.values()))==len(set(y for x,y in M.values()))==13
print('A80 independently reconstructed 159 states, 36 local words; exact prefix and both quotients PASS')
# Exact harmonic and support checks in the manuscript.
v=(17,17,17,17,16,18,18,16,16,16,18,18,16)
assert all(2*v[q]==v[T[q][0]]+v[T[q][1]] for q in range(13))
vp=(0,1,0,3,0,6,6,0,0,0,6,6,0);vm=(0,-1,-2,0,-4,0,0,-4,-4,-4,0,0,-4)
for q in range(13):
 x,y=T[q]
 assert 2*vp[q]==max(vp[x],7*v[x]-120+vp[y])
 assert 2*vm[q]==min(vm[x],5*v[x]-84+vm[y])
assert 7*v[0]-120+vp[1]==0 and 5*v[0]-84+vm[1]==0
print('A80 exact stationary and Bellman vectors PASS')
