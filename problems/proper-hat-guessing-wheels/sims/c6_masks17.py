#!/usr/bin/env python3
"""Exact unrestricted C6 proper hat guessing certificate generator."""
from itertools import product, permutations, combinations
Q=range(5)
class CNF:
    def __init__(self): self.ids={};self.cs=[]
    def v(self,*k):
        if k not in self.ids:self.ids[k]=len(self.ids)+1
        return self.ids[k]
    def add(self,*l): self.cs.append(l)
    def save(self,path):
        with open(path,'w') as f:
            print('p cnf',len(self.ids),len(self.cs),file=f)
            for c in self.cs:print(*c,0,file=f)

SEEDS=(51,85,107,109,124,205,206,295,299,327,345,369,397,433,440,1063,1077,1086,1130,1132,1182,4579,5080)
def orbit(m):
 return {sum(1<<(4*p[j]+p[i] if tr else 4*p[i]+p[j]) for i in range(4) for j in range(4) if m>>(4*i+j)&1) for p in permutations(range(4)) for tr in (0,1)}
def masks():
 O=set().union(*(orbit(m) for m in SEEDS));a=bytearray(65536)
 for m in O:a[m]=1
 for i in range(16):
  for m in range(65536):
   if m>>i&1:a[m]|=a[m^(1<<i)]
 bad=[m for m in range(65536) if not a[m] and all(a[m|1<<i] for i in range(16) if not m>>i&1)]
 assert len(O)==834 and sum(a)==55636 and len(bad)==981
 return O,bad

def gen(n,colors):
 f=CNF()
 for b in range(colors):
  for a,c in product([x for x in Q if x!=b],repeat=2):f.v('hit',0,a,c,b)
 for a,c in product(Q,Q):
  vs=[f.v('hit',0,a,c,b) for b in range(colors) if b not in (a,c)]
  for x,y in combinations(vs,2):f.add(-x,-y)
  if all(b<colors for b in Q if b not in (a,c)):f.add(*vs)
 for i in range(1,n):
  for a,c in product(Q,Q):
   if i==1 and a>=colors or i==n-1 and c>=colors:continue
   vs=[f.v('hit',i,a,c,b) for b in Q if b not in (a,c)]
   f.add(*vs)
   for x,y in combinations(vs,2):f.add(-x,-y)
 for w in product(Q,repeat=n):
  if w[0]>=colors or any(w[i]==w[(i+1)%n] for i in range(n)):continue
  f.add(*(f.v('hit',i,w[i-1],w[(i+1)%n],w[i]) for i in range(n)))
 return f

def hits(f,i,b):return [f.v('hit',i,a,c,b) for a,c in product([x for x in Q if x!=b],repeat=2)]
def exact4(f,vs,O):
 sels=[]
 for m in sorted(O):
  if m.bit_count()!=4:continue
  v=f.v('mask4',tuple(vs),m);sels.append(v)
  for j,x in enumerate(vs):f.add(-v,x if m>>j&1 else -x)
 f.add(*sels)

def addcuts(f,vs,bad):
 for m in bad:f.add(*(x for j,x in enumerate(vs) if not m>>j&1))
def thresholds(f,vs,K):
 T=lambda j,k:f.v('cnt',tuple(vs),j,k)
 for j in range(len(vs)+1):f.add(T(j,0))
 for k in range(1,K+1):f.add(-T(0,k))
 for j,x in enumerate(vs,1):
  for k in range(1,K+1):
   a,b,t=T(j-1,k),T(j-1,k-1),T(j,k)
   f.add(-a,t);f.add(-x,-b,t);f.add(-t,a,x);f.add(-t,a,b)
 return [T(len(vs),k) for k in range(K+1)]

if __name__=='__main__':
 import sys
 mode=sys.argv[1];O,bad=masks();n=6
 if mode=='mask':
  f=gen(n,1)
  for m in sorted(O):f.add(*[-i-1 for i in range(16) if m>>i&1])
 elif mode=='two4':
  f=gen(n,2)
  for b in range(2):exact4(f,hits(f,0,b),O)
 elif mode=='three13':
  f=gen(n,3);T=[]
  for b in range(3):
   vs=hits(f,0,b);addcuts(f,vs,bad);t=thresholds(f,vs,6);f.add(t[4]);T.append(t)
  for p in product(range(4,7),repeat=3):
   if sum(p)==14:f.add(*[-T[j][p[j]] for j in range(3)])
 elif mode in ('full','uniform','mixed51','mixed85'):
  f=gen(n,5)
  for i in range(n):
   T=[]
   for b in Q:
    vs=hits(f,i,b);addcuts(f,vs,bad);t=thresholds(f,vs,7);f.add(t[4]);f.add(-t[7]);T.append(t)
   for a,b in combinations(Q,2):f.add(T[a][5],T[b][5])
  if mode=='uniform':
   for i in range(n):
    for b in Q:
     vs=hits(f,i,b);f.add(f.v('cnt',tuple(vs),16,5));f.add(-f.v('cnt',tuple(vs),16,6))
  if mode.startswith('mixed'):
   m=int(mode[5:]);vs=hits(f,0,0)
   for j,x in enumerate(vs):f.add(x if m>>j&1 else -x)
  else:
   f.add(f.v('hit',0,0,0,1));f.add(f.v('hit',0,0,1,2));f.add(-f.v('hit',0,0,2,4))
 else:raise SystemExit(mode)
 f.save(mode+'6.cnf');print(len(f.ids),len(f.cs))
