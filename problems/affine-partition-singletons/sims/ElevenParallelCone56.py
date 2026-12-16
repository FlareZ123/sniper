from itertools import product
p=11
Q={i*i%p for i in range(1,p)}
chi=lambda x: 0 if x%p==0 else (1 if x%p in Q else -1)
def rank(A):
 A=[list(map(lambda x:x%p,r)) for r in A]; k=0
 for j in range(len(A[0])):
  r=next((r for r in range(k,len(A)) if A[r][j]),None)
  if r is None:continue
  A[k],A[r]=A[r],A[k]; c=pow(A[k][j],-1,p); A[k]=[x*c%p for x in A[k]]
  for r in range(k+1,len(A)):
   c=A[r][j]; A[r]=[(x-c*y)%p for x,y in zip(A[r],A[k])]
  k+=1
  if k==len(A):break
 return k
for eps in [1,-1]:
 R=[((1,t,eps*chi(t)%p),eps) for t in range(1,p)]+[((1,0,z%p),eps) for z in [0,3,-3]]+[((1,0,z%p),-eps) for z in [6,-6]]
 f={(0,0,0):2}
 for v,sgn in R:
  for s in range(1,p):
   if chi(s)==sgn:
    x=tuple(s*a%p for a in v);f[x]=f.get(x,0)+1
 assert sum(f.values())==77 and sum(k*(k-1) for k in f.values())==2
 cols=[v for v,_ in R]
 assert len(set(cols))==15
 A=[[v[0]**a*v[1]**b*v[2]**(5-a-b)%p for v in cols] for a in range(6) for b in range(6-a)]
 normals=[(1,a,b) for a,b in product(range(p),repeat=2)]+[(0,1,a) for a in range(p)]+[(0,0,1)]
 maxsec=max(sum(sum(x*y for x,y in zip(v,n))%p==0 for v in cols) for n in normals)
 congr=True
 for n in normals:
  cnt=[0]*p
  for v,k in f.items():cnt[sum(x*y for x,y in zip(v,n))%p]+=k
  if len({c%p for c in cnt})!=1:congr=False
 assert rank(A)==14 and maxsec==5 and congr
 print(eps,rank(A),maxsec,congr)
print("PASS: mixed parallel cone certificate")
