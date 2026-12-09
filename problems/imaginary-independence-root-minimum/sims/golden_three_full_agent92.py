#!/usr/bin/env python3
# Exact dual-checkable linear relaxation of 3 new full-core clique columns.
import itertools, math, sys, json, os
from collections import defaultdict
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import lil_matrix, coo_matrix, hstack, vstack, csr_matrix
A=[38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356]
def x(v):a,b,c,d=v;return (-d,a,b-3*d,c)
def plus(a,b):return tuple(x+y for x,y in zip(a,b))
def minus(a,b):return tuple(x-y for x,y in zip(a,b))
B=[[(0,0,0,0)]*28 for _ in range(28)];B[0][0]=(1,0,0,0)
for p in range(1,28):B[0][p]=plus(B[0][p-1],x(B[0][p-1]))
for j in range(1,28):
 for p in range(28-j):B[j][p]=x(B[j-1][p])
def subs(s):
 t=s
 while True:
  yield t
  if not t:return
  t=(t-1)&s

def base(delmask):
 C=[i for i in range(14) if not delmask>>i&1];E=[i for i in range(14,27) if not delmask>>i&1];r,m=len(C),len(E)
 cl=[0];deg={0:r}
 for s in range(1,1<<m):
  u=(s&-s).bit_length()-1;t=s^(1<<u)
  if t not in deg:continue
  q=sum(1<<E[j] for j in range(m) if t>>j&1)
  if q&~A[E[u]]:continue
  q|=1<<E[u];cl.append(s);deg[s]=sum((A[i]&q)==q for i in C)
 return C,E,cl,deg

def model(delmask,mode=0):
 C,E,cl,d=base(delmask);r,m=len(C),len(E);n=3*(len(cl)-1);idx={s:3*i for i,s in enumerate(cl[1:])};basev=B[0][r+3];W=[None]*n
 for s in cl[1:]:
  j=s.bit_count();p=d[s];basev=plus(basev,B[j][p]);
  for k in range(3):W[idx[s]+k]=minus(B[j][p+k+1],B[j][p+k])
 rows=[];rhs=[]
 def add(row,b=0):
  row={i:v for i,v in row.items() if v};rows.append(row);rhs.append(b)
 for s in cl[1:]:
  i=idx[s];add({i+1:1,i:-1});add({i+2:1,i+1:-1})
  for k in range(3):
   for b in range(m):
    if s>>b&1 and s^(1<<b):add({i+k:1,idx[s^(1<<b)]+k:-1})
 # Möbius nonnegativity in all maximal exterior cliques.
 maximal=[s for s in cl[1:] if not any(t!=s and t&s==s for t in cl)]
 for u in maximal:
  for t in subs(u):
   row=defaultdict(int);const=0
   for v in subs(u^t):
    sign=(-1)**v.bit_count();s=t|v
    if s==0:const+=sign*3
    else:
     for k in range(3):row[idx[s]+k]-=sign
   add(row,const)
 # Add local threshold convex-hull inequalities for all pair/triple subcliques.
 if mode:
  for u in cl[1:]:
   if u.bit_count() not in (2,3):continue
   us=list(subs(u));us.remove(0);us.sort()
   # For any two intersecting subcliques p,q, count overlap thresholds.
   # h(p)>=i,h(q)>=j and h(p&q)<=k imply h(p|q)>=i+j-k.
   for p in us:
    for q in us:
     if p>=q or p|q!=u or p&q==p or p&q==q:continue
     t=p&q
     for i in range(1,4):
      for j in range(1,4):
       for k in range(4):
        h=i+j-k
        if h<=0 or h>3:continue
        if t==0 and k<3:continue
        row={idx[p]+i-1:1,idx[q]+j-1:1,idx[u]+h-1:-1}
        if t and k<3:row[idx[t]+k]=row.get(idx[t]+k,0)-1
        add(row,1)
 return n,basev,W,rows,rhs

def solve(delmask,mode=0):
 n,b,W,rows,rhs=model(delmask,mode);R=len(rows);ii=[];jj=[];vv=[]
 for i,row in enumerate(rows):
  for j,v in row.items():ii.append(i);jj.append(j);vv.append(v)
 M=coo_matrix((vv,(ii,jj)),shape=(R,n)).tocsr();Wnp=np.array(W,dtype=float).T
 # Scale two complex embeddings: exact integer combinations, for better numerics.
 D=np.array([[1000,0,-382,0],[0,1000,0,-382],[10,0,-26,0],[0,10,0,-26]],dtype=float)/1000
 F=D@Wnp;g=D@np.array(b,dtype=float)
 mat=vstack([hstack([M,csr_matrix((R,1))]),hstack([csr_matrix(F),-np.ones((4,1))]),hstack([csr_matrix(-F),-np.ones((4,1))])]).tocsr()
 rr=linprog(np.r_[np.zeros(n),1],A_ub=mat,b_ub=np.r_[rhs,-g,g],bounds=[(0,1)]*n+[(0,None)],method='highs')
 if not rr.success or rr.fun<1e-8:return None,rr.status,rr.fun if rr.success else None
 mu=-rr.ineqlin.marginals;wf=(mu[R:R+4]-mu[R+4:R+8])@D
 # Exact dual: min_{0<=z<=1} w*(base+Wz)+lambda*(Az-rhs)>0.
 for scale in [10**6,10**8,10**10,10**12,10**14]:
  w=[int(round(x*scale)) for x in wf];lam=[max(0,int(round(x*scale))) for x in mu[:R]]
  if not any(w):continue
  gap=check(n,b,W,rows,rhs,w,[(i,v) for i,v in enumerate(lam) if v])
  if gap>0:return {'delmask':delmask,'mode':mode,'w':w,'lambda':[(i,v) for i,v in enumerate(lam) if v],'gap':gap},rr.status,rr.fun
 return None,rr.status,rr.fun

def check(n,b,W,rows,rhs,w,lam):
 coeff=[sum(w[k]*v[k] for k in range(4)) for v in W];g=sum(w[k]*b[k] for k in range(4))
 for i,v in lam:
  assert 0<=i<len(rows) and v>=0;g-=v*rhs[i]
  for j,a in rows[i].items():coeff[j]+=v*a
 return g+sum(min(0,v) for v in coeff)
# Complete replay: compile adjacent C++ source, run all 17550 bases, generate
# exact integer dual certificates for residual bases, and use exact joins as fallback.
def replay(work):
 import pathlib,subprocess,re
 from concurrent.futures import ThreadPoolExecutor
 work=pathlib.Path(work);work.mkdir(parents=True,exist_ok=True)
 src=pathlib.Path(__file__).with_suffix('.cpp');exe=work/'golden_three_full'
 subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
 def run(lo,hi,pre):
  args=[str(exe),str(lo),str(hi)]+(['pre'] if pre else [])
  z=subprocess.run(args,check=True,capture_output=True,text=True).stdout
  lines=z.splitlines();last=lines[-1];assert last.startswith('PREFILTER PASS ' if pre else 'EXHAUST PASS '),last
  counts={k:int(v) for k,v in re.findall(r'(\w+)=(\d+)',last)}
  assert counts['bases']==hi-lo and counts['exact']==0
  return lines,counts
 ranges=[(0,4388),(4388,8775),(8775,13163),(13163,17550)]
 with ThreadPoolExecutor(max_workers=4) as pool:
  out=list(pool.map(lambda p:run(*p,True),ranges))
 bases=[sum(1<<j for j in c) for c in itertools.combinations(range(27),4)];assert len(bases)==17550
 survivors={};counts=defaultdict(int)
 for (lo,hi),(lines,ct) in zip(ranges,out):
  for k,v in ct.items():counts[k]+=v
  ss=[l.split() for l in lines if l.startswith('SURVIVE ')]
  assert len(ss)+ct['clique_cut']+ct['closure_cut']+ct['global_cut']==hi-lo
  for _,i,d,r,m,a in ss:
   i,d,r,m,a=map(int,(i,d,r,m,a));assert lo<=i<hi and d==bases[i] and i not in survivors and a>0 and r+m==23
   survivors[i]=d
 print('PREFILTER EXACT',dict(counts),'survivors',len(survivors),flush=True)
 certfile=work/'dual-certs.jsonl';ncert=nj=0
 with open(certfile,'w') as f:
  for i,d in sorted(survivors.items()):
   cert,_,_=solve(d,0)
   if cert is None:cert,_,_=solve(d,1)
   if cert is not None:
    n,b,W,rows,rhs=model(d,cert['mode']);gap=check(n,b,W,rows,rhs,cert['w'],cert['lambda']);assert gap==cert['gap'] and gap>0
    print(json.dumps(cert,separators=(',',':')),file=f,flush=True);ncert+=1
   else:
    _,ct=run(i,i+1,False);assert ct['exact']==0;nj+=1;print('EXACT JOIN',i,d,ct,flush=True)
 print('COMPLETE EXACT PASS',17550,'dual certificates',ncert,'exact join bases',nj,flush=True)
if __name__=='__main__':
 if len(sys.argv)>1 and sys.argv[1]=='verify':
  ct=0;seen=set()
  for l in open(sys.argv[2]):
   o=json.loads(l);d=o['delmask'];assert d not in seen;seen.add(d);n,b,W,rows,rhs=model(d,o['mode']);gap=check(n,b,W,rows,rhs,o['w'],o['lambda']);assert gap==o['gap'] and gap>0;ct+=1
  print('EXACT VERIFIED',ct)
 else:replay(sys.argv[1] if len(sys.argv)>1 else '/tmp/golden-three-agent92')
