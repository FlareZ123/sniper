import sys
from itertools import combinations,combinations_with_replacement,permutations,product
from collections import Counter
N=81; P=[1,3,9,27]; vec=[tuple(x//p%3 for p in P) for x in range(N)]
A=[[sum(p*((a+b)%3) for p,a,b in zip(P,vec[x],vec[y])) for y in range(N)] for x in range(N)]
D=[[sum(a*b for a,b in zip(vec[x],vec[y]))%3 for y in range(N)] for x in range(N)]
neg=[A[x][x] for x in range(N)]
def cf(B):
 q=[0]*N;q[0]=1
 for x in B:q=[(q[t]-q[A[t][neg[x]]])%3 for t in range(N)]
 return q
def span(B):
 s={0}
 for x in B:s|={A[y][x] for y in s}|{A[y][neg[x]] for y in s}
 return s
def sums(B):
 s={0}
 for x in B:s|={A[y][x] for y in s}
 return s
def zero_free(B):
 s={0}
 for x in B:
  if neg[x] in s:return False
  s|={A[y][x] for y in s}
 return True
def sumall(B):
 r=0
 for x in B:r=A[r][x]
 return r
def classify(B):
 q=cf(B);T=sumall(B);Z=neg[T];c=q[Z]
 Q=[(q[A[Z][x]]-c)%3 for x in range(N)]
 rad=[x for x in range(N) if all((Q[A[x][y]]-Q[x]-Q[y])%3==0 for y in P)]
 r=4-next(k for k in range(5) if 3**k==len(rad))
 if r!=2 or c!=0 or sum(x==0 for x in Q)!=45:return None
 for l in range(1,N):
  if D[l][Z]!=1:continue
  for m in range(l+1,N):
   if D[m][Z]!=1:continue
   if all(Q[x]==D[l][x]*D[m][x]%3 for x in range(N)):
    return l,m,rad
 raise AssertionError(B)
def normalized_orbit(B):
 out=set()
 for I in combinations(range(6),4):
  a=[B[i] for i in I]
  if len(span(a))!=81:continue
  coords={0:0}
  for j,x in enumerate(a):
   coords.update({A[y][x]:i+P[j] for y,i in list(coords.items())}|{A[y][neg[x]]:i+2*P[j] for y,i in list(coords.items())})
  extras=[coords[B[i]] for i in range(6) if i not in I]
  for p in permutations(range(4)):
   out.add(tuple(sorted(sum(P[p[j]]*vec[e][j] for j in range(4)) for e in extras)))
 return out
assert len(sys.argv)==2
open(sys.argv[1],"w").close()
seen=set();orbits=[]
for a,b in combinations_with_replacement(range(1,N),2):
 B=P+[a,b]
 if (a,b) in seen or not zero_free(B):continue
 o=normalized_orbit(B);seen|=o
 c=classify(B)
 if c is None:continue
 l,m,rad=c; proj=[(D[l][x],D[m][x]) for x in B]
 holes=Counter((D[l][x],D[m][x]) for x in set(range(N))-sums(B))
 one=[]
 for i in range(6):
  h_i=Counter((D[l][x],D[m][x]) for x in set(range(N))-sums(B[:i]+B[i+1:]))
  one.append(tuple(h_i[(u,v)] for u,v in product(range(3),repeat=2)))
 print(B,'orbit',len(o),'projection',proj,'holes',sorted(holes.items()),'one holes',one)
 orbits.append(B)
 with open(sys.argv[1],"a") as f: print(*B,l,m,file=f)
print('all normalized zero-free',len(seen),'rank2 orbits',len(orbits))
assert len(seen)==1705 and len(orbits)==10
