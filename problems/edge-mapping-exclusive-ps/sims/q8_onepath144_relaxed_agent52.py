#!/usr/bin/env python3
"""A52 bridge audit: replay the six one-path CNFs after removing the extra-label
reverse-Q profile constraint, while retaining every other clause. A SAT model
must be checked against the exact a+b hole partition before being interpreted."""
from cycle6_projection144 import CNF
from itertools import combinations, product
from collections import Counter
from pathlib import Path
import subprocess, argparse, hashlib, json, importlib.util

def words(a,b,m):
 g=8-b
 for hs in product(range(a+1),repeat=m):
  if sum(hs)!=a or tuple(sorted(hs))!=hs:continue
  cap=[g]+[5-h for h in hs];n=sum(cap)
  for k in range(n-1):
   for l,r in product(range(2),repeat=2):
    if l+r>2-a-b or l and k==0 or r and k==n-2:continue
    def dfs(w,remain,X):
     j=len(w)
     if j==n:
      H=bool(k>0 and k<n-2)
      if H and w[k] and w[k+1]:return
      hx=int(H and ((w[k]==0)+(w[k+1]==0)==1))
      if X+hx>4:return
      yield tuple(w),k,l,r,X,hx,hs
      return
     for x,c in enumerate(remain):
      if c==0 or w and x and w[-1]==x:continue
      z=X
      if j>=2:
       j0=j-2;src,dst=(w[-2],x) if j0<k else (x,w[-2]);an=(j0==0 and l) or (j0==n-3 and r)
       if an:
        if src==dst and src!=0:continue
       elif src!=dst:
        if src!=0 or dst==0:continue
        z+=1
        if z>4:continue
      rem=remain[:];rem[x]-=1
      yield from dfs(w+[x],rem,z)
    yield from dfs([],cap,0)

def build(a,b,m,other_res=False,extra=6):
 c=CNF();T=c.T;Z=-T;y=8;N=9+5*m+extra;V=range(N);R=range(8);nr=[i for i in V if i!=y];W=list(words(a,b,m))
 if not W:c.add();return c,0
 def E(i,j):return Z if i==j else T if (i==y and j<9+5*m) or (j==y and i<9+5*m) else c.var(('E',*sorted((i,j))))
 def F(i,j,k):return Z if len({i,j,k})<3 else c.var(('F',*sorted((i,j)),k))
 def D(i):return T if i==y else c.var(('D',i))
 def Q(i,j):return Z if i==j or i==y and j<8 else E(i,j) if i==y else c.var(('Q',i,j))
 def G(i,j,k):return Z if len({i,j,k})<3 else c.var(('G',i,*sorted((j,k))))
 def And(*xs):
  z=c.var(('and',*sorted(xs)))
  for x in xs:c.add(-z,x)
  c.add(z,*[-x for x in xs]);return z
 def Res(i,j):return And(E(i,j),-Q(i,j))
 def cardmax(xs,k):
  if k>=len(xs):return
  if k<0:c.add();return
  prev=[T]+[Z]*(k+1)
  for x in xs:
   new=[T]
   for j in range(1,k+2):new.append(-And(-prev[j],-And(x,prev[j-1])))
   prev=new
  c.add(-prev[-1])
 cardmax([D(i) for i in nr],2)
 for i in nr:c.add(*[D(j) for j in nr if j!=i])
 for i,j in combinations(V,2):
  e=E(i,j);c.add(-Q(i,j),e);c.add(-Q(j,i),e)
  c.add(D(i),-e,Q(i,j));c.add(D(j),-e,Q(j,i))
  fs=[F(i,j,k) for k in V if k not in (i,j)];c.max(fs,2)
  for f in fs:c.add(-f,e)
 for i in V:
  vs=[j for j in V if j!=i]
  for j,k in combinations(vs,2):
   g=G(i,j,k);f=F(i,j,k);h=F(i,k,j)
   c.add(-g,Q(i,j));c.add(-g,Q(i,k));c.add(-g,f,h);c.add(-g,-f,-h)
   c.add(-Q(i,j),-f,g);c.add(-Q(i,k),-h,g)
  for j,k,z0 in combinations(vs,3):
   x,z,w=G(i,j,k),G(i,j,z0),G(i,k,z0);c.add(-x,-z,w);c.add(-x,-w,z);c.add(-z,-w,x)
  for j in vs:
   ks=[k for k in vs if k!=j]
   cardmax([G(i,j,k) for k in ks],4)
   cardmax([And(G(i,j,k),F(i,k,j)) for k in ks],2)
 for i in R:
  fs=[F(y,i,j) for j in V if j not in (i,y)]
  for j in range(len(fs)):c.add(*[f for k,f in enumerate(fs) if k!=j])
 cardmax([F(y,i,j) for i in R for j in range(9,N)],4)
 for j in range(m):
  g=range(9+5*j,14+5*j)
  for i,k in combinations(g,2):c.add(G(y,i,k))
 for i in V if other_res else (y,):
  vs=[j for j in V if j!=i];rr={j:Res(i,j) for j in vs};C={}
  for j,k in combinations(vs,2):
   z=C[j,k]=c.var(('conflict',i,j,k));x=F(i,j,k);w=F(i,k,j);c.add(-x,z);c.add(-w,z);c.add(-z,x,w)
  vs=list(R) if i==y else vs
  for ar in combinations(vs,3):c.add(*[-rr[j] for j in ar],*[C[j,k] for j,k in combinations(ar,2)])
  for ar in combinations(vs,5):c.add(*[-rr[j] for j in ar],*[-C[j,k] for j,k in combinations(ar,2)])
  cardmax([rr[j] for j in vs],8)
 # A128 tag (source, residual_leaf, recipient) is indexed here as
 # tags[residual_leaf][source]; Q(i,j) means j is regular at i.
 tags={i:{j:And(F(i,j,y),Q(i,j),-Q(j,i)) for j in nr if j!=i} for i in nr}
 # Deliberately relax the extra-label reverse-Q profile constraint. In the
 # original proof, any extra deficient site with E(i,y) and not Q(i,y) would
 # be an additional asymmetric hole or mutual residual, already counted in
 # a+b and represented among the bad labels. A SAT model here may violate
 # that exact profile partition and is not automatically a host counterexample.
 sel=[]
 for wi,rec in enumerate(W):
  w,k,l,r,X,hx,hs=rec;n=len(w);s=c.var(('sel',wi));sel.append(s)
  count=Counter();P=[]
  for lab in w:
   P.append(count[lab] if lab==0 else 9+5*(lab-1)+count[lab]);count[lab]+=1
  assert len(set(P))==n
  bad=set(range(8-b,8))
  for j,h in enumerate(hs):bad.update(range(14+5*j-h,14+5*j))
  assert len(bad)==a+b and not set(P)&bad
  def add(*xs):c.add(-s,*xs)
  for i in P:add(Q(i,y))
  for i in bad:add(-Q(i,y));add(D(i))
  for i in nr:
   tt=list(tags[i].values())
   if i in (P[0],P[-1]):
    add(*tt)
    for t,u in combinations(tt,2):add(-t,-u)
   else:
    for t in tt:add(-t)
  for j in range(n-1):
   i,u=P[j:j+2];add(Q(i,u));add(Q(u,i));add(F(i,u,y));add(-F(y,i,u));add(-F(y,u,i))
  for j in range(n-2):
   p,q,rr=P[j:j+3];src,tgt,mid=(p,rr,q) if j<k else (rr,p,q);an=(j==0 and l) or (j==n-3 and r)
   add(F(src,mid,tgt));add(-F(y,tgt,src))
   if an:
    add(-F(y,src,tgt));add(D(tgt));add(tags[src][tgt])
   else:add(F(y,src,tgt))
  for ep,neighbor,outward,anom in [(P[0],P[1],k>0,l),(P[-1],P[-2],k<n-2,r)]:
   if outward and not anom:
    for j,t in tags[ep].items():add(-t,F(ep,j,neighbor))
   if outward and anom:
    for j,t in tags[ep].items():
     zs=[And(F(ep,j,z),F(y,ep,z)) for z in V if z not in (ep,j,y)]
     add(-t,*zs)
  if k>0 and k<n-2:
   i,u=P[k:k+2];zs=[]
   for z in V:
    if z in (i,u,y):continue
    zz=And(F(i,u,z),F(y,i,z),F(y,u,z));zs.append(zz)
   add(*zs)
 c.add(*sel)
 return c,len(W)

EXPECTED={
 (0,0):(278,'668756a983b16843adab1820ad08d16e29ecff242775aa1c46fe9fc06d115fa0'),
 (1,0):(180,'d1c65be6e66da40c9d523c5925d6e947a0a58d31a4e31b7c21650668f58cdc49'),
 (2,0):(40,'c045e1677c4ae02c5056418cf157bbd4e90ad74b77e3b9fe71db48e8e899265b'),
 (0,1):(140,'b4798bc10a40e0aff526ccf16dba56640d26a525a7e251fb9303b07bbe508ebb'),
 (1,1):(38,'9ae30690047671a0c0e505dabb68ac50248c3e4e0a3d25eedac4d770950e564a'),
 (0,2):(28,'99ccb3bdfa05ade4889e645a74c6c3b2249e63b2f580fd8b635469fd456c69f4'),
}
assert "c.eq(Q(i,y),E(i,y))" not in inspect.getsource(build), "relaxation failed: extra-label equality remains"

def main():
 a=argparse.ArgumentParser()
 a.add_argument('--checker',required=True);a.add_argument('--cadical',default='cadical')
 a.add_argument('--root',default='q8-onepath-144-out');a.add_argument('--ledger',type=Path,required=True)
 a=a.parse_args();root=Path(a.root);root.mkdir(exist_ok=True,parents=True);rows=[]
 for (aa,b),(count,expected) in EXPECTED.items():
  c,n=build(aa,b,1);assert n==count
  stem=root/('%d%d1'%(aa,b));cnf=stem.with_suffix('.cnf');lrat=stem.with_suffix('.lrat');cnf.write_bytes(c.dimacs())
  sha=hashlib.sha256(cnf.read_bytes()).hexdigest();print('CNF',aa,b,sha,flush=True)
  p=subprocess.run([a.cadical,'--quiet','--lrat','--no-binary','-t','120',str(cnf),str(lrat)],capture_output=True,text=True)
  if p.returncode==10:
   (root/('%d%d1.model'%(aa,b))).write_text(p.stdout+'\n'+p.stderr)
   status='SAT-projection';checker='not applicable';lrat_sha=None
   print('SAT projected assignment',aa,b,flush=True)
  elif p.returncode==20:
   q=subprocess.run([a.checker,str(cnf),str(lrat)],capture_output=True,text=True)
   assert q.returncode==0,(q.stdout,q.stderr)
   status='UNSAT';checker=q.stdout.strip();lrat_sha=hashlib.sha256(lrat.read_bytes()).hexdigest()
   print('UNSAT strict LRAT',aa,b,n,checker,flush=True)
  else:
   raise RuntimeError((aa,b,p.returncode,p.stdout,p.stderr))
  rows.append(dict(a=aa,b=b,words=n,cnf_sha256=sha,lrat_sha256=lrat_sha,status=status,checker=checker))
 (root/'manifest.json').write_text(json.dumps(rows,indent=2)+'\n')
 spec=importlib.util.spec_from_file_location('ledger',a.ledger);mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
 data=mod.allcases((3,));assert len(data)==54 and sum(map(len,data.values()))==589
 keep={':'.join(map(str,k)):[r for r in v if all(p>=1+o for p,o in zip(r[1],r[0]))] for k,v in data.items()}
 keep={k:v for k,v in keep.items() if v}
 assert len(keep)==9 and sum(map(len,keep.values()))==15
 (root/'ledger-reduced.json').write_text(json.dumps(keep,indent=2)+'\n')
 print('PASS 589 rows / 54 keys -> 15 rows / 9 keys',flush=True)
if __name__=='__main__':main()
