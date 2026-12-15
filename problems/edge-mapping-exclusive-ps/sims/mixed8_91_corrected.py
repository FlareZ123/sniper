#!/usr/bin/env python3
"""Necessary active-support CNFs for (4,4,4,8) residual sites.

W contains four sites and all saturated actual-tag recipients; mutual-only
image endpoints may be omitted. No bound on host order or local alpha.
"""
from itertools import combinations, permutations
from pathlib import Path
import argparse, concurrent.futures, hashlib, json, subprocess

class CNF:
 def __init__(self):self.ids={};self.cs=[];self.true=self.v(('true',));self.cs.append((self.true,))
 def v(self,k):
  if k not in self.ids:self.ids[k]=len(self.ids)+1
  return self.ids[k]
 def add(self,*xs):
  if self.true in xs:return
  xs=tuple(dict.fromkeys(x for x in xs if x!=-self.true))
  if any(-x in xs for x in xs):return
  self.cs.append(xs)
 def conj(self,*xs):
  if -self.true in xs:return -self.true
  xs=tuple(sorted(set(x for x in xs if x!=self.true)))
  if any(-x in xs for x in xs):return -self.true
  if not xs:return self.true
  if len(xs)==1:return xs[0]
  k=('and',xs)
  if k in self.ids:return self.ids[k]
  z=self.v(k)
  for x in xs:self.add(-z,x)
  self.add(z,*(-x for x in xs));return z
 def disj(self,*xs):return -self.conj(*(-x for x in xs))
 def xor(self,a,b):return self.disj(self.conj(a,-b),self.conj(-a,b))
 def eq(self,a,b,gate=None):
  g=-gate if gate is not None else -self.true;self.add(g,-a,b);self.add(g,a,-b)
 def thresholds(self,xs,k):
  prev=[self.true]+[-self.true]*k
  for x in xs:prev=[self.true]+[self.disj(prev[j],self.conj(x,prev[j-1])) for j in range(1,k+1)]
  return prev
 def exact(self,xs,k,gate=None):
  if not 0<=k<=len(xs):self.add(-gate if gate else -self.true);return
  ts=self.thresholds(xs,k+1);g=-gate if gate else -self.true;self.add(g,ts[k]);self.add(g,-ts[k+1])
 def max(self,xs,k,gate=None):
  if k<0:self.add(-gate if gate else -self.true);return
  if len(xs)<=k:return
  self.add(-gate if gate else -self.true,-self.thresholds(xs,k+1)[k+1])
 def min(self,xs,k,gate=None):
  if k<=0:return
  self.add(-gate if gate else -self.true,self.thresholds(xs,k)[k] if k<=len(xs) else -self.true)
 def lex_le(self,a,b):
  pref=self.true
  for x,y in zip(a,b):self.add(-pref,-x,y);pref=self.conj(pref,-self.xor(x,y))
 def dimacs(self):return (f'p cnf {len(self.ids)} {len(self.cs)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in self.cs)).encode()

# A54 five_unit_profiles54.py, blob c985b23...; minimum missing incoming rows
# at a one-path site, (even,odd), None = no necessary word. a,b = asym,mutual.
MINZERO={(0,0):(0,None),(0,1):(None,None),(0,2):(None,1),(0,3):(None,1),(0,4):(None,2),
 (1,0):(0,None),(1,1):(0,1),(1,2):(None,1),(1,3):(None,2),
 (2,0):(0,1),(2,1):(1,1),(2,2):(2,2),(3,0):(None,1),(3,1):(2,2),(4,0):(None,2)}

def build(B,n,level=3,*,fixed_mask=None):
 q=CNF();T=q.true;Z=-T;I=tuple(range(4));S=tuple(range(4,4+n));W=I+S;size=(4,4,4,8)
 arcs=tuple((a,b) for a in I for b in I if a!=b)
 def R(a,b):
  if a not in I or a==b:return Z
  if fixed_mask is not None and b in I:return T if fixed_mask>>arcs.index((a,b))&1 else Z
  return q.v(('R',a,b))
 def E(a,b):return Z if a==b else q.v(('E',*sorted((a,b))))
 def F(a,b,c):return Z if len({a,b,c})<3 else q.v(('F',*sorted((a,b)),c))
 def G(a,b,c):return Z if len({a,b,c})<3 else q.v(('G',a,*sorted((b,c))))
 def Q(a,b):return q.conj(E(a,b),-R(a,b))
 def Tag(i,a,v):return q.conj(R(i,a),-R(a,i),F(i,a,v)) if len({i,a,v})==3 else Z
 def Pa(v,a,b):return q.conj(F(a,b,v),Q(a,v),Q(b,v),Q(a,b),Q(b,a),E(v,a),E(v,b)) if len({v,a,b})==3 else Z
 ts={v:[(i,a,Tag(i,a,v)) for i in I for a in W if len({i,a,v})==3] for v in W}
 odd={v:q.v(('odd',v)) for v in W}
 for i in I:q.exact([R(i,x) for x in W if x!=i],size[i])
 mus={(i,j):q.conj(R(i,j),R(j,i)) for i,j in combinations(I,2)};q.exact(list(mus.values()),B)
 if fixed_mask is None:
  seq=[R(a,b) for a,b in arcs]
  for pp in permutations(I[:3]):
   p=pp+(3,)
   if p!=I:q.lex_le(seq,[R(p[a],p[b]) for a,b in arcs])
 for a,b in zip(S,S[1:]):q.lex_le([R(i,a) for i in I]+[odd[a]],[R(i,b) for i in I]+[odd[b]])
 for a,b in combinations(W,2):
  q.add(-R(a,b),E(a,b));q.add(-R(b,a),E(a,b));fs=[F(a,b,c) for c in W if c not in (a,b)]
  for f in fs:q.add(-f,E(a,b))
  q.max(fs,2);q.min(fs,2,q.xor(R(a,b),R(b,a)))
 for a in W:
  vs=[b for b in W if b!=a]
  for b,c in combinations(vs,2):
   g=G(a,b,c);f,h=F(a,b,c),F(a,c,b)
   q.add(-g,Q(a,b));q.add(-g,Q(a,c));q.add(-g,f,h);q.add(-g,-f,-h)
   q.add(-Q(a,b),-f,g);q.add(-Q(a,c),-h,g);
   if a in I[:3]:q.add(-R(a,b),-R(a,c),f,h)
  for b,c,d in combinations(vs,3):
   x,y,z=G(a,b,c),G(a,b,d),G(a,c,d);q.add(-x,-y,z);q.add(-x,-z,y);q.add(-y,-z,x)
  for b in vs:
   gs=[G(a,b,c) for c in vs if c!=b];q.max(gs,4)
   ins=[q.conj(G(a,b,c),F(a,c,b)) for c in vs if c!=b];outs=[F(a,b,c) for c in vs if c!=b];q.max(ins,2)
   gt=q.thresholds(gs,4);it=q.thresholds(ins,2);ot=q.thresholds(outs,2)
   for k in (3,4):q.add(-gt[k],it[k-2]);q.add(-gt[k],ot[k-2])
  if a in I[:3]:
   for b in vs:q.add(-R(a,b),*[q.conj(R(a,c),F(a,c,b)) for c in vs if c!=b])
 # The q8 residual graph has independence number at most two and is K5-free.
 for abc in combinations([x for x in W if x!=3],3):
  q.add(*[-R(3,x) for x in abc],*[F(3,a,b) for a,b in permutations(abc,2)])
 for abc in combinations([x for x in W if x!=3],5):
  q.add(*[-R(3,x) for x in abc],*[q.conj(-F(3,a,b),-F(3,b,a)) for a,b in combinations(abc,2)])
 for i in I:
  # At most 2k external flag slots: at least 6 or 12 distinct internal conflicts.
  ext=[q.conj(Tag(i,a,v),-R(i,v)) for a in W for v in W if len({i,a,v})==3]
  q.max(ext,2 if i<3 else 4)
  # Weighted deletion (A55) extends from saturated to every GOOD zero leaf.
  zs=[q.conj(R(i,v),-R(v,i),-q.disj(*[t for j,a,t in ts[v] if j==i])) for v in W if v!=i]
  bs=q.thresholds([q.conj(R(i,j),R(j,i)) for j in I if i!=j],4)
  for b in range(4):q.max(zs,b,q.conj(bs[b],-bs[b+1]))
 for (a,b),m in mus.items():
  if b==3:continue # mutual overlap requires BOTH residual rows to be cliques
  for v in S:q.add(-m,-R(a,v),-R(b,v),F(a,b,v))
 os=q.thresholds(list(odd.values()),len(W)+1);q.add(os[7])
 for k in range(8,len(W)+1,2):q.add(-os[k],os[k+1])
 U=40-4*B;maxu=max(4,U-2*(n+2))
 deg={v:q.thresholds([x[2] for x in ts[v]],maxu+1) for v in W}
 zeros={v:[q.conj(R(i,v),-q.disj(*[t for j,a,t in ts[v] if j==i])) for i in I if i!=v] for v in W}
 lights=[]
 for v in W:
  d=deg[v];q.add(-d[maxu+1])
  if v!=3:q.add(d[2])
  for k in range(1,maxu,2):q.add(-d[k],d[k+1])
  if v in S:
   light=q.conj(odd[v],-d[3]);lights.append(light);q.min([R(i,v) for i in I],4,light)
   q.min([x[2] for x in ts[v]]+zeros[v],4,odd[v])
  else:
   one=q.conj(d[2],-d[3]);incoming=[R(i,v) for i in I if i!=v]
   if v==3:
    # Pathless q8 has no asymmetric incoming hole. Odd pathless q8
    # requires one full mixed ten-cycle and hence three mutual holes.
    for i in I[:3]:q.add(d[2],-R(i,3),R(3,i))
    q.min([q.conj(R(i,3),R(3,i)) for i in I[:3]],3,q.conj(odd[v],-d[2]))
   else:
    gate=q.conj(one,odd[v]);q.min(incoming,2,gate);q.min(zeros[v],1,gate)
 q.max(lights,1)
 # A61/A7 clean marks (near-clean marks may be added later).
 marks={}
 for i in I[:3]:
  elig=q.conj(*[-R(i,j) for j in I if j!=i]);ms=[]
  for v in S:
   m=q.v(('mark',i,v));marks[i,v]=m;ms.append(m);q.add(-m,elig);q.add(-m,R(i,v));high=[]
   for a in W:
    if a in (i,v):continue
    outs=[q.conj(R(i,b),F(i,a,b)) for b in W if b not in (i,a)]
    high.append(q.conj(Tag(i,a,v),q.thresholds(outs,2)[2]))
   q.min(high,2,m)
  q.exact(ms,1,elig)
 for v in S:
  mt=q.thresholds([marks[i,v] for i in I[:3]],3);ct=q.thresholds([x[2] for x in ts[v]]+zeros[v],14)
  for k in range(1,4):q.add(-mt[k],deg[v][2*k] if 2*k<=maxu else Z);q.add(-mt[k],-odd[v],ct[4+2*k])
 if level<1:return q
 # A48 exact two-step theorem and partial paired graph constraints.
 for v in W:
  vs=[a for a in W if a!=v]
  for a in vs:
   ps=[Pa(v,a,b) for b in vs if b!=a];tags=[t for i,x,t in ts[v] if x==a];q.max(ps+tags,2)
   gg=[G(a,v,b) for b in vs if b!=a];q.min(ps+tags,2,q.thresholds(gg,4)[4])
  for a,b in combinations(vs,2):
   p=Pa(v,a,b);q.add(-p,-F(v,a,b));q.add(-p,-F(v,b,a))
  for a,b,c in combinations(vs,3):q.add(-Pa(v,a,b),-Pa(v,b,c),-Pa(v,a,c))
  for a,b,c,d in combinations(vs,4):
   for x,y,z in ((b,c,d),(b,d,c),(c,b,d)):q.add(-Pa(v,a,x),-Pa(v,x,y),-Pa(v,y,z),-Pa(v,z,a))
  for b in vs:
   for a,c in combinations([x for x in vs if x!=b],2):
    p=q.conj(Pa(v,a,b),Pa(v,b,c));f=F(a,b,c);h=F(b,c,a);q.add(-p,f,h);q.add(-p,-f,-h)
    for x,y,fl in ((a,c,f),(c,a,h)):
     o=F(v,x,y);t=Tag(y,x,v);g=q.conj(p,fl);q.add(-g,o,t);q.add(-g,-o,-t);q.add(-g,-F(v,y,x))
     for z in vs:
      if z not in (x,b):q.add(-g,-t,-Pa(v,x,z))
 if level<2:return q
 # A36/A11 exact tag capacity; latent ordinary/outward partners allowed.
 red={};blue={};ordinary={};outward={};dual={};singleton={};companion={};cp={}
 for v in W:
  for i,a,t in ts[v]:
   k=(i,a,v);red[k]=r=q.conj(t,q.disj(*[q.conj(F(i,a,b),F(a,v,b)) for b in W if b not in (i,a,v)]));blue[k]=q.conj(t,-r)
   singleton[k]=q.conj(r,q.disj(*[tt for j,x,tt in ts[v] if x==a and j!=i]))
   ordinary[k]=q.v(('ordinary',*k));outward[k]=q.v(('outward',*k));dual[k]=q.v(('dual',*k)) if v in I else Z
 # Companion pairs can originate only at the nonclique q8 row.
 for v in W:
  if v==3:continue
  for a,p in combinations([x for x in W if x not in (v,3)],2):
   cp[3,a,p,v]=q.conj(red[3,a,v],red[3,p,v],Pa(v,a,p),Pa(3,a,p))
 for k in red:
  i,a,v=k
  companion[k]=q.disj(*[z for (j,b,c,w),z in cp.items() if j==i and w==v and a in (b,c)])
 for v in W:
  for i,a,t in ts[v]:
   k=(i,a,v);r=red[k];bl=blue[k];s=singleton[k];o=ordinary[k];w=outward[k];d=dual[k]
   cc=companion[k];q.eq(r,q.disj(s,o,w,d,cc));q.max([s,o,w,d,cc],1);q.add(-o,Q(v,i))
   # A54 correction: good at recipient does not imply nonresidual there.
   q.add(-w,E(v,i));q.add(-w,-R(i,v));q.add(-w,-F(v,a,i));q.add(-w,-F(v,i,a))
   if v in I:
    cand=[]
    for p in W:
     if p in (v,a,i):continue
     kk=(v,p,i);cand.append(q.conj(R(v,p),Pa(v,a,p),Pa(i,a,p),F(p,v,i),dual[kk],red[kk]))
    q.add(-d,*cand)
   for b in W:
    if b in (i,a,v):continue
    g=q.conj(bl,F(i,a,b));q.add(-g,-R(v,a),red.get((v,a,b),Z));q.add(-g,R(v,a),Pa(b,a,v))
   for p in W:
    if p in (i,a,v):continue
    g=q.conj(r,Pa(v,a,p));q.add(-g,Pa(i,a,p));q.add(-g,-o,F(p,v,i));q.add(-g,-o,-R(v,p));q.add(-g,-o,Pa(i,p,v))
    q.add(-g,-d,F(p,v,i));q.add(-g,-d,R(v,p));q.add(-g,-w,F(p,i,v));q.add(-g,-w,-R(i,p));q.add(-g,-w,Pa(v,p,i));q.add(-g,-cc,R(i,p));q.add(-g,-cc,F(p,i,v))
  cap=[z for k,z in ordinary.items() if k[2]==v]+[z for k,z in dual.items() if k[2]==v]+[z for k,z in singleton.items() if k[2]==v]+[z for k,z in outward.items() if k[0]==v]
  cap += [z for (i,a,p,w),z in cp.items() if w==v or i==v]
  ct=q.thresholds(cap,maxu//2+1);q.add(-ct[maxu//2+1])
  for k in range(1,maxu//2+1):q.eq(ct[k],deg[v][2*k])
 # At a unit site among four sites, odd one-path implies no RR sink; a unit
 # with exactly two incoming residual memberships requires an anomaly.
 for v in I[:3]:
  gate=q.conj(odd[v],deg[v][2],-deg[v][3]);out=[z for k,z in outward.items() if k[0]==v]
  q.max(out,0,gate)
  if v<3:
   incoming=q.thresholds([R(i,v) for i in I if i!=v],3)
   q.add(-gate,-incoming[2],incoming[3],q.disj(*[z for k,z in outward.items() if k[2]==v]))
 # Paired stubs: one of each colour; same-colour other image is represented.
 pr={}
 for v in W:
  for a in W:
   if a==v:continue
   for b in W:
    if b in (a,v):continue
    k=(v,a,b);pr[k]=q.v(('pr',*k));q.add(-pr[k],Pa(v,a,b))
 for v in W:
  for a in W:
   if a==v:continue
   rr=[red[i,a,v] for i,x,t in ts[v] if x==a];bb=[blue[i,a,v] for i,x,t in ts[v] if x==a]
   for b in W:
    if b in (a,v):continue
    p=Pa(v,a,b);rr.append(pr[v,a,b]);bb.append(q.conj(p,-pr[v,a,b]))
    for c in W:
     if c not in (a,b,v):q.eq(pr[v,a,b],F(a,v,c),q.conj(p,F(a,b,c)))
   q.max(rr,1);q.max(bb,1)
  for a,b in combinations([x for x in W if x!=v],2):
   p=Pa(v,a,b);x,y=pr[v,a,b],pr[v,b,a];rr=q.conj(x,y);bb=q.conj(p,-x,-y)
   q.add(-rr,R(v,a),R(v,b));
   if v!=3:q.add(-rr,-R(v,a),-R(v,b))
   imgs=[F(a,b,c) for c in W if c not in (a,b,v)]
   q.add(-rr,*imgs);q.add(-bb,*imgs)
   for c in W:
    if c in (a,b,v):continue
    g=q.conj(p,F(a,b,c));q.add(-g,Pa(c,a,b));q.eq(pr[c,a,b],-x,g);q.eq(pr[c,b,a],-y,g)
    gr=q.conj(rr,F(a,b,c));gb=q.conj(bb,F(a,b,c))
    q.add(-gr,-R(v,a),R(v,b),outward.get((v,a,c),Z));q.add(-gr,-R(v,b),R(v,a),outward.get((v,b,c),Z))
    q.add(-gr,-R(v,a),-R(v,b),cp.get((v,a,b,c),Z))
    q.add(-gb,R(c,a),R(c,b));q.add(-gb,-R(c,a),R(c,b),outward.get((c,a,v),Z));q.add(-gb,-R(c,b),R(c,a),outward.get((c,b,v),Z))
    q.add(-gb,-R(c,a),-R(c,b),cp.get((c,a,b,v),Z))
 if level<3:return q
 # A54 projected parity at each saturated or clique-row centre.
 for v in W:
  if v==3:continue
  wit={}
  for x in W:
   if x==v:continue
   ws=[R(x,v)]+[t for i,a,t in ts[v] if a==x]
   ws += [ordinary[k] for k in ordinary if k[0]==x and k[2]==v]+[outward[k] for k in outward if k[0]==x and k[2]==v]
   ws += [q.conj(blue[i,a,v],F(i,a,x),Pa(v,a,x)) for i,a,t in ts[v] if x not in (i,a)]
   ws += [ordinary[k] for k in ordinary if k[0]==v and k[2]==x]+[outward[k] for k in outward if k[0]==v and k[2]==x]
   wit[x]=q.conj(Q(v,x),q.disj(*ws))
  reps=[q.conj(wit[x],*[-q.conj(wit[y],G(v,x,y)) for y in wit if y<x]) for x in wit];par=T if v in I else Z
  for r in reps:par=q.xor(par,r)
  q.eq(odd[v],par)
 return q

def solve(B,n,level,root,cadical,checker=None,limit=120,keep=False,fixed_mask=None):
 q=build(B,n,level,fixed_mask=fixed_mask);dat=q.dimacs();root=Path(root);root.mkdir(exist_ok=True,parents=True)
 name=f'B{B}-n{n}-l{level}'+('' if fixed_mask is None else f'-m{fixed_mask}');src=root/(name+'.cnf');src.write_bytes(dat);proof=src.with_suffix('.lrat')
 rec={'B':B,'n':n,'level':level,'fixed_mask':fixed_mask,'vars':len(q.ids),'clauses':len(q.cs),'cnf_sha256':hashlib.sha256(dat).hexdigest()};print('BUILT',json.dumps(rec,sort_keys=True),flush=True)
 args=[cadical,'-q',str(src)] if checker is None else [cadical,'-q','--lrat','--no-binary',str(src),str(proof)]
 try:sol=subprocess.run(args,capture_output=True,text=True,timeout=limit)
 except subprocess.TimeoutExpired:rec['status']='TIMEOUT';return rec
 if sol.returncode==20:
  rec['status']='UNSAT'
  if checker:
   ck=subprocess.run([checker,str(src),str(proof)],capture_output=True,text=True,timeout=limit)
   if ck.returncode!=0 or 'PASS Lean Std.LRAT' not in ck.stdout:raise RuntimeError(ck.stdout+ck.stderr)
   rec.update(status='LEAN_UNSAT',check=ck.stdout.strip(),lrat_sha256=hashlib.sha256(proof.read_bytes()).hexdigest())
 elif sol.returncode==10:
  rec['status']='SAT_RELAXATION';vals={int(t) for ln in sol.stdout.splitlines() if ln.startswith('v ') for t in ln[2:].split() if int(t)>0}
  model=[k for k,x in q.ids.items() if x in vals and k[0] in ('R','E','F','G','odd','mark','ordinary','outward','dual','pr')];src.with_suffix('.model.json').write_text(json.dumps(model,separators=(',',':'))+'\n')
 else:rec.update(status='ERROR',code=sol.returncode,output=sol.stdout[-200:]+sol.stderr[-200:])
 if not keep and rec['status'] in ('UNSAT','LEAN_UNSAT'):src.unlink();proof.unlink(missing_ok=True)
 return rec

def main():
 p=argparse.ArgumentParser();p.add_argument('--root',default='five-mutual91-out');p.add_argument('--cadical',default='cadical');p.add_argument('--checker');p.add_argument('--B',type=int,default=5);p.add_argument('--support',default='2,3,4,5');p.add_argument('--level',type=int,default=3);p.add_argument('--limit',type=int,default=120);p.add_argument('--workers',type=int,default=1);p.add_argument('--keep',action='store_true');p.add_argument('--mask',type=int);a=p.parse_args()
 ns=list(map(int,a.support.split(',')))
 def job(n):return solve(a.B,n,a.level,a.root,a.cadical,a.checker,a.limit,a.keep,a.mask)
 with concurrent.futures.ThreadPoolExecutor(max_workers=a.workers) as ex:
  rs=[]
  for x in ex.map(job,ns):print(json.dumps(x,sort_keys=True),flush=True);rs.append(x)
 Path(a.root,'manifest.json').write_text(json.dumps(rs,sort_keys=True,separators=(',',':'))+'\n')
 if a.checker:
  assert all(x['status']=='LEAN_UNSAT' for x in rs)
  print('All',len(rs),'cases PASS Lean Std.LRAT')
if __name__=='__main__':main()
