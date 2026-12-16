#!/usr/bin/env python3
"""All endpoint assignments and the distinguished unsaturated leaf in one CNF."""
from oddstar_twopath_agent62 import patterns,label
from oddstar_tight3_agent62 import CNF
from itertools import combinations

def make(q,g,same,pat):
 n=q+5*g;h=n;b=q;w=q+1 if same else q+5;holes=(b,w);L=range(n);V=range(n+1);Good=[i for i in L if i not in holes];ps,cs=pat;C=CNF()
 U=lambda i:C.v('unsat',i);N=lambda i,j:C.v('edge',*sorted((i,j)));F=lambda i,j,k:C.v('hit',*sorted((i,j)),k);R=lambda i,j:C.v('res',i,j);G=lambda i,j,k:C.v('group',i,*sorted((j,k)));M=lambda m,i:C.v('mark',m,i)
 pool={j:[i for i in range(n) if label(i,q)==j and i not in holes] for j in range(-1,g)}
 pp=[tuple(pool[j].pop(0) for j in p) for p in ps];cs=[tuple(pool[j].pop(0) for j in cy) for cy in cs];assert not any(pool.values())
 E={tuple(sorted((i,j))) for p in pp for i,j in zip(p,p[1:])}
 for cy in cs:E.update(tuple(sorted((i,j))) for i,j in zip(cy,cy[1:]+cy[:1]))
 ends=[p[0] for p in pp]+[p[-1] for p in pp];e=set(ends)
 # Each source hole has exactly two distinct endpoints; the slots are exactly covered.
 for m in holes:
  C.add(U(m));C.add(R(m,h));xs=[M(m,i) for i in sorted(e)]
  C.atmost(xs,2,key=('mmax',m));C.atmost([-i for i in xs],len(xs)-2,key=('mmin',m))
  for i in sorted(e):C.add(-M(m,i),R(m,i));C.add(-M(m,i),F(m,i,h));C.add(-M(m,i),-U(i))
  for i,j in combinations(sorted(e),2):
   x,y=label(i,q),label(j,q)
   if x==y==label(m,q) or (x>=0 and y>=0 and x!=y and tuple(sorted((i,j))) not in E):C.add(-M(m,i),-M(m,j))
   if tuple(sorted((i,j))) not in E:C.add(-M(m,i),-M(m,j),F(h,i,j),F(h,j,i))
 for i in sorted(e):
  C.add(M(b,i),M(w,i));C.add(M(b,i),-M(w,i)) if ends.count(i)==2 else C.add(-M(b,i),-M(w,i))
  if ends.count(i)==2:C.add(M(w,i))
 C.add(U(h))
 if q==4:
  C.add(*(U(i) for i in range(q)));C.atmost([U(i) for i in range(q)],1,key=('hubunsat',))
 for i in L:
  C.add(N(h,i));C.add(R(h,i) if i<q else -R(h,i))
  if i in Good:C.add(-R(i,h))
  if i<q and q!=4:C.add(-U(i))
  for m in holes:
   if i!=m:C.add(-R(m,i),-U(i))
 for i,j in combinations(L,2):
  samegrp=i>=q and j>=q and label(i,q)==label(j,q)
  C.add(G(h,i,j) if samegrp else -G(h,i,j));f=F(h,i,j);r=F(h,j,i)
  if samegrp:C.add(f,r);C.add(-f,-r)
  elif i<q and j<q:
   if q==4:C.add(f,r)
  else:
   if i>=q:C.add(-f)
   if j>=q:C.add(-r)
 if q==4:
  for z in range(q):
   ins=[F(h,i,z) for i in range(q) if i!=z];C.atmost(ins,2,guard=(U(z),),key=('zmax',z));C.atmost([-i for i in ins],1,guard=(U(z),),key=('zmin',z))
 else:
  for Q in combinations(range(q),3):C.add(*(F(h,i,j) for i in Q for j in Q if i!=j))
  for j in range(q):C.add(*(F(h,i,j) for i in range(q) if i!=j))
  xs=[F(h,i,j) for i in range(q) for j in range(q) if i!=j];C.atmost([-i for i in xs],len(xs)-12,key=('internal',))
  for Q in combinations(range(q),5):
   xs=[]
   for i,j in combinations(Q,2):
    x=C.v('nonconf',i,j);C.iffand(x,[-F(h,i,j),-F(h,j,i)]);xs.append(x)
   C.add(*xs)
 for i in range(q):
  for j in range(q,n):C.add(-F(h,i,j),-U(j))
 for i,j in E:C.add(N(i,j));C.add(F(i,j,h));C.add(-F(h,i,j));C.add(-F(h,j,i))
 for i in Good:
  for j in L:
   if j==i:continue
   f=F(h,i,j);gg=G(i,h,j)
   if tuple(sorted((i,j))) in E:C.add(gg);C.add(-f)
   elif j in holes and i in e:
    m=M(j,i);C.add(-m,gg);C.add(-m,-f);C.add(-gg,f,m);C.add(-f,gg)
   else:C.add(-gg,f);C.add(gg,-f)
 for seq,cyc in [(p,False) for p in pp]+[(s,True) for s in cs]:
  ss=seq+seq[:2] if cyc else seq
  for i,j,k in zip(ss,ss[1:],ss[2:]):
   f,r=F(h,i,k),F(h,k,i);C.add(f,r);C.add(-f,-r);C.add(-f,F(i,j,k));C.add(-r,F(k,j,i))
 for i in L:
  for j in L:
   if j==i:continue
   if i in holes and j in e:C.add(-R(i,j),-F(i,j,h),M(i,j))
   else:C.add(-R(i,j),-F(i,j,h))
 for m in holes:
  fourth=[]
  for y in L:
   if y in holes or label(y,q)!=label(m,q):continue
   x=C.v('fourth',m,y);C.iffand(x,[R(m,y),F(h,m,y)]);fourth.append(x)
   if y in e:C.add(-x,-M(m,y))
  C.add(*fourth)
 for i,j in combinations(V,2):
  xs=[F(i,j,k) for k in V if k not in (i,j)];C.atmost(xs,2,key=('image',i,j))
  for x in xs:C.add(-x,N(i,j))
 for i in L:
  O=[j for j in V if j!=i]
  for j in O:C.add(-R(i,j),N(i,j));C.add(-R(i,j),U(i))
  if i in holes:C.atmost([R(i,j) for j in O],4,key=('q',i))
  for j,k in combinations(O,2):
   gg=G(i,j,k);f=F(i,j,k);r=F(i,k,j)
   C.add(-gg,N(i,j));C.add(-gg,N(i,k));C.add(-gg,-R(i,j));C.add(-gg,-R(i,k));C.add(-gg,f,r);C.add(-gg,-f,-r);C.add(-f,R(i,j),gg);C.add(-r,R(i,k),gg)
   if i in holes:C.add(-R(i,j),-R(i,k),f,r)
  for j,k,l in combinations(O,3):
   x,y,t=G(i,j,k),G(i,j,l),G(i,k,l);C.add(-x,-y,t);C.add(-x,-t,y);C.add(-y,-t,x)
  for j in O:C.atmost([G(i,j,k) for k in O if k!=j],4,key=('groupsize',i,j))
  if i in holes:
   cross=[]
   for k in O:
    for j in O:
     if j==k:continue
     x=C.v('cross',i,k,j);C.iffand(x,[R(i,k),F(i,k,j),-R(i,j)]);cross.append(x)
     if j!=h:C.add(-R(i,k),-F(i,k,j),-U(j))
   C.atmost(cross,2,key=('crosscap',i))
 return C

def tasks(q):
 for g in ((2,4,6) if q==4 else (1,3,5,7)):
  for same in (True,False):
   if not same and g<2:continue
   for i,p in enumerate(patterns(q,g,same)):yield q,g,same,i,p

if __name__=='__main__':
 import argparse,subprocess,tempfile,time,hashlib,os
 from concurrent.futures import ProcessPoolExecutor
 from pathlib import Path
 from collections import Counter
 p=argparse.ArgumentParser();p.add_argument('q',type=int);p.add_argument('--solver',default='cadical');p.add_argument('--checker');p.add_argument('--workers',type=int,default=3);p.add_argument('--g',type=int);a=p.parse_args()
 def run(t):
  q,g,same,i,pat=t;C=make(q,g,same,pat);name=f'{q}_{g}_{int(same)}_{i}';start=time.time()
  with tempfile.TemporaryDirectory() as d:
   f=Path(d)/'a.cnf';pr=Path(d)/'a.lrat';C.write(f)
   cmd=[a.solver,'--quiet']+(['--lrat',str(f),str(pr)] if a.checker else [str(f)])
   s=subprocess.run(cmd,capture_output=True,text=True,timeout=120)
   msg=''
   if s.returncode==20 and a.checker:
    ck=subprocess.run([a.checker,str(f),str(pr)],capture_output=True,text=True);assert ck.returncode==0 and 'LRAT=true' in ck.stdout,(name,ck.stdout,ck.stderr);msg=ck.stdout.strip()
   if s.returncode!=20:
    Path('/tmp/twopath_'+name+'.cnf').write_bytes(f.read_bytes());Path('/tmp/twopath_'+name+'.out').write_text(s.stdout+'\n'+s.stderr);msg=str(pat)
   print(name,s.returncode,round(time.time()-start,2),len(C.names),len(C.cl),msg,flush=True)
   return s.returncode
 ts=(t for t in tasks(a.q) if a.g is None or t[1]==a.g)
 with ProcessPoolExecutor(max_workers=a.workers) as E:r=list(E.map(run,ts,chunksize=1))
 print('SUMMARY',len(r),Counter(r),flush=True)
