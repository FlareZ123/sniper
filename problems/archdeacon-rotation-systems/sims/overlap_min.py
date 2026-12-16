"""Exact all-label overlap feasibility through four cores, and two five-core witnesses."""
from itertools import combinations
from collections import Counter

# Output coordinate -> (source coordinate, negative sign), from A57.
P = [((2,1),(1,0),(0,0)), ((2,0),(0,0),(1,0)),
     ((0,1),(2,1),(1,1)), ((0,0),(1,0),(2,0))]

def equations(F):
 s=max(max(T) for T in F)+1;idx={T:i for i,T in enumerate(F)};n=3*len(F)
 for q in combinations(range(s),4):
  H=[(j,idx[q[:j]+q[j+1:]]) for j in range(4) if q[:j]+q[j+1:] in idx]
  if len(H) not in (2,4):continue
  for l in range(3):
   row=0;rhs=len(H)//2
   for j,i in H:
    k,neg=P[j][l];row^=1<<(3*i+k);rhs+=neg
   yield row^((rhs%2)<<n)

def feasible(F):
 n=3*len(F);mask=(1<<n)-1;B={}
 for row in equations(F):
  while row&mask:
   i=(row&mask).bit_length()-1
   if i in B:row^=B[i]
   else:B[i]=row;break
  else:
   if row:return False
 return True

def next_level(F):
 s=max(max(T) for T in F)+1
 for r in range(4):
  for old in combinations(range(s),r):
   T=old+tuple(range(s,s+3-r))
   if T not in F:yield F+(T,)

level=[((0,1,2),)]
for k in range(1,5):
 assert len(level)==[1,7,151,6328][k-1]
 assert all(feasible(F) for F in level)
 print('cores',k,'normalized ordered families',len(level),'all feasible')
 if k<4:level=[G for F in level for G in next_level(F)]

C5=((0,1,2),(0,1,3),(0,2,4),(0,3,5),(0,4,5))
F5=((0,1,2),(0,1,3),(0,2,4),(1,3,4),(2,3,4))
assert not feasible(C5) and not feasible(F5)

R8=[
 [1,6,7,5,2,3,4], [5,7,6,3,0,4,2], [1,4,3,0,6,7,5],
 [5,7,6,1,4,2,0], [1,6,7,5,0,2,3], [7,6,1,3,0,2,4],
 [5,7,0,2,4,1,3], [5,0,2,4,6,1,3]]
R9=[
 [1,5,6,8,7,2,3,4], [0,5,2,4,7,8,6,3], [0,4,5,7,8,6,1,3],
 [0,1,5,2,4,8,6,7], [0,5,2,1,6,8,7,3], [0,7,8,6,1,3,4,2],
 [8,7,0,4,3,5,2,1], [6,8,5,2,1,0,4,3], [6,3,5,2,1,7,0,4]]

def ori(row,t):
 p=[row.index(v) for v in t]
 return (-1)**sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))

def verify(R,F):
 n=len(R);cnt=Counter()
 for v,row in enumerate(R):assert len(row)==n-1 and set(row)==set(range(n))-{v}
 for q in combinations(range(n),4):
  a,b,c,d=[(-1)**i*ori(R[v],tuple(w for w in q if w!=v)) for i,v in enumerate(q)]
  L=(a+b-c-d,a-b+c-d,a-b-c+d);k=sum(x!=0 for x in L);cnt[k]+=1
  assert (k==3)==(sum(set(T)<=set(q) for T in F)%2==1)
 return cnt[0],cnt[1],cnt[3]
assert verify(R8,F5)==(29,26,15)
assert verify(R9,C5)==(33,73,20)
print('literal n8 five-core witness',verify(R8,F5),'infeasible')
print('literal n9 common-vertex C5 witness',verify(R9,C5),'infeasible')
