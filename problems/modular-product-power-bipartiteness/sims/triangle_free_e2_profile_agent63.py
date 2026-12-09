from itertools import product,combinations
from triangle_free_e2_apolar_agent63 import subspaces,isbad
def mon(d):return [(a,b,d-a-b) for a in range(d+1) for b in range(d-a+1)]
def add(a,b):return tuple(x+y for x,y in zip(a,b))
M=[mon(d) for d in range(6)]; ix=[{m:i for i,m in enumerate(ms)} for ms in M]
def mulrow(row,j,k):return sum(1<<ix[j+sum(k)][add(m,k)] for i,m in enumerate(M[j]) if row>>i&1)
def basis(rows):
 b={}
 for r in rows:
  while r:
   i=r.bit_length()-1
   if i in b:r^=b[i]
   else:b[i]=r;break
 return b
def rem(r,b):
 for i in sorted(b,reverse=True):
  if r>>i&1:r^=b[i]
 return r
count=0;cntF=0;cntL=0;cntD=0;cntK=0;stats={};Ls=[]
for rows,_ in subspaces(6):
 if len(rows)!=3:continue
 count+=1
 b=basis(mulrow(r,2,k) for r in rows.values() for k in M[2]);free=[i for i in range(15) if i not in b];Q=[rem(1<<i,b) for i in range(15)];qq=[[k for k,i in enumerate(free) if r>>i&1] for r in Q];d=len(free);stats[d]=stats.get(d,0)+1
 if d<2:continue
 # F maps onto U=F2²; normalize quotient coordinates by choosing two independent outputs first
 for vals in product(range(4),repeat=d):
  # only one representative under GL2, first independent images 1,2
  z=0;ok=True
  for v in vals:
   if v==0 or (z==1 and v==1):continue
   if z==0:
    if v!=1:ok=False;break
    z=1
   elif z==1:
    if v!=2:ok=False
    z=2;break
  if not ok or z<2:continue
  F=[0]*15
  for i,q in enumerate(qq):
   for k in q:F[i]^=vals[k]
  # vector rank in degree3 <=3
  if len(basis(sum(F[ix[4][add(a,b)]]<<(2*i) for i,b in enumerate(M[1])) for a in M[3]))>3:continue
  cntF+=1
  # find all compatible L on V mapping to U*, by linear conditions over 6 bits
  badrows=[]
  for m in M[5]:
   rs=[]
   for i,x in enumerate(M[1]):
    if all(a>=b for a,b in zip(m,x)):
     q=tuple(a-b for a,b in zip(m,x));rs.append(F[ix[4][q]]<<(2*i))
   badrows.extend(rs[0]^r for r in rs[1:])
  C=basis(badrows)
  if len(C)==6:continue
  cntL+=1
  possible=set()
  for z in range(1,64):
   if any((z&r).bit_count()%2 for r in C.values()):continue
   ls=[z>>(2*i)&3 for i in range(3)];D={0}
   for x in ls:D|={y^x for y in D}
   possible|=D
  cntD+=len(possible);Ls.append((F,possible))
assert (count,cntF,cntL,cntD)==(1395,2233,1785,5712)
print('counts',count,stats,cntF,cntL,cntD,flush=True)
# enumerate P graphs (all 7 labels) and all target, take top bits on six even monomials
pairs=list(combinations(range(1,8),2));diag=[(a,a) for a in range(1,8)]
V=[(1,0,0),(0,1,0),(0,0,1)]
# M[1] order reversed irrelevant for d possible set
monpairs=[add(add(a,a),add(b,b)) for i,a in enumerate(V) for b in V[i:]]
ind={m:k for k,m in enumerate(monpairs)}
T=[]
for a,b in diag+pairs:
 n=[0]*6;cross=[]
 for i,x in enumerate(V):
  if not a>>i&1:continue
  for j,y in enumerate(V):
   if b>>j&1:n[ind[add(add(x,x),add(y,y))]]+=1
 for i,j in combinations(range(3),2):
  if a>>i&1 and a>>j&1:
   for k in range(3):
    if b>>k&1:cross.append(ix[4][add(add(V[i],V[j]),add(V[k],V[k]))])
  if b>>i&1 and b>>j&1:
   for k in range(3):
    if a>>k&1:cross.append(ix[4][add(add(V[i],V[j]),add(V[k],V[k]))])
 T.append((n,cross))
# compute all base outputs & top bits for d, then vary top values on even monomials
fail=[];ctr=0
for F,Ds in Ls:
 f=[F[ix[4][m]] for m in monpairs]
 for d in Ds:
  base=[];mask=[]
  for n,cross in T:
   v=0;s=0;ms=0
   for k,amt in enumerate(n):
    if amt&1:ms|=1<<k
    for _ in range(amt):s^=((v&f[k]&d).bit_count()&1);v^=f[k]
   for i in cross:s^=(F[i]&d).bit_count()&1
   base.append(v|(s<<2));mask.append(ms)
  for bits in range(64):
   P=[v|0 for v in base]
   for i,ms in enumerate(mask):P[i]^=((bits&ms).bit_count()&1)<<2
   ctr+=1
   for c in set(P[7:])-set(P[:7])-{0}:
    adj=[0]*7
    for (a,b),x in zip(pairs,P[7:]):
     if x==c:adj[a-1]|=1<<(b-1);adj[b-1]|=1<<(a-1)
    if isbad(adj):fail.append((F,d,bits,c));break
assert ctr==365568 and len(fail)==4032
for F,d,bits,c in fail:
    ranks=tuple(len(basis(sum(F[ix[4][add(a,b)]]<<(2*i) for i,b in enumerate(M[4-j])) for a in M[j])) for j in [1,2,3])
    assert ranks==(2,3,3)
print('graphs',ctr,'bad',len(fail),'all ranks (2,3,3)')
