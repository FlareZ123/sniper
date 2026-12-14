"""Exact universal-component and homogeneous-module certificates. Requires NetworkX."""
from itertools import combinations
import networkx as nx
import subprocess,sys

def toggle(A,i,j):
 B=A[:]; B[i]^=1<<j; B[j]^=1<<i
 return B
def complement(A):
 n=len(A)
 return [x^((1<<n)-1)^(1<<i) for i,x in enumerate(A)]
def cap(A): return max(A.count(x) for x in A)
def regular_solutions(T):
 n=len(T); R=[x|(1<<(i+n)) for i,x in enumerate(T)]
 piv=[];k=0
 for j in range(n):
  p=next((i for i in range(k,n) if R[i]>>j&1),None)
  if p is None:continue
  R[k],R[p]=R[p],R[k]
  for i in range(n):
   if i!=k and R[i]>>j&1:R[i]^=R[k]
  piv.append(j);k+=1
 def sol(b):
  a=[((x>>n)&b).bit_count()%2 for x in R]
  if any(a[k:]):return None
  return sum(a[i]<<j for i,j in enumerate(piv))
 return k,sol((1<<n)-1),[sol(1<<j) for j in range(n)]
def rank(A):return regular_solutions(A)[0]
def block(A,typ,empty=True):
 n=len(A)
 if typ=='S':
  r=rank(A);good=lambda i,j:rank(toggle(A,i,j))==r-2
  B=A
 else:
  T=[a^(1<<i) for i,a in enumerate(A)]
  r,w,V=regular_solutions(T)
  assert w is not None
  if r<4:return None
  good=lambda i,j:V[i] is not None and V[j] is not None and (((V[i]>>j)&1)^(((w>>i)&1)*((w>>j)&1)))
  B=complement(A)
 c=cap(B); c0=max(c,B.count(0)+1);res=[None,None]
 for i,j in combinations(range(n),2):
  if not good(i,j):continue
  D=toggle(B,i,j)
  if typ=='S' and 0 in D:continue
  if cap(D)>c:continue
  if empty and max(cap(D),D.count(0)+1)>c0:continue
  res[(B[i]>>j)&1]=(i,j)
 return res if all(x is not None for x in res) else None
def module_cert(A):
 n=len(A)
 for co,B in enumerate((A,complement(A))):
  if 0 in B:continue
  r,w,V=regular_solutions(B)
  if r<4:continue
  c=cap(B);res=[None,None]
  for i,j in combinations(range(n),2):
   if V[i] is None or V[j] is None:continue
   if w is not None and (V[i].bit_count()%2 or V[j].bit_count()%2):continue
   if not (V[i]>>j&1):continue
   D=toggle(B,i,j)
   if 0 in D or cap(D)>c:continue
   res[B[i]>>j&1]=(i,j)
  if all(x is not None for x in res):return co,res
 return None
def adj(G):return [sum(1<<j for j in G[i]) for i in range(len(G))]
rows=[];modules={};graphs={}
for G in nx.graph_atlas_g():
 n=len(G)
 if n<2 or not nx.is_connected(G):continue
 A=adj(G);ok=bool(block(A,'S') or block(A,'T'))
 m=sum(1<<k for k,(i,j) in enumerate(combinations(range(n),2)) if A[i]>>j&1)
 rows.append(f'{n} {m} {int(ok)}\n')
 modules[n,m]=bool(module_cert(A));graphs[n,m]=G
p=subprocess.run([sys.argv[1]],input=''.join(rows),text=True,capture_output=True,check=True)
counts={};names=[]
for n,m,s in map(str.split,p.stdout.splitlines()):
 n=int(n);m=int(m);d=counts.setdefault(n,[0,0,0,0,0,0]);d[0]+=1
 if s=='B':d[1]+=1
 elif s=='T0':d[2]+=1
 elif s=='T1':d[3]+=1
 elif s!='X':raise AssertionError(s)
 d[4]+=s!='X';d[5]+=modules[n,m]
 assert not modules[n,m] or s!='X'
 if n==5 and s!='X':names.append(nx.to_graph6_bytes(graphs[n,m],header=False).decode().strip())
print(counts);print(sorted(names))
assert counts=={2:[1,0,0,0,0,0],3:[2,0,0,0,0,0],4:[6,0,0,0,0,0],5:[21,1,4,2,7,0],6:[112,34,8,8,50,0],7:[853,428,67,60,555,80]}
assert set(names)=={'DBc','DJc','DbW','Dhc','DjW','Db[','DJ{'}
for n in range(8,101,6):
 A=adj(nx.cycle_graph(n));assert block(A,'T')
print('PASS: universal component and module atlas, cycle inverse family')
