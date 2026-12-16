#!/usr/bin/env python3
"""Exact direct P4 C5 separator CNF, optionally mirror-symmetric.
Uses saturated endpoint identities from P4 rigidity, exact 3-regular left-safe matrices,
and explicit local-demand flags plus one-hot interior outputs. No template restrictions
unless --mirror is selected. Decoder checks every paired proper four-word.
"""
from itertools import product,combinations,permutations
from pathlib import Path
import argparse,json
import itertools as I
Q=range(9)

def write(p,R):Path(p).write_text('\n'.join(''.join(map(str,row)) for row in R)+'\n')
def idx(n,i,h,a,b):return h*9+(b if i==0 else a) if i in (0,n-1) else h*81+a*9+b
def guess(R,i,h,a,b):return R[i][idx(len(R),i,h,a,b)]
def views(n,i):
 for h in Q:
  for a in [-1] if i==0 else Q:
   for b in [-1] if i==n-1 else Q:
    if h not in (a,b):yield h,a,b
def counts(R,E):
 n=len(R);out={}
 for h,k in E:
  D=set(Q)-{h,k};z=0
  for w in product(D,repeat=n):
   if any(w[i]==w[i+1] for i in range(n-1)):continue
   if all(guess(R,i,u,w[i-1] if i else -1,w[i+1] if i<n-1 else -1)!=w[i] for u in (h,k) for i in range(n)):z+=1
  out[h,k]=z
 return out
class CNF:
 def __init__(self):self.n=0;self.C=[];self.M={}
 def var(self,k,positive=True):
  if k not in self.M:self.n+=1;self.M[k]=self.n if positive else -self.n
  return self.M[k]
 def cl(self,*ls):
  if any(x is True for x in ls):return
  c=set(x for x in ls if x is not False)
  if any(-x in c for x in c):return
  self.C.append(tuple(sorted(c)))
 def one(self,L):
  self.cl(*L)
  for a,b in I.combinations(L,2):self.cl(-a,-b)
 def atleast(self,L,k):
  if k<=0:return
  for row in I.combinations(L,len(L)-k+1):self.cl(*row)

H=range(5);E=[(i,(i+1)%5) for i in H];D=[tuple(x for x in Q if x not in e) for e in E]

def build(mirror=False,cuts=2,orbit=-1,oneside=False,globalmin=False):
 C=CNF();sides=range(1 if mirror or oneside else 2);F={};B={};G={};T={}
 def V(k):return C.var(k)
 def cl(*x):C.cl(*x)
 def exact(L,k):C.atleast(L,k);C.atleast([-v for v in L],len(L)-k)
 for s in sides:
  for h in H:
   nei=((h-1)%5,(h+1)%5);allowed=[x for x in Q if x not in (h,*nei)]
   for b in Q:
    if b==h:continue
    opts=[x for x in allowed if x!=b]
    if b in nei:opts=[(h+3)%5 if b==(h+1)%5 else (h+2)%5]
    for x in opts:F[s,h,b,x]=V(('F',s,h,b,x))
    C.one([F[s,h,b,x] for x in opts])
   for x in allowed:exact([v for k,v in F.items() if k[:2]==(s,h) and k[-1]==x],1 if x>=5 else 2)
  for e,(h,k) in enumerate(E):
   for b,x in product(D[e],repeat=2):
    a=F.get((s,h,b,x));z=F.get((s,k,b,x));
    if a and z:cl(-a,-z)
 # inactive relabel normalization; every unrestricted witness has a normalized left endpoint.
 allowed=(2,3,5,6,7,8);ps=[{**{x:x for x in range(5)},**dict(zip(range(5,9),p))} for p in permutations(range(5,9))];can=[]
 for v in permutations(allowed):
  if any(x==y for x,y in zip(allowed,v)):continue
  g=dict(zip(allowed,v))
  if any(tuple({p[x]:p[y] for x,y in g.items()}[x] for x in allowed)<v for p in ps):cl(*[-F[0,0,b,x] for b,x in g.items()])
  else:can.append(v)
 assert len(can)==16
 if orbit>=0:
  for b,x in zip(allowed,can[orbit]):cl(F[0,0,b,x])
 if globalmin:
  assert orbit>=0
  swap={x:x for x in allowed};swap[2],swap[3]=3,2
  def canon(v):
   g=dict(zip(allowed,v));vals=[]
   for p in ps:
    for r in (False,True):
     q={x:p[swap[x] if r else x] for x in allowed};z={q[x]:q[y] for x,y in g.items()};vals.append(tuple(z[x] for x in allowed))
   return min(vals)
  assert can[orbit]==canon(can[orbit])
  bad=[v for v in permutations(allowed) if all(x!=y for x,y in zip(allowed,v)) and canon(v)<can[orbit]]
  for s in sides:
   for h in H:
    rot=lambda x:(x+h)%5 if x<5 else x
    for v in bad:cl(*[-F[s,h,rot(b),rot(x)] for b,x in zip(allowed,v)])
 for e,d in enumerate(D):
  for b,c in product(d,d):
   if b!=c:B[e,b,c]=V(('B',e,b,c))
  if mirror:
   for b,c in combinations(d,2):cl(B[e,b,c],B[e,c,b]);cl(-B[e,b,c],-B[e,c,b])
  for b in d:
   exact([B[e,b,c] for c in d if c!=b],3)
   if not mirror:exact([B[e,c,b] for c in d if c!=b],3)
 for s in sides:
  for h,a,c in product(H,Q,Q):
   if h in (a,c):continue
   opts=[b for b in Q if b not in (h,a,c)]
   for b in opts:G[s,h,a,c,b]=V(('G',s,h,a,c,b))
   C.one([G[s,h,a,c,b] for b in opts])
  for a,c in product(Q,repeat=2):
   by=[]
   for e,(h,k) in enumerate(E):
    ts={};d=D[e]
    if a not in d or c not in d:by.append(ts);continue
    for b in d:
     if b in (a,c):continue
     safe=B[e,b,c] if s==0 else -B[e,c,b]
     end=[v for u in (h,k) if (v:=F.get((s,u,b,a)))]
     g=[G[s,u,a,c,b] for u in (h,k)]
     if cuts:
      t=V(('T',s,e,a,c,b));T[s,e,a,c,b]=t;ts[b]=t
      cl(-t,safe)
      for v in end:cl(-t,-v)
      cl(t,-safe,*end);cl(-t,*g)
     else:cl(-safe,*end,*g)
    if cuts:
     for z in combinations(ts.values(),3):cl(*[-v for v in z])
     if a==c:cl(*ts.values())
    by.append(ts)
   if cuts>=2:
    for e in H:
     f=(e+1)%5
     for x in combinations(by[e],2):
      for y in combinations(by[f],2):
       if not set(x)&set(y):cl(*[-by[e][b] for b in x],*[-by[f][b] for b in y])
 # deduplicate clauses
 C.C=list(dict.fromkeys(C.C));return C,F,B,G

def decode(C,F,B,G,model,stem,mirror):
 yes={int(x) for l in Path(model).read_text().splitlines() if l.startswith('v ') for x in l.split()[1:]};assert all(any(v in yes for v in cl) for cl in C.C)
 R=[[0]*(81 if i in (0,3) else 729) for i in range(4)]
 for i in range(4):
  for h,a,b in views(4,i):
   if h not in H:z=next(x for x in Q if x not in (h,a,b))
   elif i in (0,3):
    s=0 if i==0 or mirror else 1;v=b if i==0 else a;z=next(x for x in Q if F.get((s,h,v,x),0) in yes)
   else:
    s=0 if i==1 or mirror else 1;u,v=(a,b) if i==1 else (b,a);z=next(x for x in Q if G.get((s,h,u,v,x),0) in yes)
   assert z not in (h,a,b);R[i][idx(4,i,h,a,b)]=z
 assert not any(counts(R,E).values());write(stem+'.sol',R);print('literal PASS',counts(R,E))
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('stem');p.add_argument('--mirror',action='store_true');p.add_argument('--oneside',action='store_true');p.add_argument('--cuts',type=int,default=2);p.add_argument('--orbit',type=int,default=-1);p.add_argument('--globalmin',action='store_true');p.add_argument('--model');a=p.parse_args();C,F,B,G=build(a.mirror,a.cuts,a.orbit,a.oneside,a.globalmin);print('CNF',C.n,len(C.C),'F',len(F),'B',len(B),'G',len(G),flush=True)
 if a.model:decode(C,F,B,G,a.model,a.stem,a.mirror)
 else:Path(a.stem+'.cnf').write_text(f'p cnf {C.n} {len(C.C)}\n'+''.join(' '.join(map(str,cl))+' 0\n' for cl in C.C))
