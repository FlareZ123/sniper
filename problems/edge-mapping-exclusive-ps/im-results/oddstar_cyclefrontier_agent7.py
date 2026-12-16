#!/usr/bin/env python3
"""Necessary local all-cycle model at the exact 2/9 frontier.
q=4k, k=3 or 4; all bad holes absent, all residual leaves good.
Unknown vertices and unknown K5 pairs are relaxed. Every retained paired
cycle has its forced K5 image table. No claim from SAT/timeout.
"""
from itertools import combinations
from oddstar_frontier_common_agent7 import CNF, iffand, guarded_atmost
import argparse,subprocess,time,hashlib,shutil
from pathlib import Path

def make(q,g,cycles,full=False):
 n=q+5*g;h=n;L=list(range(n));V=L+[h];R0=list(range(q));C=CNF();k=q//4
 assert q==4*k and sorted(x for p in cycles for x in p)==L
 U=lambda i:C.v('unsat',i);F=lambda i,j,w:C.v('hit',*sorted((i,j)),w);R=lambda i,j:C.v('res',i,j);G=lambda i,j,w:C.v('group',i,*sorted((j,w)));H=lambda i,j:C.v('hubgroup',i,j);K=lambda i,k:C.v('deficit',i,k);B=lambda i:C.v('heavyrecipient',i);M=lambda i,j:C.v('selected',i,j)
 def label(i):return -1 if i<q else (i-q)//5
 p={};s={};d={};w={}
 for cy in cycles:
  assert len(cy)>=5
  for a,i in enumerate(cy):p[i]=cy[a-1];s[i]=cy[(a+1)%len(cy)];d[i]=cy[(a+2)%len(cy)];w[i]=cy[a-2]
 C.add(U(h));C.add(K(h,k));C.add(-B(h))
 for i in L:
  C.add(R(h,i) if i<q else -R(h,i));C.add(-R(i,h))
  C.add(H(i,h));C.add(H(i,p[i]));C.add(H(i,s[i]));C.add(H(i,d[i]));C.add(F(h,i,d[i]))
  C.add(-F(h,i,p[i]));C.add(-F(h,i,s[i]));C.add(-F(h,i,w[i]))
  for j in L:
   if i==j:continue
   if j not in (p[i],s[i],d[i]):
    C.add(-H(i,j),F(h,i,j));C.add(H(i,j),-F(h,i,j))
   if i>=q and label(i)!=label(j):C.add(-F(h,i,j))
  C.add(F(i,s[i],h));C.add(F(i,s[i],d[i]))
  C.add(F(i,d[i],p[i]))
  for j in L:
   if j in (i,p[i],s[i],d[i],w[i]):continue
   C.add(-F(h,i,j),F(i,d[i],j));C.add(-F(h,i,j),F(i,j,p[i]));C.add(-F(h,i,j),F(i,j,s[i]));C.add(-F(h,i,j),-F(h,j,i))
 for i,j in combinations(L,2):
  if label(i)==label(j) and i>=q:
   C.add(F(h,i,j),F(h,j,i));C.add(-F(h,i,j),-F(h,j,i))
 E0={tuple(sorted((i,d[i]))) for i in R0}
 for size in (k+1,k+2):
  for S in combinations(R0,size):
   if any(e in E0 for e in combinations(S,2)):continue
   conflicts=[F(h,i,j) for i in S for j in S if i!=j]
   if size<5 or size>=k+2:C.add(*conflicts)
   else:
    for i in S:
     for j in R0:
      if j not in (i,d[i]):C.add(*conflicts,-F(h,i,j))
 for S in combinations(R0,5):
  miss=[]
  for i,j in combinations(S,2):
   z=C.v('nonconf',i,j);iffand(C,z,[-F(h,i,j),-F(h,j,i)]);miss.append(z)
  C.add(*miss)
 arcs=[F(h,i,j) for i in R0 for j in R0 if i!=j];C.atmost([-x for x in arcs],len(arcs)-(2*q-2*k),('internalmin',))
 for i,j in combinations(V,2):
  C.atmost([F(i,j,z) for z in V if z not in (i,j)],2,('image',i,j));C.add(-R(i,j),-R(j,i))
 for i in L:
  O=[j for j in V if j!=i]
  for j in O:C.add(-R(i,j),U(i));C.add(-H(i,j),-R(i,j))
  C.atmost([H(i,j) for j in O],5,('hubgroupsize',i))
  for j,l in combinations(O,2):
   x,y=F(i,j,l),F(i,l,j);a,b=H(i,j),H(i,l)
   C.add(-a,-b,x,y);C.add(-a,-b,-x,-y)
   C.add(-a,-x,b);C.add(-b,-y,a)
   C.add(-x,-b,a,R(i,j));C.add(-y,-a,b,R(i,l))
   if full:
    z=G(i,j,l);C.add(-z,-R(i,j));C.add(-z,-R(i,l));C.add(-z,x,y);C.add(-z,-x,-y);C.add(-x,R(i,j),z);C.add(-y,R(i,l),z);C.add(-a,-b,z);C.add(-z,-a,b);C.add(-z,-b,a)
  if full:
   for j,l,w0 in combinations(O,3):
    x,y,z=G(i,j,l),G(i,j,w0),G(i,l,w0);C.add(-x,-y,z);C.add(-x,-z,y);C.add(-y,-z,x)
   for j in O:C.atmost([G(i,j,l) for l in O if l!=j],4,('groupsize',i,j))
 for i in V:
  O=[j for j in V if j!=i];ks=[K(i,d0) for d0 in (1,2,3,4)];C.amo(ks);C.add(-U(i),*ks)
  for a in ks:C.add(-a,U(i))
  C.add(-K(i,3),B(i));C.add(-K(i,4),-B(i));C.add(-B(i),U(i))
  for d0 in (1,2,3,4):guarded_atmost(C,[R(i,j) for j in O],4*d0,('rescap',i,d0),[K(i,d0)])
  for j,l in combinations(O,2):C.add(-K(i,1),-R(i,j),-R(i,l),F(i,j,l),F(i,l,j))
  for S in combinations(O,3):C.add(-K(i,2),*[-R(i,j) for j in S],*(F(i,j,l) for j in S for l in S if j!=l))
  C.amo([M(i,j) for j in O])
  for j in O:C.add(-M(i,j),K(i,1));C.add(-M(i,j),R(i,j));C.add(-M(i,j),B(j));C.add(-B(j),-R(i,j),M(i,j));C.add(-K(j,4),-R(i,j))
  for S in combinations(O,4):C.add(-K(i,1),*[-R(i,j) for j in S],*[M(i,j) for j in S])
 for j in V:
  hits=[];marks=[]
  for i in V:
   if i==j:continue
   arr=[]
   for l in V:
    if l in (i,j):continue
    z=C.v('rawhit',i,l,j);iffand(C,z,[R(i,l),F(i,l,j)]);arr.append(z);C.add(-B(j),-z,M(i,j));C.add(-K(j,4),-z)
   base=C.v('base',i,j);C.add(-R(i,j),*arr,base);hits+=arr+[base];marks.append(M(i,j))
   guarded_atmost(C,arr,2,('selectedhits',i,j),[M(i,j)])
   for a,b in combinations(arr,2):C.add(-K(i,1),-U(j),-R(i,j),-a,-b,M(i,j))
  guarded_atmost(C,hits,4,('satcap',j),[-U(j)])
  guarded_atmost(C,hits,2,('lightcap',j),[U(j),-B(j)])
  guarded_atmost(C,hits,4,('heavycap',j),[B(j)])
  guarded_atmost(C,hits,2,('high3cap',j),[K(j,3)])
  guarded_atmost(C,marks,2,('markcap',j),[B(j)])
  guarded_atmost(C,marks,1,('mark3cap',j),[K(j,3)])
 return C

def run(q,g,cycles,full=False,timeout=60,proof=False,prefix='cyclefrontier',solver='cadical',checker='./checker'):
 t=time.time();C=make(q,g,cycles,full);stem=f'{prefix}_{q}_{g}_{"-".join(str(len(c)) for c in cycles)}_{int(full)}';C.write(stem+'.cnf');print('CNF',len(C.names),len(C.cl),stem,flush=True)
 cmd=[solver,'--seed=7',stem+'.cnf'];
 if proof:cmd=[solver,'--lrat',stem+'.cnf',stem+'.lrat']
 try:
  with open(stem+'.out','w') as f:r=subprocess.run(cmd,stdout=f,stderr=subprocess.STDOUT,timeout=timeout)
 except subprocess.TimeoutExpired:print('TIMEOUT',time.time()-t);return 0
 print('RETURN',r.returncode,time.time()-t,flush=True)
 if proof and r.returncode==20:
  r1=subprocess.run([checker,stem+'.cnf',stem+'.lrat'],capture_output=True,text=True);print(r1.stdout,flush=True);assert r1.returncode==0 and 'LRAT=true' in r1.stdout
  print('SHA256',hashlib.sha256(Path(stem+'.cnf').read_bytes()).hexdigest())
 if r.returncode==10:
  true=set(int(z) for line in open(stem+'.out') if line.startswith('v ') for z in line[2:].split() if int(z)>0);h=q+5*g
  for tag in ('deficit','heavyrecipient','selected','res','hit','rawhit','base'):
   vals=[k for k,v in C.names.items() if k[0]==tag and v in true and (tag not in ('res','hit') or h in k[1:])];print(tag,vals)
 return r.returncode
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--full',action='store_true');p.add_argument('--timeout',type=int,default=60);p.add_argument('--proof',action='store_true');p.add_argument('--solver',default='cadical');p.add_argument('--checker',default='./checker');p.add_argument('--prefix',default='cyclefrontier');p.add_argument('--mode',choices=['11','5+6','12','6+6'],default='11');a=p.parse_args()
 if a.mode in ('11','5+6'):
  cycles=[tuple(j for i in range(5) for j in (i,16+i))]+([tuple(range(5,16))] if a.mode=='11' else [tuple(range(5,10)),tuple(range(10,16))]);q,g=16,1
 else:cycles=[tuple(range(12))] if a.mode=='12' else [tuple(range(6)),tuple(range(6,12))];q,g=12,0
 run(q,g,cycles,a.full,a.timeout,a.proof,a.prefix,a.solver,a.checker)
