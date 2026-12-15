#!/usr/bin/env python3
"""Necessary q12 pathless projections with up to 3 deficient residual leaves.
Shape=(bad residual leaves, pure cycle lengths, number of mixed 10-cycles).
All regular neighbors at y are good and each mixed orbit has length five.
Only 13 vertices are represented, not all image endpoints.
"""
from closed12_onepath90 import CNF
from itertools import combinations
from pathlib import Path
import argparse, hashlib, json, subprocess
SHAPES=((0,(7,),1),(1,(11,),0),(1,(6,),1),(2,(10,),0),(2,(),2),(3,(9,),0))

def build(shape,level=1):
 m,pure,mix=shape;N=12;y=N;R=tuple(range(N));V=R+(y,);bad=tuple(range(m));good=tuple(range(m,N));q=CNF();T=q.T;Z=-T
 assert m+sum(pure)+5*mix==12
 succ={};off=m
 for l in pure:
  assert l>=6
  for i in range(l):succ[off+i]=off+(i+1)%l
  off+=l
 prev={v:u for u,v in succ.items()};red={i:succ[succ[i]] for i in succ}
 mixed=[]
 for b in range(mix):
  U=tuple(range(off+5*b,off+5*(b+1)));mixed.append(U)
  for i,j in enumerate(U):red[j]=U[(i+1)%5]
 assert set(red)==set(good)
 D={i:q.v(('D',i)) for i in R};q.max(list(D.values()),3)
 for i in bad:q.add(D[i])
 def E(i,j):return Z if i==j else T if y in (i,j) else q.v(('E',*sorted((i,j))))
 def Q(i,j):
  if i==j or i==y:return Z
  if j==y:return Z if i in bad else T
  return q.v(('Q',i,j))
 def F(i,j,k):return Z if len({i,j,k})<3 else q.v(('F',*sorted((i,j)),k))
 def G(i,j,k):return Z if len({i,j,k})<3 or i==y else q.v(('G',i,*sorted((j,k))))
 def Res(i,j):return q.conj(E(i,j),-Q(i,j))
 for i,j in combinations(V,2):
  e=E(i,j);a,b=Q(i,j),Q(j,i);q.add(-a,e);q.add(-b,e)
  if i!=y:q.add(-e,a,D[i])
  if j!=y:q.add(-e,b,D[j])
  fs=[F(i,j,k) for k in V if k not in (i,j)];q.max(fs,2)
  for f in fs:q.add(-f,e)
 # Regular five-groups and unit clique residual rows. A unit's other
 # residual leaves or image endpoints need not lie in the projection.
 for i in R:
  vs=tuple(j for j in V if j!=i)
  q.max([Res(i,j) for j in vs],4)
  for j,k in combinations(vs,2):
   g=G(i,j,k);f=F(i,j,k);h=F(i,k,j)
   q.add(-g,Q(i,j));q.add(-g,Q(i,k));q.add(-g,f,h);q.add(-g,-f,-h)
   q.add(-Q(i,j),-f,g);q.add(-Q(i,k),-h,g)
   q.add(-Res(i,j),-Res(i,k),f,h)
  for j,k,l in combinations(vs,3):
   a,b,c=G(i,j,k),G(i,j,l),G(i,k,l);q.add(-a,-b,c);q.add(-a,-c,b);q.add(-b,-c,a)
  for j in vs:
   others=tuple(k for k in vs if k!=j);gs=[G(i,j,k) for k in others];inc=[q.conj(G(i,j,k),F(i,k,j)) for k in others];out=[F(i,j,k) for k in others]
   q.max(gs,4);q.max(inc,2);gt=q.thresholds(gs,4);it=q.thresholds(inc,2);ot=q.thresholds(out,2)
   for k in (3,4):q.add(-gt[k],it[k-2]);q.add(-gt[k],ot[k-2])
  if level>=1:
   ext=[q.conj(Res(i,j),-Res(i,k),F(i,j,k)) for j in vs for k in vs if j!=k]
   rec=[q.conj(Res(i,j),Res(i,k),F(i,j,k),F(i,k,j)) for j,k in combinations(vs,2)]
   q.max(ext+rec,2)
 # Full pure cycles: compulsory normal form, but z_i may be hidden.
 for i in succ:
  s,p,r=succ[i],prev[i],red[i];q.add(F(y,i,r));q.add(F(i,s,y));q.add(F(i,s,r));q.add(F(i,r,p))
  for j in (s,p,prev[p]):q.add(-F(y,i,j))
  for j in R:
   if j==i:continue
   if j in (p,s,r):q.add(G(i,y,j))
   else:q.eq(G(i,y,j),F(y,i,j))
  for j in R:
   if j in (i,r,p):continue
   x=F(y,i,j);q.eq(F(i,r,j),x);q.add(-x,F(i,j,p));q.add(-x,F(i,j,s))
 # Full mixed 10-cycles: residual 5-orbit, both regular paired neighbors
 # outside the row. The second image z_i may be visible or hidden.
 for U in mixed:
  for t,i in enumerate(U):
   r=red[i];p=U[(t-1)%5];q.add(F(y,i,r));q.add(-F(y,i,p))
   for j in R:
    if i==j:continue
    q.eq(G(i,y,j),F(y,i,j))
    if j==r:continue
    x=F(y,i,j);q.eq(F(i,r,j),x)
    for k in V:
     if k not in (i,j):q.add(-x,-F(i,j,k))
 # No actual tags at y. A non-paired image hit at y must be mutual;
 # regular/nonregular mixed sources would be an actual tag.
 for i,j in combinations(R,2):
  if succ.get(i)==j or succ.get(j)==i:q.add(F(i,j,y));q.add(Q(i,j));q.add(Q(j,i))
  else:q.add(-F(i,j,y),-Q(i,j));q.add(-F(i,j,y),-Q(j,i))
 # A good leaf uses a compulsory internal red image, so four independent
 # good leaves cannot hit enough (>=5) distinct regular vertices to block
 # a regular five-group. All independent four have <=3 internal images.
 for U in combinations(R,4):
  if any(red.get(i)==j or red.get(j)==i for i,j in combinations(U,2)):continue
  conflicts=[F(y,i,j) for i in U for j in U if i!=j]
  if all(i in good for i in U):q.add(*conflicts)
  elif level>=1:
   ind=q.conj(*[-f for f in conflicts]);internal=[F(y,i,j) for i in U for j in R if i!=j]
   q.max(internal,3,ind)
 for U in combinations(R,5):
  q.add(*[-q.disj(F(y,i,j),F(y,j,i)) for i,j in combinations(U,2)])
  q.add(*[F(y,i,j) for i in U for j in U if i!=j])
 if level>=1:
  # At most six total external or reciprocal slots at q12,h=3.
  # Thus at least 18 distinct residual conflicts.
  q.min([q.disj(F(y,i,j),F(y,j,i)) for i,j in combinations(R,2)],18)
  # Every mutual bad leaf at y must have a second mutual source, because
  # its actual internal membership at the unit center has zero tags.
  # That other source may be outside the row; only impose it if all three
  # possible other deficient sites are represented (D-count=3).
  allsites=q.thresholds(list(D.values()),3)[3]
  for i in bad:
   q.add(-allsites,*[q.conj(Res(i,j),Res(j,i),F(i,j,y)) for j in R if j!=i])
 return q

def run(i,root,cadical,checker,limit,level):
 shape=SHAPES[i];q=build(shape,level);data=q.dimacs();root=Path(root);root.mkdir(parents=True,exist_ok=True);p=root/f'pathless-{i}-l{level}.cnf';p.write_bytes(data);proof=p.with_suffix('.lrat')
 rec=dict(index=i,shape=shape,level=level,vars=len(q.ids),clauses=len(q.cs),cnf_sha256=hashlib.sha256(data).hexdigest());print('BUILT',json.dumps(rec),flush=True)
 args=[cadical,'-q',str(p)] if not checker else [cadical,'-q','--lrat','--no-binary',str(p),str(proof)]
 try:r=subprocess.run(args,capture_output=True,text=True,timeout=limit)
 except subprocess.TimeoutExpired:rec['status']='TIMEOUT';return rec
 if r.returncode==20:
  rec['status']='UNSAT'
  if checker:
   ck=subprocess.run([checker,str(p),str(proof)],capture_output=True,text=True,timeout=limit)
   if ck.returncode or 'PASS Lean Std.LRAT' not in ck.stdout:raise RuntimeError(ck.stdout+ck.stderr)
   rec.update(status='LEAN_UNSAT',check=ck.stdout.strip(),lrat_sha256=hashlib.sha256(proof.read_bytes()).hexdigest())
 elif r.returncode==10:
  rec['status']='SAT_RELAXATION';vals={int(t) for l in r.stdout.splitlines() if l.startswith('v ') for t in l[2:].split() if int(t)>0};p.with_suffix('.model.json').write_text(json.dumps([k for k,x in q.ids.items() if x in vals],indent=2))
 else:rec.update(status='ERROR',code=r.returncode,output=r.stdout[-500:]+r.stderr[-500:])
 return rec

def main():
 p=argparse.ArgumentParser();p.add_argument('--index',type=int,choices=range(6),required=True);p.add_argument('--root',required=True);p.add_argument('--cadical',default='cadical');p.add_argument('--checker');p.add_argument('--limit',type=int,default=300);p.add_argument('--level',type=int,choices=(0,1),default=1);a=p.parse_args();r=run(a.index,a.root,a.cadical,a.checker,a.limit,a.level);print(json.dumps(r,sort_keys=True),flush=True);Path(a.root,'manifest.json').write_text(json.dumps(r,indent=2)+'\n')
 if a.checker and r['status']!='LEAN_UNSAT':raise SystemExit(1)
if __name__=='__main__':main()
