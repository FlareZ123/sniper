#!/usr/bin/env python3
"""Necessary 12-label projection of a mixed eleven-vertex path at y.
R0 A0 R1 A1 ... A4 R5, all five A outside actual support.
All R are good; at most two are deficient (third unit is mutual with y).
The two endpoint actual tags may come from units outside these labels.
"""
from q12_cnf90 import CNF
from itertools import combinations
from pathlib import Path
import argparse,hashlib,json,subprocess

def build(level=1):
 q=CNF();T=q.T;Z=-T;y=11;R=tuple(range(6));A=tuple(range(6,11));V=R+A+(y,);D={i:q.v(('D',i)) for i in R};q.max(list(D.values()),2)
 P=tuple(z for j in range(5) for z in (R[j],A[j]))+(R[-1],);paired={frozenset((i,j)) for i,j in zip(P,P[1:])}
 def E(i,j):return Z if i==j else T if y in (i,j) else q.v(('E',*sorted((i,j))))
 def F(i,j,k):return Z if len({i,j,k})<3 else q.v(('F',*sorted((i,j)),k))
 def Q(i,j):
  if i==j:return Z
  if i==y:return T if j in A else Z
  if j==y:return T
  if i in A or j in A:return E(i,j)
  return q.v(('Q',i,j))
 def G(i,j,k):return Z if len({i,j,k})<3 else q.v(('G',i,*sorted((j,k))))
 def Res(i,j):return q.conj(E(i,j),-Q(i,j))
 def Tag(i,a,v):return q.conj(Res(i,a),Q(a,i),F(i,a,v)) if len({i,a,v})==3 else Z
 def Pa(v,a,b):return q.conj(F(a,b,v),Q(a,v),Q(b,v),Q(a,b),Q(b,a),E(v,a),E(v,b)) if len({v,a,b})==3 else Z
 for i,j in combinations(V,2):
  e=E(i,j);q.add(-Q(i,j),e);q.add(-Q(j,i),e)
  if i in R:q.add(-e,D[i],Q(i,j))
  if j in R:q.add(-e,D[j],Q(j,i))
  fs=[F(i,j,k) for k in V if k not in (i,j)];q.max(fs,2)
  for f in fs:q.add(-f,e)
 for i in V:
  vs=tuple(j for j in V if j!=i)
  for j,k in combinations(vs,2):
   g=G(i,j,k);f,h=F(i,j,k),F(i,k,j);q.add(-g,Q(i,j));q.add(-g,Q(i,k));q.add(-g,f,h);q.add(-g,-f,-h);q.add(-Q(i,j),-f,g);q.add(-Q(i,k),-h,g)
   if i in R:q.add(-Res(i,j),-Res(i,k),f,h)
  for j,k,a in combinations(vs,3):
   x,z,w=G(i,j,k),G(i,j,a),G(i,k,a);q.add(-x,-z,w);q.add(-x,-w,z);q.add(-z,-w,x)
  for j in vs:
   oth=tuple(k for k in vs if k!=j);gs=[G(i,j,k) for k in oth];ins=[q.conj(G(i,j,k),F(i,k,j)) for k in oth];outs=[F(i,j,k) for k in oth];q.max(gs,4);q.max(ins,2);gt=q.thresholds(gs,4);it=q.thresholds(ins,2);ot=q.thresholds(outs,2)
   for a in (3,4):q.add(-gt[a],it[a-2]);q.add(-gt[a],ot[a-2])
 # Actual y-group and image restrictions on the full regular five.
 for a in A:
  q.exact([F(y,a,b) for b in A if b!=a],2)
  for r in R:q.add(-F(y,a,r));q.add(-F(y,r,a))
 for a,b in combinations(A,2):q.add(G(y,a,b))
 for i,j in combinations(R+A,2):q.add(Pa(y,i,j) if frozenset((i,j)) in paired else -Pa(y,i,j))
 for i in R+A:
  ts=[Tag(j,i,y) for j in R+A if j!=i]
  if i in (P[0],P[-1]):q.max(ts,1)
  else:q.exact(ts,0)
  for j in R+A:
   if i==j:continue
   extra=T if frozenset((i,j)) in paired else Tag(j,i,y)
   q.eq(G(i,y,j),q.disj(F(y,i,j),extra))
 # Exact step-two direction, ordinary or anomaly, on the full path.
 dirs=[]
 for a,b,c in zip(P,P[1:],P[2:]):
  f=F(a,b,c);h=F(c,b,a);dirs.append(f);q.add(f,h);q.add(-f,-h)
  for x,z,flag in ((a,c,f),(c,a,h)):
   o=F(y,x,z);t=Tag(z,x,y);q.add(-flag,o,t);q.add(-flag,-o,-t);q.add(-flag,-F(y,z,x))
   if x not in (P[0],P[-1]):q.add(-flag,-t)
 for f,h in zip(dirs,dirs[1:]):q.add(f,-h)
 if level>=1:
  for v in V:
   vs=tuple(a for a in V if a!=v)
   for a in vs:
    ps=[Pa(v,a,b) for b in vs if b!=a];tags=[Tag(i,a,v) for i in vs if i!=a];q.max(ps+tags,2)
   for a,b in combinations(vs,2):
    p=Pa(v,a,b);q.add(-p,-F(v,a,b));q.add(-p,-F(v,b,a))
   for a,b,c in combinations(vs,3):q.add(-Pa(v,a,b),-Pa(v,b,c),-Pa(v,a,c))
   for a,b,c,d in combinations(vs,4):
    for x,z,w in ((b,c,d),(b,d,c),(c,b,d)):q.add(-Pa(v,a,x),-Pa(v,x,z),-Pa(v,z,w),-Pa(v,w,a))
   for b in vs:
    for a,c in combinations([a for a in vs if a!=b],2):
     p=q.conj(Pa(v,a,b),Pa(v,b,c));f=F(a,b,c);h=F(c,b,a);q.add(-p,f,h);q.add(-p,-f,-h)
     for x,z,flag in ((a,c,f),(c,a,h)):
      o=F(v,x,z);t=Tag(z,x,v);g=q.conj(p,flag);q.add(-g,o,t);q.add(-g,-o,-t);q.add(-g,-F(v,z,x))
      for w in vs:
       if w not in (x,b):q.add(-g,-t,-Pa(v,x,w))
 return q

def main():
 p=argparse.ArgumentParser();p.add_argument('--root',required=True);p.add_argument('--level',type=int,default=1);p.add_argument('--checker',default='/tmp/a90/check');p.add_argument('--limit',type=int,default=180);a=p.parse_args();q=build(a.level);data=q.dimacs();root=Path(a.root);root.mkdir(parents=True,exist_ok=True);cnf=root/'mixed-path-orbit.cnf';cnf.write_bytes(data);proof=cnf.with_suffix('.lrat');rec=dict(level=a.level,vars=len(q.ids),clauses=len(q.cs),cnf_sha256=hashlib.sha256(data).hexdigest());print('BUILT',rec,flush=True)
 try:r=subprocess.run(['cadical','-q','--lrat','--no-binary',str(cnf),str(proof)],capture_output=True,text=True,timeout=a.limit)
 except subprocess.TimeoutExpired:rec['status']='TIMEOUT'
 else:
  if r.returncode==20:
   ck=subprocess.run([a.checker,str(cnf),str(proof)],capture_output=True,text=True,timeout=a.limit);assert ck.returncode==0 and 'PASS Lean Std.LRAT' in ck.stdout,ck.stdout+ck.stderr;rec.update(status='LEAN_UNSAT',check=ck.stdout.strip(),lrat_sha256=hashlib.sha256(proof.read_bytes()).hexdigest())
  elif r.returncode==10:rec['status']='SAT_RELAXATION'
  else:rec.update(status='ERROR',code=r.returncode,output=r.stdout[-500:]+r.stderr[-500:])
 (root/'manifest.json').write_text(json.dumps(rec,indent=2)+'\n');print(rec,flush=True)
if __name__=='__main__':main()
