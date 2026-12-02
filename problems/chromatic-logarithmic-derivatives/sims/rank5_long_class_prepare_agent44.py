#!/usr/bin/env python3
"""Exact rank-four quotient cores and independent Burnside counts, stdlib only."""
import collections, itertools, math, sys, re

# Stable order used by the verifier. Direct enumeration below certifies this list.
REPS=[(1,2,3,4,5,6,8),(1,2,3,4,5,8),(1,2,3,4,5,8,10),(1,2,3,4,5,8,10,12),
 (1,2,3,4,5,8,10,12,15),(1,2,3,4,5,8,14),(1,2,3,4,8),(1,2,3,4,8,10,11,15),
 (1,2,3,4,8,12),(1,2,3,4,8,13),(1,2,4,6,7,8,9,12,14),(1,2,4,6,7,8,14),
 (1,2,4,7,8),(1,2,4,7,8,13),(1,2,4,8),(1,2,4,8,15)]

def coords(B):
 X={0:0}
 for i,v in enumerate(B):
  if v in X:return None
  X.update({a^v:w|(1<<i) for a,w in list(X.items())})
 return X

def basis(S):
 B=[];X={0:0}
 for v in S:
  if v not in X:
   B.append(v);X=coords(B)
   if len(B)==4:return B,X
 return None,None

def normalize(S):
 B,X=basis(S)
 return tuple(sorted(X[v] for v in S)) if B else None

def code(S):
 return [sum(((a&v).bit_count()%2)<<j for j,v in enumerate(S)) for a in range(16)]

def invariant(S):return len(S),tuple(sorted(x.bit_count() for x in code(S)))

def maps(S,R):
 if invariant(S)!=invariant(R):return
 B,X=basis(S);ind=[X[v] for v in S];target=set(R)
 for Y in itertools.permutations(R,4):
  YX=coords(Y)
  if YX is None:continue
  inverse={w:v for v,w in YX.items()};image=[inverse[i] for i in ind]
  if set(image)==target:yield tuple(R.index(v) for v in image)

def cubic_graphs(n=6):
 def fill(i,rem,E):
  if i==n:
   adj=[set() for _ in rem]
   for u,v in E:adj[u].add(v);adj[v].add(u)
   S={0};stack=[0]
   while stack:
    for v in adj[stack.pop()]-S:S.add(v);stack.append(v)
   if len(S)==n:yield E
   return
  for l in range(rem[i]//2+1):
   def alloc(j,k,F,rs):
    if j==n:
     if k==0:yield from fill(i+1,rs,F)
     return
    for a in range(min(k,rs[j])+1):
     cs=rs.copy();cs[j]-=a
     yield from alloc(j+1,k-a,F+[(i,j)]*a,cs)
   yield from alloc(i+1,rem[i]-2*l,E+[(i,i)]*l,rem)
 yield from fill(0,[3]*n,[])

def signatures(E):
 par=list(range(6));T=[[] for _ in par];sig=[0]*len(E);B=0
 def find(i):
  while par[i]!=i:i=par[i]
  return i
 for i,(u,v) in enumerate(E):
  a,c=find(u),find(v)
  if a!=c:par[a]=c;T[u].append((v,i));T[v].append((u,i))
  else:
   bit=1<<B;B+=1;sig[i]|=bit
   def walk(x,prev):
    if x==v:return True
    for y,j in T[x]:
     if y!=prev and walk(y,x):sig[j]|=bit;return True
    return False
   assert walk(u,-1)
 assert B==4;return sig

def certify_cores():
 P=set();C=0
 for E in cubic_graphs():
  C+=1;S=tuple(sorted(set(signatures(E))-{0}));P.add(normalize(S))
 raw=set()
 for S in P:
  for p in range(4,len(S)+1):
   for T in itertools.combinations(S,p):
    X=normalize(T)
    if X is not None:raw.add(X)
 seen=set()
 for S in raw:
  hits=[i for i,R in enumerate(REPS) if next(maps(S,R),None) is not None]
  assert len(hits)==1,(S,hits);seen.add(hits[0])
 assert C==3550 and len(P)==102 and len(raw)==395 and len(seen)==16
 print('3550 labeled cubic graphs; 395 normalized spanning subsets; exactly 16 listed types.')

def terms(S):
 C=code(S);p=len(S);n=1<<p;count=[0]*n
 for x in C:count[x]+=1
 for i in range(p):
  for x in range(n):
   if x>>i&1:count[x]+=count[x^(1<<i)]
 assert all(x>0 and x&(x-1)==0 for x in count)
 A=[[int(j==x.bit_length()-1) for j in range(5)] for x in count]
 for i in range(p):
  for x in range(n):
   if x>>i&1:A[x]=[u-v for u,v in zip(A[x],A[x^(1<<i)])]
 ans=[]
 for x,row in enumerate(A):
  for k in range(5):
   v=(-1)**k*sum(math.comb(j,k)*row[j] for j in range(k,5))
   if v:ans.append((x,k,v))
 return ans,C[1:]

def burnside(S,A,cap):
 p=len(S);total=0
 for a in A:
  seen=set();sizes=[]
  for i in range(p):
   if i in seen:continue
   j=i;k=0
   while j not in seen:seen.add(j);k+=1;j=a[j]
   sizes.append(k)
  d=[1]+[0]*(cap-p)
  for k in sizes:
   for i in range(k,len(d)):d[i]+=d[i-k]
  total+=sum(d)
 assert total%len(A)==0
 return total//len(A)

if __name__=='__main__':
 certify_cores();AA=[list(maps(S,S)) for S in REPS]
 if len(sys.argv)>1:
  with open(sys.argv[1],'w') as f:
   print(4,len(REPS),file=f)
   for i,(S,A) in enumerate(zip(REPS,AA)):
    R,C=terms(S);print(i,len(S),len(A),len(R),len(C),file=f);print(*S,file=f)
    for a in A:print(*a,file=f)
    for t in R:print(*t,file=f)
    print(*C,file=f)
 if len(sys.argv)>2:
  cap=int(sys.argv[2]);seen=set()
  for path in sys.argv[3:]:
   for line in open(path):
    m=re.fullmatch(r'core (\d+) p (\d+) orbits (\d+) simple (\d+) failed (\d+)\n',line)
    if not m:continue
    i,p,o,s,b=map(int,m.groups());assert i not in seen and p==len(REPS[i])
    assert o==burnside(REPS[i],AA[i],cap),(i,o,burnside(REPS[i],AA[i],cap));seen.add(i)
  assert len(seen)==16;print('All 16 exact Burnside counts agree at cap',cap)
