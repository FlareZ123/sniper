from math import comb
from itertools import combinations
from collections import defaultdict, Counter
P=[11,17,19,37,41,43,47,53,59,61]
N=comb(64,32)
def incidence(n,r=32):
 m=len(n); a=[[0]*m for _ in range(r+1)];a[0][0]=1
 for i,c in enumerate(n):
  for _ in range(c):
   for k in range(r,0,-1):
    a[k]=[x+a[k-1][(j-i)%m] for j,x in enumerate(a[k])]
 I=[i for i,c in enumerate(n) if c]; d=[]
 for i in I:
  b=[1]+[0]*(m-1)
  for k in range(1,r):b=[a[k][j]-b[(j-i)%m] for j in range(m)]
  d.append([b[(j-i)%m] for j in range(m)])
 return I,list(map(list,zip(*d)))
def affine(A,p,b=None):
 m=len(A);n=len(A[0]);R=[[x%p for x in a]+([] if b is None else [b[i]%p]) for i,a in enumerate(A)]; row=0;piv=[]
 for j in range(n):
  i=next((i for i in range(row,m) if R[i][j]),None)
  if i is None:continue
  R[i],R[row]=R[row],R[i];R[row]=[(x*pow(R[row][j],-1,p))%p for x in R[row]]
  for i in range(m):
   if i!=row and R[i][j]:R[i]=[(x-R[i][j]*y)%p for x,y in zip(R[i],R[row])]
  piv.append(j);row+=1
 if b is not None and any(r[-1] for r in R[row:]):return None,None
 part=[0]*n
 if b is not None:
  for i,j in enumerate(piv):part[j]=R[i][-1]
 basis=[]
 for j in range(n):
  if j not in piv:
   v=[0]*n;v[j]=1
   for i,k in enumerate(piv):v[k]=(-R[i][j])%p
   basis.append(v)
 return part,basis

from itertools import product
import sys

# Exact C42 representation.  C21 coordinate i=7u+3z (mod 21), sign s.
unsigned=[3]*21;unsigned[0]=7
for i in (3,6,12):unsigned[i]=2

def signed(b):
 c=[0]*42
 for i in range(21):
  for s in (0,1):c[i+21*((i%2)^s)]=b[i] if s else unsigned[i]-b[i]
 return c

def first(c,p,I,D):
 rhs=[]
 for y,row in enumerate(D):
  h=(N//42*(y%p)-sum(x*c[i]*(i%p) for x,i in zip(row,I)))%(p*p)
  assert h%p==0
  rhs.append(h//p)
 a,B=affine(D,p,rhs)
 if a is not None:
  assert all(sum(x*y for x,y in zip(row,a))%p==r for row,r in zip(D,rhs))
  assert all(sum(x*y for x,y in zip(row,v))%p==0 for row in D for v in B)
 return a,B,rhs

def rotate(b,k):
 out=[0]*21
 for i,x in enumerate(b):out[(7*(i%3)+3*k*(5*i%7))%21]=x
 return tuple(out)

def cols(b):return tuple(sum(b[(7*u+3*z)%21] for u in range(3)) for z in range(7))
def rows(b):return tuple(sum(b[i] for i in range(u,21,3)) for u in range(3))

def tomography(survivors):
 allb={rotate(b,k) for b in survivors for k in (1,2,4)}
 groups=defaultdict(list)
 for b in allb:groups[cols(b)].append(b)
 tests=valid=0
 for t,bs in groups.items():
  for mats in product(bs,repeat=4):
   tests+=1
   ok=True
   for x,y,z in product(range(3),range(3),range(7)):
    # four affine lines through point (x,y) in the four projective directions
    v=sum(b[(7*(a%3)+3*z)%21] for b,a in zip(mats,(x,y,x+y,x+2*y)))-t[z]
    cap=1 if (x,y)!=(0,0) else (5,0,0,1,0,1,1)[z]
    if v<0 or v>3*cap or v%3:ok=False;break
   valid+=ok
 assert (len(allb),len(groups),tests,valid)==(35,30,315,0)
 print('elementary tomography',len(allb),len(groups),tests,'->',valid)

def direct_collision(b):
 c=signed(b);I,D=incidence(c);M=list(map(list,zip(*D)))
 assert all(c[i]==3 for i in (2,8,16,22))
 v=[int(i in (8,16))-int(i in (2,22)) for i in I]
 assert sum(vj*c[i]*i for vj,i in zip(v,I))%42==0
 for p in P+[3,7]:
  w,_=affine(M,p,v)
  assert w is not None and all(sum(a*x for a,x in zip(col,w))%p==t%p for col,t in zip(M,v))
  if p in (3,7):
   a,B,rhs=first(c,p,I,D);assert a is not None
   assert (sum(vj*c[i]*(i%p) for vj,i in zip(v,I))+p*sum(x*y for x,y in zip(w,rhs)))%(p*p)==0
 print('six-element collision',b)

# Exact integer row witnesses for ordinary C21 and cyclic C9, found using
# rational elimination, then checked without a rational solver.
ORD=[(3,[23,0,12,0,0,-12,0,0,0,-23]),(6,[-23,0,0,23,12,0,0,0,0,0,-12]),(9,[47,-12,0,0,0,0,-23,0,-12]),(4,[-46,0,23,-12,12,12,0,0,0,-12,23]),(7,[12,0,0,-12,12,0,0,-35,0,0,23]),(10,[-70,0,12,-12,12,23,0,0,0,12,23]),(13,[24,0,0,-24,-11,0,0,0,0,0,11]),(16,[-46,-12,0,-12,12,0,12,0,23,0,23]),(19,[0,-23,0,-12,12,0,-12,0,12,0,23])]

def check_rows():
 I,D=incidence([4]+[3]*20)
 for i,w in ORD:
  v=[0]*21;v[i]+=70;v[-i]-=70
  if i%3:v[1]-=70;v[-1]+=70
  assert [sum(a*b for a,b in zip(w,col)) for col in zip(*D)]==v
 assert all(D[y][i]%3==(int(y==(10*i)%21)-int(y==(-10*i)%21))%3 for y in range(21) for i in range(21))
 I,D=incidence([8]+[7]*8)
 for (x,y),w in zip(((1,4),(4,7),(7,1)),([-3,0,1,1,1],[1,-1,-1,1],[-1,1,0,1,-1])):
  v=[0]*9
  for i,t in ((y,1),(-y,-1),(x,-1),(-x,1),(3,-1),(-3,1)):v[i%9]+=20*t
  assert [sum(a*b for a,b in zip(w,col)) for col in zip(*D)]==v
 print('ordinary C21 and C9 parity integer row witnesses PASS')

ROW_TARGETS={(3,0,0),(7,0,0),(9,0,0),(3,7,7),(11,0,0),(7,7,7),(13,0,0),(3,14,14),(7,8,8),(8,7,8),(8,8,7),(9,7,7),(15,0,0),(11,8,8),(13,7,7),(19,0,0),(13,8,8),(15,7,7)}

def main():
 from math import prod,gcd
 assert N==2*9*49*prod(P)
 assert all(comb(64-j,32-j)%7==0 for j in range(13)) and N//49%7!=0
 assert gcd(70,prod(P))==1 and gcd(20,49*prod(P))==1
 check_rows()
 profiles=[tuple(map(int,l.split())) for l in sys.stdin if l.strip()]
 assert len(profiles)==len(set(profiles))==161 and all(len(b)==21 and all(0<=x<=n for x,n in zip(b,unsigned)) for b in profiles)
 surv=[]
 for b in profiles:
  c=signed(b);I,D=incidence(c)
  if first(c,7,I,D)[0] is not None:surv.append(b)
 assert len(surv)==23 and {rows(b) for b in surv}==ROW_TARGETS
 print('C49 first lift',len(profiles),'->',len(surv),'row targets',len(ROW_TARGETS))
 tomography(surv)
 # The independently exhaustive signed C9 computation tests exactly these 18
 # row totals and returns (11,0,0) only, under the analytic parity obstruction.
 last=[b for b in surv if rows(b)==(11,0,0)]
 assert len(last)==2
 for b in last:direct_collision(b)
 print('central r32 exact checks PASS')
if __name__=='__main__':main()
