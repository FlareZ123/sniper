#!/usr/bin/env python3
"""Necessary B=2 or 3 closed-support low-mutual q12 component formulas.
Shape=(bad count, pure or mixed path order in residual leaves,
       pure cycle order, full mixed-cycle count, mixed path bit).
The single mixed path has six residual and five hidden regular leaves.
Assume m_y<=1 and no universal mutual unit. All scalar charges are tight.
"""
from q12_cnf90 import CNF
from itertools import combinations
from pathlib import Path
import argparse, hashlib, json, subprocess
SHAPES=tuple((0,l,m,k,0) for l,m,k in ((1,11,0),(2,10,0),(3,9,0),(4,8,0),(5,7,0),(6,6,0),(12,0,0),(2,0,2)))+tuple((1,l,m,k,0) for l,m,k in ((1,10,0),(2,9,0),(3,8,0),(4,7,0),(5,6,0),(11,0,0),(1,0,2)))+((1,6,0,1,1),)

def build(shape,level=1):
 m,l,c,mix,mp=shape;assert m+l+c+5*mix==12;y=12;R=tuple(range(12));V=R+(y,);bad=tuple(range(m));good=tuple(range(m,12));P=tuple(range(m,m+l));cyc=tuple(range(m+l,m+l+c));mixedsets=[tuple(range(m+l+c+5*b,m+l+c+5*(b+1))) for b in range(mix)];mixedverts={i for U in mixedsets for i in U}
 q=CNF();T=q.T;Z=-T;D={i:q.v(('site4',i)) for i in R};D[y]=T;q.exact([D[i] for i in R],3)
 for i in bad:q.add(D[i])
 def E(i,j):return Z if i==j else T if y in (i,j) else q.v(('E',*sorted((i,j))))
 def F(i,j,k):return Z if len({i,j,k})<3 else q.v(('F',*sorted((i,j)),k))
 def Q(i,j):
  if i==j or i==y:return Z
  if j==y:return Z if i in bad else T
  return q.v(('Q',i,j))
 def Res(i,j):return q.conj(E(i,j),-Q(i,j))
 def G(i,j,k):return Z if len({i,j,k})<3 or i==y else q.v(('G',i,*sorted((j,k))))
 def Tag(i,a,v):return q.conj(Res(i,a),Q(a,i),F(i,a,v)) if len({i,a,v})==3 else Z
 def Pa(v,a,b):return q.conj(F(a,b,v),Q(a,v),Q(b,v),Q(a,b),Q(b,a),E(v,a),E(v,b)) if len({v,a,b})==3 else Z
 odd={i:q.v(('odd',i)) for i in R};odd[y]=T;q.exact([q.conj(-D[i],odd[i]) for i in R],4)
 for i in R:q.add(-D[i],odd[i])
 mus=[q.conj(Res(i,j),Res(j,i)) for i,j in combinations(V,2)];q.min(mus,2);q.max(mus,3)
 for i in R:q.max([q.conj(Res(i,j),Res(j,i)) for j in V if i!=j],2)
 for i,j in combinations(V,2):
  e=E(i,j);q.add(-Q(i,j),e);q.add(-Q(j,i),e);q.add(-e,D[i],Q(i,j));q.add(-e,D[j],Q(j,i))
  fs=[F(i,j,k) for k in V if k not in (i,j)];q.max(fs,2);q.min(fs,2,q.xor(Res(i,j),Res(j,i)))
  for f in fs:q.add(-f,e)
 for i in R:
  vs=tuple(j for j in V if j!=i);q.exact([Res(i,j) for j in vs],4,D[i])
  for j,k in combinations(vs,2):
   g=G(i,j,k);f,h=F(i,j,k),F(i,k,j);q.add(-g,Q(i,j));q.add(-g,Q(i,k));q.add(-g,f,h);q.add(-g,-f,-h);q.add(-Q(i,j),-f,g);q.add(-Q(i,k),-h,g);q.add(-D[i],-Res(i,j),-Res(i,k),f,h)
  for j,k,a in combinations(vs,3):
   x,z,w=G(i,j,k),G(i,j,a),G(i,k,a);q.add(-x,-z,w);q.add(-x,-w,z);q.add(-z,-w,x)
  for j in vs:
   oth=tuple(k for k in vs if k!=j);gs=[G(i,j,k) for k in oth];ins=[q.conj(G(i,j,k),F(i,k,j)) for k in oth];outs=[F(i,j,k) for k in oth];q.max(gs,4);q.max(ins,2);gt=q.thresholds(gs,4);it=q.thresholds(ins,2);ot=q.thresholds(outs,2)
   for a in (3,4):q.add(-gt[a],it[a-2]);q.add(-gt[a],ot[a-2])
  ext=[q.conj(Res(i,j),-Res(i,k),F(i,j,k)) for j in vs for k in vs if j!=k];rec=[q.conj(Res(i,j),Res(i,k),F(i,j,k),F(i,k,j)) for j,k in combinations(vs,2)];q.max(ext+rec,2,D[i])
  for j in vs:q.add(-Res(i,j),*[q.conj(Res(i,k),F(i,k,j)) for k in vs if k!=j])
 # At most one y-residual edge is mutual, hence independent four cannot
 # have the five external hits needed to prevent regular-group extension.
 for U in combinations(R,4):q.add(*(F(y,i,j) for i in U for j in U if i!=j))
 for U in combinations(R,5):q.add(*[-q.disj(F(y,i,j),F(y,j,i)) for i,j in combinations(U,2)])
 # The tight charge requires exactly 2B zero memberships. Every zero
 # has a mutual-source witness. No unit is universal, so total row
 # zeros are at most its mutual degree; good zeros are at most one.
 zeros={};zall=[]
 for i in V:
  vs=tuple(a for a in V if a!=i);zrow=[];goodzero=[]
  for v in vs:
   z=q.conj(Res(i,v),-q.disj(*[Tag(i,a,v) for a in vs if a!=v]));zeros[i,v]=z;zrow.append(z);zall.append(z);goodzero.append(q.conj(z,-Res(v,i)))
   q.add(-z,*[q.conj(Res(i,a),Res(a,i),F(i,a,v)) for a in vs if a!=v])
  mt=q.thresholds([q.conj(Res(i,j),Res(j,i)) for j in vs],3)
  for k in range(3):q.max(zrow,k,q.conj(mt[k],-mt[k+1]))
  q.max(goodzero,1)
 zt=q.thresholds(zall,7);bt=q.thresholds(mus,3);q.add(zt[4]);q.add(-zt[7]);q.eq(zt[5],bt[3]);q.eq(zt[6],bt[3])
 # Equality in the path charge fixes all even sat path counts to one,
 # unit path counts to one/two, and odd sat counts to one/two/three.
 light=[]
 for v in V:
  ts=[Tag(i,a,v) for i in V for a in V if len({i,a,v})==3];d=q.thresholds(ts,7)
  if v==y:q.exact(ts,2);continue
  q.add(d[2]);q.add(-d[7]);q.add(-d[3],d[4]);q.add(-d[5],d[6]);q.add(-D[v],-d[5]);q.add(D[v],odd[v],-d[3]);zv=[zeros[i,v] for i in V if i!=v];incoming=[Res(i,v) for i in V if i!=v]
  unit1=q.conj(D[v],-d[3]);q.min(zv,1,unit1);q.min(incoming,2,unit1)
  odd1=q.conj(-D[v],odd[v],-d[3]);odd2=q.conj(-D[v],odd[v],d[4],-d[5]);light.append(odd1);q.min(zv,2,odd1);q.min(incoming,4,odd1);q.min(zv,1,odd2)
  ex=q.thresholds(incoming,5);internal=[q.conj(Tag(i,a,v),Res(i,v)) for i in V for a in V if len({i,a,v})==3]
  for r in range(5):q.max(internal,r-1,q.conj(odd2,ex[r],-ex[r+1]))
 q.max(light,1)
 # All good leaves on pure components have exact represented extras;
 # mixed components use hidden regular paired neighbors.
 paired=set() if mp else {frozenset((i,i+1)) for i in P[:-1]}
 if cyc:paired|={frozenset((i,cyc[(j+1)%c])) for j,i in enumerate(cyc)}
 for i,j in combinations(R,2):q.add(Pa(y,i,j) if frozenset((i,j)) in paired else -Pa(y,i,j))
 for i in R:
  tags=[Tag(j,i,y) for j in R if j!=i];deg=sum(i in e for e in paired)
  if i in bad:q.exact(tags,0);continue
  hidden=i in mixedverts or (mp and i in P)
  count=0 if i in mixedverts else (int(i in (P[0],P[-1])) if mp and i in P else 2-deg)
  q.exact(tags,count)
  for j in R:
   if i==j:continue
   extra=T if frozenset((i,j)) in paired else Tag(j,i,y)
   q.eq(G(i,y,j),q.disj(F(y,i,j),extra))
 # Pure path has the actual step-two flags; a mixed residual strand has
 # only the necessary ordinary/anomaly alternatives, hidden middle leaves.
 dirs=[]
 steps=zip(P,P[1:],P[2:]) if not mp else ((a,None,z) for a,z in zip(P,P[1:]))
 for a,b,z in steps:
  f=F(a,b,z) if b is not None else q.v(('mixdir',a,z));h=F(z,b,a) if b is not None else -f;dirs.append(f);q.add(f,h);q.add(-f,-h)
  for x,w,flag in ((a,z,f),(z,a,h)):
   local=F(y,x,w);tag=Tag(w,x,y);q.add(-flag,local,tag);q.add(-flag,-local,-tag);q.add(-flag,-F(y,w,x))
   if x not in (P[0],P[-1]):q.add(-flag,-tag)
 for f,h in zip(dirs,dirs[1:]):q.add(f,-h)
 if cyc:
  s={i:cyc[(j+1)%c] for j,i in enumerate(cyc)};pr={v:u for u,v in s.items()};r={i:s[s[i]] for i in cyc}
  for i in cyc:
   q.add(F(y,i,r[i]));q.add(F(i,s[i],y));q.add(F(i,s[i],r[i]));q.add(F(i,r[i],pr[i]));q.add(-F(y,i,s[i]));q.add(-F(y,i,pr[i]));q.add(-F(y,i,pr[pr[i]]))
   for j in R:
    if j in (i,r[i],pr[i]):continue
    x=F(y,i,j);q.eq(F(i,r[i],j),x);q.add(-x,F(i,j,pr[i]));q.add(-x,F(i,j,s[i]))
 for U in mixedsets:
  s={i:U[(j+1)%5] for j,i in enumerate(U)};pr={v:u for u,v in s.items()}
  for i in U:
   r=s[i];q.add(F(y,i,r));q.add(-F(y,i,pr[i]))
   for j in R:
    if j in (i,r):continue
    x=F(y,i,j);q.eq(F(i,r,j),x)
    for k in V:
     if k not in (i,j):q.add(-x,-F(i,j,k))
 if level>=1:
  for v in V:
   vs=tuple(a for a in V if a!=v)
   for a in vs:
    ps=[Pa(v,a,b) for b in vs if b!=a];tags=[Tag(i,a,v) for i in vs if i!=a];q.max(ps+tags,2);gg=[G(a,v,b) for b in vs if b!=a];q.min(ps+tags,2,q.thresholds(gg,4)[4])
   for a,b in combinations(vs,2):
    p=Pa(v,a,b);q.add(-p,-F(v,a,b));q.add(-p,-F(v,b,a))
   for a,b,c0 in combinations(vs,3):q.add(-Pa(v,a,b),-Pa(v,b,c0),-Pa(v,a,c0))
   for a,b,c0,d in combinations(vs,4):
    for x,z,w in ((b,c0,d),(b,d,c0),(c0,b,d)):q.add(-Pa(v,a,x),-Pa(v,x,z),-Pa(v,z,w),-Pa(v,w,a))
   for b in vs:
    for a,c0 in combinations([a for a in vs if a!=b],2):
     p=q.conj(Pa(v,a,b),Pa(v,b,c0));f=F(a,b,c0);h=F(c0,b,a);q.add(-p,f,h);q.add(-p,-f,-h)
     for x,z,flag in ((a,c0,f),(c0,a,h)):
      o=F(v,x,z);t=Tag(z,x,v);g=q.conj(p,flag);q.add(-g,o,t);q.add(-g,-o,-t);q.add(-g,-F(v,z,x))
      for w in vs:
       if w not in (x,b):q.add(-g,-t,-Pa(v,x,w))
 if level>=2:
  from mixed_hidden90 import strengthen
  strengthen(q,y,R,mixedsets)
 if level>=3:
  from mixed_closed90 import strengthen
  strengthen(q,y,R,mixedsets)
 if level>=4:
  from q12_tight90 import strengthen
  strengthen(q,y,R,D,odd,P,cyc,mixedsets,Res,F,Tag,zeros)
 return q

def run(i,root,cadical,checker,limit,level):
 shape=SHAPES[i];q=build(shape,level);data=q.dimacs();root=Path(root);root.mkdir(parents=True,exist_ok=True);p=root/f'low-mutual-{i}-l{level}.cnf';p.write_bytes(data);proof=p.with_suffix('.lrat')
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
  rec['status']='SAT_RELAXATION';vals={int(t) for l in r.stdout.splitlines() if l.startswith('v ') for t in l[2:].split() if int(t)>0};p.with_suffix('.model.json').write_text(json.dumps([k for k,x in q.ids.items() if x in vals and k[0] in ('E','F','G','Q','odd','site4','mixdir')],indent=2))
 else:rec.update(status='ERROR',code=r.returncode,output=r.stdout[-500:]+r.stderr[-500:])
 return rec

def main():
 p=argparse.ArgumentParser();p.add_argument('--index',type=int,choices=range(16),required=True);p.add_argument('--root',required=True);p.add_argument('--cadical',default='cadical');p.add_argument('--checker');p.add_argument('--limit',type=int,default=300);p.add_argument('--level',type=int,choices=(0,1,2,3,4),default=1);a=p.parse_args();r=run(a.index,a.root,a.cadical,a.checker,a.limit,a.level);print(json.dumps(r,sort_keys=True),flush=True);Path(a.root,'manifest.json').write_text(json.dumps(r,indent=2)+'\n')
 if a.checker and r['status']!='LEAN_UNSAT':raise SystemExit(1)
if __name__=='__main__':main()
