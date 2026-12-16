"""Mixed affine high-map W5 four-color obstruction, Agent 21.
Pass possibly nonbijective vertex indices, e.g. 01 or 02.
Outputs w5_affine_mixed.cnf. Requires Python 3 only.
"""
import itertools,sys
Q=range(8); V={}; C=[];T=range(2,8)
free=set(map(int,sys.argv[1])) if len(sys.argv)>1 and sys.argv[1]!='-' else set()
def mul(a,b):
 c=0
 while b:
  if b&1:c^=a
  b>>=1; a<<=1
  if a&8:a^=11
 return c
inv={a:next(b for b in Q if mul(a,b)==1) for a in range(1,8)}
for i in range(5):
 for t in T:
  for u in T:
   if t!=u:V[i,t,u]=len(V)+1
 for u in T:V[i,0,u]=len(V)+1
for i in range(5):
 for t in [0,*T]:
  row=[v for (j,a,b),v in V.items() if j==i and a==t]
  if t==0 or i not in free:C.append(row);C += [[-x,-y] for x,y in itertools.combinations(row,2)]
 for u in T:
  row=[v for (j,a,b),v in V.items() if j==i and a!=0 and b==u]
  if i in free:C.append(row)
  C += [[-x,-y] for x,y in itertools.combinations(row,2)]
def lit(i,a,c,b,h):
 if a==b:return V[i,0,mul(h^a,inv[c^a])]
 return V[i,mul(c^a,inv[b^a]),mul(h^a,inv[b^a])]
n=0
for tail in itertools.product(Q,repeat=3):
 w=(0,1)+tail
 if any(w[i]==w[(i+1)%5] for i in range(5)):continue
 if len(set(w))!=4:continue
 n+=1
 for h,k in itertools.combinations(set(Q)-set(w),2):C.append(list(set(lit(i,w[i-1],w[i],w[(i+1)%5],x) for i in range(5) for x in [h,k])))
# Frobenius symmetry: for any lambda at vertex 0, can normalize to a representative 2 or 3.
C.append([V[0,0,2],V[0,0,3]])
print('free',free,'views',n,'vars',len(V),'clauses',len(C),flush=True)
with open('w5_affine_mixed.cnf','w') as f:
 print('p cnf',len(V),len(C),file=f)
 for c in C:print(*c,0,file=f)
