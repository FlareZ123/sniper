"""Exact degree36 field witness and first-order lift diagnostics at p=41."""
P=41; D=36; F=389
S=[True]+[False]*F
for n in range(1,F+1): S[n]=any(n>=a and S[n-a] for a in (39,40,47))
allowed=[not S[F-j] for j in range(F+1)]
def mul(a,b,m):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b): c[i+j]=(c[i+j]+x*y)%m
 return c
def trim(a):
 while a and a[-1]==0:a.pop()
 return a
def rem(a,b,p):
 a=trim(a[:]);b=trim(b[:]);inv=pow(b[-1],-1,p)
 while len(a)>=len(b):
  s=len(a)-len(b);v=a[-1]*inv%p
  for j,x in enumerate(b):a[s+j]=(a[s+j]-v*x)%p
  trim(a)
 return a
def gcd(a,b,p):
 while b:a,b=b,rem(a,b,p)
 return [x*pow(a[-1],-1,p)%p for x in a]
def div(a,b,p):
 a=trim(a[:]);d=len(b)-1;q=[0]*(len(a)-d);inv=pow(b[-1],-1,p)
 for i in range(len(a)-1,d-1,-1):
  q[i-d]=a[i]*inv%p
  for j,x in enumerate(b):a[i-d+j]=(a[i-d+j]-q[i-d]*x)%p
 assert not any(a);return q
p=P
f=[1]+[0]*39+[p-1];g=[1]+[0]*39;g[7]=1;g[39]=8
r=gcd(f,g,p);print('gcd',r,'deg',len(r)-1)
q=div(f,r,p);h=div(g,r,p);assert len(q)==37 and len(h)<=36
scale=pow(q[0],-1,p);q=[a*scale%p for a in q];h=[a*scale%p for a in h]
v=[]
for j in range(F+1):v.append(((h[j] if j<len(h) else 0)-sum(q[i]*v[j-i] for i in range(1,min(j,D)+1)))%p)
assert v[0]==v[7]==1 and all(allowed[j] or not x for j,x in enumerate(v));print('field separator PASS; q=',q)
# Hensel for arbitrary proper degree-36 series with this residue and v0=v7=1.
# For j<36 force v0=v7=1, others zero. For j>=36 exact recurrence.
M=p*p;base=[0]*(F+1);base[0]=base[7]=1;der=[[0]*D for _ in range(F+1)]
rows=[]
for j in range(D,F+1):
 base[j]=-sum(q[i]*base[j-i] for i in range(1,D+1))%M
 for k in range(D):der[j][k]=(-v[j-k-1]-sum(q[i]*der[j-i][k] for i in range(1,D+1)))%p
 assert base[j]%p==v[j]
 if not allowed[j]:
  assert base[j]%p==0
  rows.append((j,der[j]+[(-base[j]//p)%p]))
# incremental elimination, retain exact prefix at first inconsistency
basis={}
for j,row in rows:
 for i,r in sorted(basis.items()):
  a=row[i];row=[(x-a*y)%p for x,y in zip(row,r)]
 k=next((k for k,x in enumerate(row[:-1]) if x),None)
 if k is None:
  if row[-1]:print('NO mod p^2 lift of full proper recurrence; first inconsistent index',j,'rank',len(basis),'rhs',row[-1]);break
 else:
  z=pow(row[k],-1,p);basis[k]=[x*z%p for x in row]
else:print('consistent lift rank',len(basis))
# Explicit linear-combination obstruction.
basis={};rhs={};weights={}
for j,row0 in rows:
 row=row0[:];w={j:1}
 for i,r in sorted(basis.items()):
  a=row[i];row=[(x-a*y)%p for x,y in zip(row,r)]
  for k,b in weights[i].items():w[k]=(w.get(k,0)-a*b)%p
 k=next((k for k,x in enumerate(row[:-1]) if x),None)
 if k is None:
  if row[-1]:
   w={i:x*pow(row[-1],-1,p)%p for i,x in w.items() if x};print('obstruction weights',sorted(w.items()));rowdict=dict(rows)
   z=[sum(a*rowdict[j][k] for j,a in w.items())%p for k in range(D+1)];assert z==[0]*D+[1];print('certificate 0=1 PASS');break
 else:
  z=pow(row[k],-1,p);basis[k]=[x*z%p for x in row];weights[k]={i:x*z%p for i,x in w.items() if x}
print('H =',h)
