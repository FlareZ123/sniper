"""Exact F17 five-class obstruction, Python standard library only."""
from math import comb,prod
from itertools import combinations,product
from collections import Counter,defaultdict
p=17
inv=[0]+[pow(i,-1,p) for i in range(1,p)]
def orbits(n):
 seen=set()
 for A in combinations(range(p),n):
  if A in seen:continue
  seen.update(tuple(sorted((a*x+b)%p for x in A)) for a in range(1,p) for b in range(p))
  yield A
 assert len(seen)==comb(p,n)
def kernel(M,n):
 A=[list(map(lambda x:x%p,r)) for r in M]; piv=[];k=0
 for j in range(n):
  i=next((i for i in range(k,len(A)) if A[i][j]),None)
  if i is None:continue
  A[i],A[k]=A[k],A[i];d=inv[A[k][j]];A[k]=[x*d%p for x in A[k]]
  for i in range(len(A)):
   if i!=k and A[i][j]:
    d=A[i][j];A[i]=[(a-d*b)%p for a,b in zip(A[i],A[k])]
  piv.append(j);k+=1
  if k==len(A):break
 free=[i for i in range(n) if i not in piv];out=[]
 for j in free:
  v=[0]*n;v[j]=1
  for i,k in enumerate(piv):v[k]=-A[i][j]%p
  out.append(v)
 return out
def prodroots(roots):
 c=[1]
 for t in roots:
  a=[0]*(len(c)+1)
  for i,x in enumerate(c):a[i]=(a[i]-t*x)%p;a[i+1]=(a[i+1]+x)%p
  c=a
 return tuple(c)
def ev(c,x):
 y=0
 for a in c[::-1]:y=(y*x+a)%17
 return y
def div(c,t):
 q=[0]*(len(c)-1);v=0
 for i in range(len(c)-1,0,-1):
  v=(c[i]+v*t)%17;q[i-1]=v
 assert (c[0]+v*t)%17==0
 return tuple(q)
def trim(c):
 c=list(c)
 while c and c[-1]==0:c.pop()
 return tuple(c)
def rootsA(c,A):
 c=trim(c)
 assert c
 roots=[]
 for x in A:
  while len(c)>1 and ev(c,x)==0:
   c=trim(div(c,x));roots.append(x)
 return tuple(roots) if len(c)==1 else None
def profiles(A):
 S=[x for x in range(17) if x not in A];out=defaultdict(list)
 for pos in combinations(S[1:],5):
  pos=(S[0],)+pos;neg=tuple(x for x in S if x not in pos)
  P=prodroots(pos);Q=prodroots(neg)
  for t in (None,*A):
   if t is None:D=tuple((a-b)%17 for a,b in zip(P,Q))
   else:D=div(tuple((ev(Q,t)*a-ev(P,t)*b)%17 for a,b in zip(P,Q)),t)
   roots=rootsA(D,A)
   if roots is None or not roots:continue
   y=tuple((1 if x in pos else -1)*(1 if t is None else x-t)%17 for x in S)
   out[roots].append((t,y))
 return S,out
lines=[(a,b) for a in range(p) for b in range(p)]
def inter(l,m):
 return -1 if l[0]==m[0] else (m[1]-l[1])*inv[(l[0]-m[0])%p]%p
X=[[inter(l,m) for m in lines] for l in lines]
def submultiset(v):
 c=Counter(v)
 return {tuple(x for a,n in zip(c,j) for x in [a]*n) for j in product(*(range(n+1) for n in c.values()))}
def geom(A,rec):
 allowed=set(rec)|{(t,)*5 for t in A}
 partial=set().union(*(submultiset(v) for v in allowed))
 def add(v,x):return tuple(sorted(v+(x,))) if x>=0 else v
 nonconc=set();nconc=0;nodes=0
 for t in A:
  base=[0,17+(-t%17)]
  cand=[l for l in range(289) if l not in base and all(X[l][b] in [-1,*A] for b in base)]
  def dfs(chosen,roots,start):
   nonlocal nconc,nodes
   nodes+=1
   if len(chosen)==6:
    if all(r in allowed for r in roots):
     ls=tuple(sorted(lines[l] for l in chosen))
     if all(r==(t,)*5 for r in roots):nconc+=1
     else:nonconc.add(ls)
    return
   for j in range(start,len(cand)-(5-len(chosen))):
    l=cand[j]
    ix=[X[l][b] for b in chosen]
    if any(x not in [-1,*A] for x in ix):continue
    v=tuple(sorted(x for x in ix if x>=0))
    if v not in partial:continue
    rr=[add(r,x) for r,x in zip(roots,ix)]
    if any(r not in partial for r in rr):continue
    dfs(chosen+[l],rr+[v],j+1)
  dfs(base,[(t,),(t,)],0)
 return nconc,nonconc,nodes
def full_support_vectors(M,n):
 B=kernel(M,n)
 if not B:return
 j=next((i for i,v in enumerate(B) if v[0]),None)
 if j is None:return
 B[0],B[j]=B[j],B[0]
 for u in product(range(17),repeat=len(B)-1):
  x=(1-sum(a*b[0] for a,b in zip(u,B[1:])))*inv[B[0][0]]%17
  c=tuple(sum(a*b[i] for a,b in zip((x,*u),B))%17 for i in range(n))
  if all(c):yield c
SURV=[]
def higher(A,S,rec,arr):
 W=[prod(x-a for a in A)%17 for x in S];n=len(arr)
 lval=[[(a*x+b)%17 for x in S] for a,b in arr]
 rootsets=[tuple(sorted(t for m in arr if m!=l and (t:=inter(l,m))>=0)) for l in arr]
 choices=[rec[r] for r in rootsets]
 assert arr[0]==(0,0)
 a,b=arr[1];removed={0,1,2 if b else 3}
 remain=[j for j in range(2*n) if j not in removed]
 weight={(j,k,u):[[W[h]*pow(x,u,17)*pow(lval[i][h],k,17)%17 for h,x in enumerate(S)] for i in range(n)] for j in range(1,11) for k in range(11-j) for u in range(11-j-k)}
 cnt=Counter()
 for profs in product(*choices):
  ds=[p[1] for p in profs];cnt['profile tuples']+=1
  M1=[[sum(w*d for w,d in zip(ww[i],ds[i]))%17 for i in range(n)] for (j,k,u),ww in weight.items() if j==1]
  for c in full_support_vectors(M1,n):
   cnt['first moment survivors']+=1
   M2=[]
   for (j,k,u),ww in weight.items():
    if j!=2:continue
    M2.append([c[i//2]*sum(w*d*(x if i%2 else 1) for w,d,x in zip(ww[i//2],ds[i//2],S))%17 for i in remain])
   assert not kernel(M2,len(remain))
   cnt['second moment normalized zero']+=1
   zv=[[(c[i]*d)%17 for d in ds[i]] for i in range(n)]
   if all(sum(ww[i][h]*pow(zv[i][h],j,17) for i in range(n) for h in range(len(S)))%17==0 for (j,k,u),ww in weight.items() if j>=3):
    cnt['survivors']+=1;SURV.append((A,S,arr,zv))
 return cnt
C=((6,0,1,0,13,0,10,0,0,0,14,0),(6,0,3,0,15,0,10,0,7,0,6,0),(6,0,3,0,15,0,12,0,11,0,1,0),(6,0,1,0,13,0,6,0,3,0,0,0),(6,0,3,0,15,0,16,0,2,0,8,0),(6,0,1,0,13,0,3,0,1,0,15,0))
def rref(M):
 n=len(M);M=[r[:] for r in M]
 for j in range(n):
  i=next(i for i in range(j,n) if M[i][j]);M[i],M[j]=M[j],M[i];M[j]=[x*pow(M[j][j],-1,17)%17 for x in M[j]]
  for i in range(n):
   if i!=j:
    a=M[i][j];M[i]=[(x-a*y)%17 for x,y in zip(M[i],M[j])]
 return M
def mat(odd):
 xs=range(1,9) if odd else range(9)
 return rref([[pow(x,2*j+odd,17) for x in xs]+[int(i==j) for i in range(6)] for j in range(6)])
E=mat(0);O=mat(1)
def solve(M,rhs):
 n=len(M[0])-12;base=[sum(x*y for x,y in zip(r[6+n:],rhs))%17 for r in M]
 for a in product(range(17),repeat=n):
  yield tuple((b-sum(x*y for x,y in zip(r[6:6+n],a)))%17 for b,r in zip(base,M))+a
OD=list(solve(O,(0,)*6))
def sums(mo):
 for z in solve(E,mo[::2]):
  sm=sum(z)
  if sm==23:yield z
  elif sm==6:
   for i in range(1,9):
    zz=list(z);zz[i]+=17
    if zz[i]<=24:yield tuple(zz)
def matches(mo):
 for z in sums(mo):
  if z[0]>12:continue
  for d in OD:
   x=[(a+b)*9%17 for a,b in zip(z[1:],d)];y=[(a-b)*9%17 for a,b in zip(z[1:],d)]
   if max(x+y)<=12 and all(a+b==c for a,b,c in zip(x,y,z[1:])):yield z,d
def main():
 cnt=Counter();geoc=Counter();highc=Counter()
 for A in orbits(5):
  S,rec=profiles(A)
  cnt['orbits']+=1;cnt['rootsets']+=len(rec);cnt['profiles']+=sum(map(len,rec.values()))
  for r,v in rec.items():
   if len(r)==5 and len(set(r))==1:
    assert len(v)==1 and v[0][0]!=r[0]
    cnt['concurrent profiles']+=1
  n,ls,nodes=geom(A,rec)
  geoc.update(concurrent=n,nonconcurrent=len(ls),nodes=nodes)
  for arr in sorted(ls):highc.update(higher(A,S,rec,arr))
 assert cnt=={'orbits':25,'rootsets':75,'profiles':81,'concurrent profiles':5}
 assert geoc=={'concurrent':170625,'nonconcurrent':15,'nodes':234560}
 assert highc=={'profile tuples':960,'first moment survivors':60,'second moment normalized zero':60,'survivors':30}
 print(cnt,geoc,highc)
 assert [len(list(sums(mo))) for mo in C]==[6,6,5,14,12,8]
 assert all(not list(matches(mo)) for mo in C)
 hits=Counter()
 for A,S,ls,zv in SURV:
  for a in A:
   W=[prod(x-b for b in A if b!=a)%17 for x in S];Wa=prod(a-b for b in A if b!=a)%17
   found=False
   for d in range(18):
    powers=[0]*12
    for x,w,k in zip(S,W,range(len(S))):
     for (m,b),z in zip(ls,zv):
      y=((m*x+b)*d+z[k])%17 if d<17 else (m*x+b)%17
      t=w
      for r in range(12):powers[r]=(powers[r]+t)%17;t=t*y%17
    mo=[-p*pow(Wa,-1,17)%17 for p in powers];assert mo[0]==6
    mean=mo[1]*pow(6,-1,17)%17
    centered=tuple(sum(comb(j,k)*pow(-mean,j-k,17)*mo[k] for k in range(j+1))%17 for j in range(12))
    for b in range(1,17):
     val=tuple(pow(b,j,17)*v%17 for j,v in enumerate(centered))
     if val in C:
      hits[C.index(val)]+=1;found=True;break
    if found:break
   assert found,(A,a,ls,zv)
 assert sum(hits.values())==150
 print('row obstruction hits',hits)
 print('PASS: all exterior survivors have no capped mass23 row at any of their five levels')
if __name__=='__main__':main()
