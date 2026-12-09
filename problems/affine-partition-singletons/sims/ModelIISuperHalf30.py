"""Exact residual projection search for the super-half sparse branch."""
from collections import Counter
# Irreducible modulus; checked by full multiplication inverse and trace table.
MOD={8:0b1011,16:0b10011,32:0b100101,64:0b1000011,256:0b100011011}

def check(q,s):
 h=q.bit_length()-1; m=q//2; k=m+s; n=k//s; poly=MOD[q]
 def mul(a,b):
  r=0
  while b:
   if b&1:r^=a
   b>>=1; a<<=1
   if a&q:a^=poly
  return r
 M=[[mul(a,b) for b in range(q)] for a in range(q)]
 sq=[M[x][x] for x in range(q)]; inv=[0]+[next(y for y in range(1,q) if M[x][y]==1) for x in range(1,q)]
 def power(x,n):
  z=1
  while n:
   if n&1:z=M[z][x]
   n>>=1;x=sq[x]
  return z
 def trace(x):
  r=0
  for _ in range(h):r^=x;x=sq[x]
  assert r in (0,1)
  return r
 T=list(map(trace,range(q)))
 # For s=1 the additive subgroup is {0}, not GF(1).
 K=tuple(x for x in range(q) if (x==0 if s==1 else power(x,s)==x)); assert len(K)==s
 KB=sum(1<<x for x in K if x)
 types=[u for u in range(1,q) if all(T[M[u][x]]==0 for x in K)];assert len(types)==q//s-1
 rep=[min(x^t for t in K) for x in range(q)]; X=sorted(set(rep));assert len(X)==q//s
 # vertices: u type, x coset. y=(x+u)^2, y distinct iff x+u cosets differ.
 V=[(u,x,rep[x^u]) for u in types for x in X];N=len(V)
 def rs(i,j):
  u,x,y=V[i];v,z,w=V[j]
  if u==v or x==z or y==w:return 0
  mask=0;uv=u^v
  for t in K:
   d=x^z^t; w=d^uv
   if not d or not w:return 0
   r=M[d][inv[sq[w]]]
   if not T[M[u][r]] or not T[M[v][r]] or (KB|mask)>>r&1:return 0
   mask|=1<<r
  return mask
 D=[[0]*N for _ in V]
 for i in range(N):
  for j in range(i):D[i][j]=D[j][i]=rs(i,j)
 Nbr=[sum(1<<j for j,z in enumerate(row) if z) for row in D]
 # translate x coset of distinguished fiber to 0; scale by nonzero K or, when s=1, all F*.
 remaining=set(types); orbitreps=[]
 scales=range(1,q) if s==1 else K[1:]
 while remaining:
  u=min(remaining);orbitreps.append(u);remaining-={M[u][a] for a in scales}
 print('q,s,k,fibers,types,vertices,pair edges,reps:',q,s,k,n,len(types),N,sum(z.bit_count() for z in Nbr)//2,orbitreps,flush=True)
 nodes=[0]*(n+1); sol=[]
 def dfs(S,U,C):
  l=len(S);nodes[l]+=1
  if l==n:sol.append(tuple((V[i][0],V[i][1]) for i in S));return
  if l+C.bit_count()<n:return
  while C:
   bit=C&-C;i=bit.bit_length()-1;C^=bit
   if l+1+C.bit_count()<n:break
   masks=[D[i][j] for j in S]
   # U has disjoint masks from earlier neighbors; a new vertex must see all l targets without a collision.
   mask=0
   for a in masks:
    if not a or a&mask:break
    mask|=a
   else:
    if any(u&a for u,a in zip(U,masks)):continue
    U2=[u|a for u,a in zip(U,masks)]+[mask]
    C2=C&Nbr[i]; CC=C2
    while CC:
     bj=CC&-CC;j=bj.bit_length()-1;CC^=bj
     dj=[D[j][p] for p in S]+[D[j][i]];maskj=0;ok=True
     for a,b in zip(dj,U2):
      if not a or (a&maskj) or (a&b):ok=False;break
      maskj|=a
     if not ok:C2^=bj
    dfs(S+[i],U2,C2)
 for u in orbitreps:
  i=V.index((u,0,rep[u]));dfs([i],[0],Nbr[i])
 print('nodes',nodes,'solutions',len(sol), 'sample',sol[:2],flush=True)
 return sol
if __name__=='__main__':
 for q,s in [(8,2),(16,1),(16,4),(32,2),(64,4),(256,16)]:check(q,s)
