#!/usr/bin/env python3
# Exact projection CNF for the four-type subhalf branch q64 k26,28.
# No spatial assumption. CaDiCaL exit 20 on all 62 generated files.
import itertools as I, sys, os, json
q=64

def mul(a,b):
 c=0
 while b:
  if b&1:c^=a
  b>>=1;a<<=1
  if a&q:a^=67
 return c
M=[[mul(a,b) for b in range(q)] for a in range(q)]
sq=[M[x][x] for x in range(q)]
inv=[0]+[next(y for y in range(1,q) if M[x][y]==1) for x in range(1,q)]
tr=[]
for x in range(q):
 t=0
 for _ in range(6):t^=x;x=sq[x]
 assert t in (0,1);tr.append(t)

def canonical(U):
 best=tuple(U)
 for _ in range(6):
  for a in range(1,q):best=min(best,tuple(sorted(M[a][u] for u in U)))
  U=tuple(sq[u] for u in U)
 return best

def type_sets():
 S=set()
 for a,b,c in I.combinations(range(1,q),3):
  d=a^b^c
  if d and d not in (a,b,c):S.add(tuple(sorted((a,b,c,d))))
 C=sorted({canonical(U) for U in S});print('all',len(S),'orbits',len(C),flush=True);return C

class CNF:
 def __init__(self):self.n=0;self.cl=[]
 def var(self):self.n+=1;return self.n
 def add(self,*l):self.cl.append(l)
 def one(self,L):
  self.add(*L)
  for a,b in I.combinations(L,2):self.add(-a,-b)
 def atmost(self,L,k):
  if k>=len(L):return
  if k<0:self.add();return
  if k==0:
   for x in L:self.add(-x)
   return
  # Forward unary sequential implications; overflow forbidden.
  prev=[]
  for i,x in enumerate(L):
   now=[self.var() for _ in range(min(i+1,k))]
   self.add(-x,now[0])
   for j,p in enumerate(prev):
    self.add(-p,now[j])
    if j+1<len(now):self.add(-p,-x,now[j+1])
    else:self.add(-p,-x)
   prev=now
 def exactly(self,L,k):
  # Exact prefix threshold equivalence up to k+1.
  prev=[]
  for i,x in enumerate(L):
   now=[self.var() for _ in range(min(i+1,k+1))]
   for j,s in enumerate(now):
    a=prev[j] if j<len(prev) else None
    if j==0:
     self.add(-x,s)
     if a:self.add(-a,s);self.add(-s,a,x)
     else:self.add(-s,x)
    else:
     b=prev[j-1]
     self.add(-x,-b,s)
     if a:self.add(-a,s);self.add(-s,a,x);self.add(-s,a,b)
     else:self.add(-s,x);self.add(-s,b)
   prev=now
  if k:self.add(prev[k-1])
  if len(prev)>k:self.add(-prev[k])
 def conditional_fiber(self,L,n,r):
  if n==0 or n>len(L):
   for x in L:self.add(-r,-x)
   return
  for sz in range(1,n):
   for P in I.combinations(L,sz):
    S=set(P);self.add(-r,*(-x if x in S else x for x in L))
  for P in I.combinations(L,n+1):self.add(-r,*(-x for x in P))
 def write(self,path):
  with open(path,'w') as f:
   f.write(f'p cnf {self.n} {len(self.cl)}\n')
   for c in self.cl:f.write(' '.join(map(str,c))+' 0\n')

def make(U,k,path):
 C=CNF();P={(x,u):C.var() for x in range(q) for u in U}
 # Each type present; normalize one point of the least type to x=0.
 C.add(P[0,U[0]])
 for u in U:C.add(*(P[x,u] for x in range(q)))
 for x in range(q):
  for a,b in I.combinations(U,2):C.add(-P[x,a],-P[x,b])
 C.exactly(list(P.values()),k)
 Emax=k-24-1 # z<=8, excess<=k+m-(q+1-8)=k-25
 assert Emax in (1,3)
 zero=[];extra=[]
 for a in range(q):
  group=[[] for _ in range(q)]
  for (x,u),v in P.items():group[sq[x^u]^M[a][x]].append(v)
  allowed=list(range(1,Emax+2))
  if a and all(tr[M[u][inv[a]]] for u in U):allowed=[0]+allowed
  R={n:C.var() for n in allowed};C.one(list(R.values()))
  if 0 in R:zero.append(R[0])
  for j in range(2,Emax+2):
   w=C.var();L=[r for n,r in R.items() if n>=j]
   for r in L:C.add(-r,w)
   C.add(-w,*L);extra.append(w)
  for b,L in enumerate(group):
   if not L:continue
   t=tr[M[b][sq[inv[a]]]] if a else 0
   for n,r in R.items():C.conditional_fiber(L,n+t,r)
 assert len(zero)==8
 # z-excess= m+1-k, tangent infinity fixed 1.
 C.atmost(extra,Emax);C.atmost([-z for z in zero],Emax)
 C.exactly([-z for z in zero]+extra,Emax)
 C.write(path)
 return C.n,len(C.cl)

if __name__=='__main__':
 out=sys.argv[1] if len(sys.argv)>1 else '/tmp/subhalf64';os.makedirs(out,exist_ok=True)
 U=type_sets();json.dump(U,open(out+'/types.json','w'))
 for k in (26,28):
  for i,u in enumerate(U):
   path=f'{out}/k{k}_{i:02}.cnf';n,m=make(u,k,path);print(k,i,u,n,m,flush=True)
