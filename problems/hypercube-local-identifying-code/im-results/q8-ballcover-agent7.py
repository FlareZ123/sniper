"""Independent Q8 ball-hole block-cover relaxation, exact finite CNF."""
from itertools import combinations
import sys
class CNF:
 def __init__(self,n): self.n=n; self.cs=[]
 def new(self):self.n+=1;return self.n
 def add(self,*l): self.cs.append(l)
 def total(self,l,k):
  # unary threshold exact, including negative literals
  if len(l)==1:return l
  a=self.total(l[:len(l)//2],k);b=self.total(l[len(l)//2:],k)
  c=[self.new() for _ in range(min(k,len(a)+len(b)))]
  for i in range(len(a)+1):
   for j in range(len(b)+1):
    z=i+j
    if 1<=z<=len(c): self.add(*([-a[i-1]] if i else []),*([-b[j-1]] if j else []),c[z-1])
    if z+1<=len(c):self.add(*([a[i]] if i<len(a) else []),*([b[j]] if j<len(b) else []),-c[z])
  return c
 def eq(self,l,k):
  if k==0:
   for x in l:self.add(-x)
   return
  t=self.total(l,k+1);self.add(t[k-1]);
  if k<len(l):self.add(-t[k])
 def write(self,p):
  with open(p,'w') as f:
   print('p cnf',self.n,len(self.cs),file=f)
   for c in self.cs:print(*c,0,file=f)
B=[i for i in range(256) if i.bit_count() in (4,6,8)]
V={v:i+1 for i,v in enumerate(B)}
N={v:[u for u in B if (v^u).bit_count()==2] for v in B}
F=CNF(len(B))
F.eq(list(V.values()),17)
for v in range(256):
 if v.bit_count() in (3,5,7):F.add(*[V[b] for b in B if (v^b).bit_count()==1])
E=[]
for a,b in combinations(B,2):
 if (a^b).bit_count()!=2:continue
 e=F.new();E.append(e);F.add(-e,V[a]);F.add(-e,V[b]);
 for w in set(N[a]+N[b])-{a,b}:F.add(-e,-V[w])
F.add(F.total(E,4)[3]);F.add(V[15]);F.add(V[23]);
for v in set(N[15]+N[23])-{15,23}:F.add(-V[v])
F.write(sys.argv[1]);print(F.n,len(F.cs),flush=True)
