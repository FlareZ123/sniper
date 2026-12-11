# GF(27) = F3[t]/(t^3-t-1), no root in F3.
q=27
vec=[(a%3,a//3%3,a//9) for a in range(q)]
def enc(a):return sum((x%3)*3**i for i,x in enumerate(a))
def add(a,b):return enc([x+y for x,y in zip(vec[a],vec[b])])
def mul(a,b):
 c=[0]*5
 for i,x in enumerate(vec[a]):
  for j,y in enumerate(vec[b]):c[i+j]+=x*y
 for i in [4,3]:c[i-2]+=c[i];c[i-3]+=c[i]
 return enc(c[:3])
A=[[add(a,b) for b in range(q)] for a in range(q)]
M=[[mul(a,b) for b in range(q)] for a in range(q)]
def trace(a):
 a3=M[M[a][a]][a];a9=M[M[a3][a3]][a3];v=A[A[a][a3]][a9];assert v<3;return v
TR=[trace(a) for a in range(q)]
P=[(x,z) for x in range(q) for z in range(q)]
N=[A[M[x][x]][M[z][z]] for x,z in P]
S=[(x,z) for (x,z),n in zip(P,N) if n==1]
assert len(S)==28
adj=[[A[x][u]*q+A[z][v] for u,v in S] for x,z in P]

def check(vals,exception=None):
 active={i for i,v in enumerate(vals) if v}
 assert active
 seen=set();todo=[next(iter(active))];seen.add(todo[0]);min_active=999;min_inactive=999
 while todo:
  x=todo.pop()
  ns=[y for y in adj[x] if y in active];min_active=min(min_active,len(ns))
  for y in ns:
   if y not in seen:seen.add(y);todo.append(y)
 assert len(seen)==len(active),(len(seen),len(active))
 for x in range(q*q):
  if x==exception:continue
  k=sum(y in active for y in adj[x]);min_inactive=min(min_inactive,k)
  assert k>=3,(x,k)
 return len(active),min_active,min_inactive

# all nonzero linear forms, all offsets; rotation / scalar symmetry unnecessary.
lo=[999]*3;hi=[0]*3
for r,s in P[1:]:
 for c in range(3):
  vals=[(TR[A[M[r][x]][M[s][z]]]+c)%3 for x,z in P]
  res=check(vals)
  lo=[min(a,b) for a,b in zip(lo,res)];hi=[max(a,b) for a,b in zip(hi,res)]
print('linear cases',728*3,'min',lo,'max',hi)
# quadratics after completing square, with nonzero coefficient of trace zero
lo=[999]*3;hi=[0]*3
for a in range(1,q):
 if TR[a]:continue
 for c in range(3):
  vals=[(TR[M[a][n]]+c)%3 for n in N]
  res=check(vals,0 if not c else None)
  lo=[min(x,y) for x,y in zip(lo,res)];hi=[max(x,y) for x,y in zip(hi,res)]
print('quadratic cases',8*3,'min',lo,'max',hi)
# every nonzero linear functional has at least one circle point in kernel;
# and at least one circle point outside it.
cts=[]
for r,s in P[1:]:
 cts.append(sum(TR[A[M[r][u]][M[s][v]]]==0 for u,v in S))
assert min(cts)>0 and max(cts)<len(S)
print('kernel counts',min(cts),max(cts))
