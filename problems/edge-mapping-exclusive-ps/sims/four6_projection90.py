#!/usr/bin/env python3
"""Necessary active-support projections for four-site intrinsic K=6.
No host-order bound. Uses A91 level 0 geometry, A122 Hall, A90 support/zero charge.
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
PROFILES={'q7':((4,4,4,7),(1,1,1,3)), 'q38':((4,4,3,8),(1,1,2,2)), 'q88':((4,4,8,8),(1,1,2,2)), 'q12':((4,4,4,12),(1,1,1,3))}
def build(profile,B,n,level=0,*,fixed_mask=None):
 size,deficit=PROFILES[profile];units=tuple(i for i in range(4) if deficit[i]==1);cliques=tuple(i for i in range(4) if size[i]+deficit[i]==5);noncliques=tuple(i for i in range(4) if i not in cliques)
 q=CNF();T=q.true;Z=-T;I=tuple(range(4));S=tuple(range(4,4+n));W=I+S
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
  for p in permutations(I):
   if p!=I and all((size[i],deficit[i])==(size[p[i]],deficit[p[i]]) for i in I):q.lex_le(seq,[R(p[a],p[b]) for a,b in arcs])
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
   q.add(-Q(a,b),-f,g);q.add(-Q(a,c),-h,g)
   if a in cliques:q.add(-R(a,b),-R(a,c),f,h)
  for b,c,d in combinations(vs,3):
   x,y,z=G(a,b,c),G(a,b,d),G(a,c,d);q.add(-x,-y,z);q.add(-x,-z,y);q.add(-y,-z,x)
  for b in vs:
   gs=[G(a,b,c) for c in vs if c!=b];q.max(gs,4)
   ins=[q.conj(G(a,b,c),F(a,c,b)) for c in vs if c!=b];outs=[F(a,b,c) for c in vs if c!=b];q.max(ins,2)
   gt=q.thresholds(gs,4);it=q.thresholds(ins,2);ot=q.thresholds(outs,2)
   for k in (3,4):q.add(-gt[k],it[k-2]);q.add(-gt[k],ot[k-2])
  if a in units:
   for b in vs:q.add(-R(a,b),*[q.conj(R(a,c),F(a,c,b)) for c in vs if c!=b])
 # Nonclique residual rows K5-free, independent set cross-image capacity.
 for i in noncliques:
  V=tuple(x for x in W if x!=i);h=(size[i]+deficit[i])//5
  for abc in combinations(V,5):q.add(*[-R(i,x) for x in abc],*[q.conj(-F(i,a,b),-F(i,b,a)) for a,b in combinations(abc,2)])
  alpha=min((size[i]+deficit[i])//3, h+min(10*deficit[i]-2*size[i],4*deficit[i])//5)
  for abc in combinations(V,alpha+1):q.add(*[-R(i,x) for x in abc],*[F(i,a,b) for a,b in permutations(abc,2)])
  if size[i]==7:
   for abc in combinations(V,3):
    ind=q.conj(*[R(i,x) for x in abc],*[-F(i,a,b) for a,b in permutations(abc,2)])
    vis=[q.conj(-R(i,b),q.disj(*[F(i,a,b) for a in abc])) for b in V if b not in abc]
    mt=q.thresholds([R(a,i) for a in abc],4)
    for z in range(3):q.min(vis,5-2*z,q.conj(ind,mt[z],-mt[z+1]))
    internal=[q.conj(R(i,b),F(i,a,b)) for a in abc for b in V if b not in abc]
    q.max(internal,1,ind)
 for i in I:
  V=tuple(x for x in W if x!=i);d=10*deficit[i]-2*size[i]
  ext=[q.conj(R(i,a),F(i,a,v),-R(i,v)) for a in V for v in V if a!=v]
  cap=min(d,4*deficit[i],2*size[i])
  if i in cliques:cap=min(cap,2*size[i]-size[i]*(size[i]-1)//2)
  q.max(ext,cap)
  zs={v:q.conj(R(i,v),-q.disj(*[t for j,a,t in ts[v] if j==i])) for v in V}
  good={v:q.conj(zs[v],-R(v,i)) for v in V}
  mus_i=[j for j in I if j!=i];bs=q.thresholds([q.conj(R(i,j),R(j,i)) for j in mus_i],4)
  for b in range(4):
   gate=q.conj(bs[b],-bs[b+1]);q.max(list(good.values()),min((d+12*b)//14,1 if i in cliques else len(V)),gate)
   if i in units and b<=2:q.max(list(zs.values()),b,gate)
  unmatched=[];by_source={j:[] for j in mus_i}
  for v in V:
   opts=[]
   for j in mus_i:
    if j==v:continue
    w=q.v(('hall',i,j,v));q.add(-w,good[v]);q.add(-w,R(i,j));q.add(-w,R(j,i));q.add(-w,F(i,j,v));opts.append(w);by_source[j].append(w)
   dummy=q.v(('dummy',i,v));q.add(-dummy,good[v]);opts.append(dummy);unmatched.append(dummy)
   q.add(-good[v],*opts);q.max(opts,1)
   if d<14 and v in I:q.add(-zs[v],-R(v,i),*[q.conj(R(i,j),R(j,i),F(i,j,v)) for j in mus_i if j!=v])
  q.max(unmatched,d//14)
  for opts in by_source.values():q.max(opts,1)
  inc=q.thresholds([q.conj(R(j,i),-R(i,j)) for j in mus_i],3)
  for a in range(1,4):
   if n+4<size[i]+1+min(a+2,5):q.add(-inc[a])
 for (a,b),m in mus.items():
  if a in cliques and b in cliques:
   for v in S:q.add(-m,-R(a,v),-R(b,v),F(a,b,v))
 os=q.thresholds(list(odd.values()),len(W)+1);q.add(os[8]);
 for k in range(9,len(W)+1,2):q.add(-os[k],os[k+1])
 U=2*sum(size)-4*B;maxu=max(6,U-2*(n+len(units)-1))
 deg={v:q.thresholds([x[2] for x in ts[v]],maxu+1) for v in W}
 zeros={v:[q.conj(R(i,v),-q.disj(*[t for j,a,t in ts[v] if j==i])) for i in I if i!=v] for v in W}
 for v in W:
  d=deg[v];q.add(-d[maxu+1]);
  if v in units or v in S:q.add(d[2])
  for k in range(1,maxu,2):q.add(-d[k],d[k+1])
  if v in S:
   light=q.conj(odd[v],-d[3]);two=q.conj(odd[v],d[4],-d[5]);q.min([R(i,v) for i in I],4,light);q.min(zeros[v],2,light);q.min(zeros[v],1,two)
  else:
   one=q.conj(d[2],-d[3]);incoming=[R(i,v) for i in I if i!=v]
   if v in units:
    gate=q.conj(one,odd[v]);q.min(incoming,2,gate);q.min(zeros[v],1,gate)
   elif all(i in cliques for i in I if i!=v):
    for i in I:
     if i!=v:q.add(d[2],-R(i,v),R(v,i))
    mt=q.thresholds([q.conj(R(i,v),R(v,i)) for i in I if i!=v],4)
    for m in range(4):
     g=size[v]-m;h=(size[v]+deficit[v])//5
     for o in range(2):
      ok=any((h+mix)%2==o and (g-5*mix==0 or (v not in cliques and g-5*mix>=6)) for mix in range(g//5+1))
      if not ok:q.add(d[2],-mt[m],mt[m+1],-odd[v] if o else odd[v])
 # A61/A7 clean unit marks.
 marks={}
 for i in units:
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
  mt=q.thresholds([marks[i,v] for i in units],len(units));ct=q.thresholds([x[2] for x in ts[v]]+zeros[v],4+2*len(units))
  for k in range(1,len(units)+1):q.add(-mt[k],deg[v][2*k] if 2*k<=maxu else Z);q.add(-mt[k],-odd[v],ct[4+2*k])
 if level>=2:
  # Refined A90 odd two-path charge: total internal tags <=r-1.
  lights=[]
  for v in S:
   light=q.conj(odd[v],-deg[v][3]);lights.append(light)
   two=q.conj(odd[v],deg[v][4],-deg[v][5]);ex=q.thresholds([R(i,v) for i in I],5)
   internal=[q.conj(t,R(i,v)) for i,a,t in ts[v]]
   for r in range(5):q.max(internal,r-1,q.conj(two,ex[r],-ex[r+1]))
  if len(cliques)>=3:q.max(lights,1)
  # Redundant direct budget accelerates tag/zero accounting. For each odd
  # supported saturated vertex count two extra paths, and permit one unit
  # of credit per actual zero membership. Other terms are exact.
  zsat=[z for v in S for z in zeros[v]]
  sp=[odd[v] for v in S for _ in range(2)]
  hp=[deg[v][2*j] for v in I for j in range(1,maxu//2+1)]
  q.max(sp+hp+[-z for z in zsat],sum(size)-n-2*B+len(zsat))
  # A90 total budget plus odd-unit zero requirement and row Hall cap.
  # Use actual site incidence mask, exact n, and odd-site bits to forbid
  # scalar-impossible combinations; no restriction on saturated identities.
  for mask in range(1<<12):
   Rm={(i,j):int(bool(mask>>b&1)) for b,(i,j) in enumerate(arcs)}
   m=[sum(Rm[i,j]*Rm[j,i] for j in I if j!=i) for i in I]
   if sum(m)!=2*B:continue
   a=[sum(Rm[j,i]*(1-Rm[i,j]) for j in I if j!=i) for i in I]
   b=[sum(Rm[i,j] for j in I if j!=i) for i in I]
   if any(b[i]>size[i] or size[i]-b[i]>n or (a[i] and n+4<size[i]+1+min(a[i]+2,5)) for i in I):continue
   pref=[-R(i,j) if Rm[i,j] else R(i,j) for i,j in arcs]
   caps=[]
   for i in I:
    d=10*deficit[i]-2*size[i];g=size[i]-m[i]
    gc=min(g,(d+12*m[i])//14,1 if i in cliques else g)
    bc=0 if m[i]==1 and d<14 else m[i]
    if i in units and m[i]==2:bc=1
    cap=gc+bc
    if i in units and m[i]<=2:cap=min(cap,m[i])
    caps.append(cap)
   for om in range(16):
    D=om.bit_count();Smin=8-D;H=0
    for i in I:
     o=(om>>i)&1
     if i in units:H+=1+o  # paid by site-zero credit for odd p=1
     elif all(j in cliques for j in I if j!=i):
      g=size[i]-m[i];h=(size[i]+deficit[i])//5
      if a[i] or not any((h+mix)%2==o and (g-5*mix==0 or (i not in cliques and g-5*mix>=6)) for mix in range(g//5+1)):H+=1
    if n+2*Smin+H+2*B>sum(size)+sum(caps):q.add(*pref,*[-odd[i] if om>>i&1 else odd[i] for i in I])
 if level<1:return q
 # Exact A48 two-step theorem and partial paired graph constraints.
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
 return q

def solve(profile,B,n,level,root,cadical,checker=None,limit=120,keep=False,fixed_mask=None):
 q=build(profile,B,n,level,fixed_mask=fixed_mask);dat=q.dimacs();root=Path(root);root.mkdir(exist_ok=True,parents=True)
 name=f'{profile}-B{B}-n{n}-l{level}'+('' if fixed_mask is None else f'-m{fixed_mask}');src=root/(name+'.cnf');src.write_bytes(dat);proof=src.with_suffix('.lrat')
 rec={'profile':profile,'B':B,'n':n,'level':level,'fixed_mask':fixed_mask,'vars':len(q.ids),'clauses':len(q.cs),'cnf_sha256':hashlib.sha256(dat).hexdigest()};print('BUILT',json.dumps(rec,sort_keys=True),flush=True)
 args=[cadical,'-q',str(src)] if checker is None else [cadical,'-q','--lrat','--no-binary',str(src),str(proof)]
 try:sol=subprocess.run(args,capture_output=True,text=True,timeout=limit)
 except subprocess.TimeoutExpired:rec['status']='TIMEOUT';return rec
 if sol.returncode==20:
  rec['status']='UNSAT'
  if checker:
   ck=subprocess.run([checker,str(src),str(proof)],capture_output=True,text=True,timeout=max(120,limit))
   if ck.returncode!=0 or 'PASS Lean Std.LRAT' not in ck.stdout:raise RuntimeError(ck.stdout+ck.stderr)
   rec.update(status='LEAN_UNSAT',check=ck.stdout.strip(),lrat_sha256=hashlib.sha256(proof.read_bytes()).hexdigest())
 elif sol.returncode==10:
  rec['status']='SAT_RELAXATION';vals={int(t) for ln in sol.stdout.splitlines() if ln.startswith('v ') for t in ln[2:].split() if int(t)>0}
  model=[k for k,x in q.ids.items() if x in vals and k[0] in ('R','E','F','G','odd','mark','ordinary','outward','dual','pr','hall','dummy')];src.with_suffix('.model.json').write_text(json.dumps(model,separators=(',',':'))+'\n')
 else:rec.update(status='ERROR',code=sol.returncode,output=sol.stdout[-200:]+sol.stderr[-200:])
 if not keep and rec['status'] in ('UNSAT','LEAN_UNSAT'):src.unlink();proof.unlink(missing_ok=True)
 return rec

def main():
 p=argparse.ArgumentParser();p.add_argument('--profile',choices=PROFILES,required=True);p.add_argument('--root',required=True);p.add_argument('--cadical',default='cadical');p.add_argument('--checker');p.add_argument('--cases',required=True,help='B:n comma-separated');p.add_argument('--level',type=int,default=0);p.add_argument('--limit',type=int,default=120);p.add_argument('--workers',type=int,default=1);p.add_argument('--keep',action='store_true');p.add_argument('--mask',type=int);a=p.parse_args()
 cases=[tuple(map(int,x.split(':'))) for x in a.cases.split(',')]
 def job(bn):return solve(a.profile,*bn,a.level,a.root,a.cadical,a.checker,a.limit,a.keep,a.mask)
 with concurrent.futures.ThreadPoolExecutor(max_workers=a.workers) as ex:
  rs=[]
  for x in ex.map(job,cases):print(json.dumps(x,sort_keys=True),flush=True);rs.append(x)
 Path(a.root,'manifest.json').write_text(json.dumps(rs,sort_keys=True,indent=2)+'\n')
if __name__=='__main__':main()
