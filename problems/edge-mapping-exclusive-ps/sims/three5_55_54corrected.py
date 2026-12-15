#!/usr/bin/env python3
"""Necessary projections for three-site intrinsic K=5. See proof note for bridges."""
from itertools import combinations, permutations,product
from pathlib import Path
import argparse,subprocess,hashlib,json,concurrent.futures,sys
from sparse18 import CNF
from three_ledger55 import cases as ledgers
ARCS=tuple((a,b) for a in range(3) for b in range(3) if a!=b)
PROFILES=((4,4,2),(4,3,3),(4,4,7),(4,3,8),(4,4,12),(4,8,8))
DEFICITS=((1,1,3),(1,2,2),(1,1,3),(1,2,2),(1,1,3),(1,2,2))
def canonical(mask,qs,ks):
 return min(sum(1<<ARCS.index((p[i],p[j])) for b,(i,j) in enumerate(ARCS) if mask>>b&1) for p in permutations(range(3)) if all((qs[i],ks[i])==(qs[p[i]],ks[p[i]]) for i in range(3)))
def allcases(profiles):
 from collections import defaultdict
 d=defaultdict(list)
 for pid in profiles:
  qs,ks=PROFILES[pid],DEFICITS[pid]
  for mask,row in ledgers(qs,ks):
   if canonical(mask,qs,ks)==mask:d[pid,mask,row[4]].append(row)
 return dict(sorted(d.items()))
def build(pid,mask,n,rows,level=1):
 q=CNF();S=list(range(3));P=list(range(3,3+n));W=S+P
 qs,ks=PROFILES[pid],DEFICITS[pid];hs=[(x+k)//5 for x,k in zip(qs,ks)]
 arcs={e for k,e in enumerate(ARCS) if mask>>k&1};mutual={tuple(sorted(e)) for e in arcs if e[::-1] in arcs};B=len(mutual)
 V=W+list(range(3+n,3+n+2*B));T=q.true;Z=-T
 out={i:[j for j in S if (i,j) in arcs] for i in S};inc={i:[j for j in S if (j,i) in arcs] for i in S}
 def R(a,b):
  if a>=3 or a==b or b not in W:return Z
  if b<3:return T if (a,b) in arcs else Z
  return q.v(('R',a,b))
 def E(a,b):return Z if a==b else q.v(('E',*sorted((a,b))))
 def F(a,b,c):return Z if len({a,b,c})<3 else q.v(('F',*sorted((a,b)),c))
 def G(a,b,c):return Z if len({a,b,c})<3 else q.v(('G',a,*sorted((b,c))))
 def Q(a,b):return q.conj(E(a,b),-R(a,b))
 def Tag(i,a,v):return q.conj(R(i,a),-R(a,i),F(i,a,v))
 def tags(v):return [Tag(i,a,v) for i in S for a in W if a!=i and a!=v]
 def Pa(v,a,b):return q.conj(F(a,b,v),Q(a,v),Q(b,v),Q(a,b),Q(b,a),E(v,a),E(v,b)) if len({v,a,b})==3 else Z
 def red(i,a,v):return q.conj(Tag(i,a,v),q.disj(*[q.conj(F(i,a,b),F(a,v,b)) for b in W if b not in (i,a,v)]))
 for i in S:q.exact([R(i,a) for a in P],qs[i]-len(out[i]))
 for a,b in zip(P,P[1:]):
  for x in range(8):
   for y in range(x):q.add(*[-R(i,a) if x>>i&1 else R(i,a) for i in S],*[-R(i,b) if y>>i&1 else R(i,b) for i in S])
 for a,b in combinations(V,2):
  e=E(a,b);q.add(-R(a,b),e);q.add(-R(b,a),e)
  fs=[F(a,b,c) for c in V if c not in (a,b)]
  for f in fs:q.add(-f,e)
  q.max(fs,2);q.min(fs,2,q.disj(R(a,b),R(b,a)))
  for c in V[len(W):]:q.add(-Tag(a,b,c));q.add(-Tag(b,a,c))
 for a in V:
  vs=[b for b in V if b!=a]
  for b,c in combinations(vs,2):
   g=G(a,b,c);f,h=F(a,b,c),F(a,c,b)
   q.add(-g,Q(a,b));q.add(-g,Q(a,c));q.add(-g,f,h);q.add(-g,-f,-h)
   q.add(-Q(a,b),-f,g);q.add(-Q(a,c),-h,g)
   if a in S and hs[a]==1:q.add(-R(a,b),-R(a,c),f,h)
   if a in S and qs[a]==4 and not out[a]:q.add(-R(a,b),-R(a,c),-f,-h)
  for b,c,d in combinations(vs,3):
   x,y,z=G(a,b,c),G(a,b,d),G(a,c,d)
   q.add(-x,-y,z);q.add(-x,-z,y);q.add(-y,-z,x)
  for b in vs:
   gs=[G(a,b,c) for c in vs if c!=b];q.max(gs,4)
   ins=[q.conj(G(a,b,c),F(a,c,b)) for c in vs if c!=b]
   outs=[F(a,b,c) for c in vs if c!=b];q.max(ins,2)
   gt=q.thresholds(gs,4);it=q.thresholds(ins,2);ot=q.thresholds(outs,2)
   for k in (3,4):q.add(-gt[k],it[k-2]);q.add(-gt[k],ot[k-2])
 for i in S:
  vs=[a for a in W if a!=i];h=hs[i];k=ks[i];size=qs[i]
  if size in (4,8):
   for b in vs:q.add(-R(i,b),*[q.conj(R(i,c),F(i,c,b)) for c in vs if c!=b])
  external=[q.conj(R(i,a),-R(i,b),F(i,a,b)) for a in vs for b in V if b not in (i,a)]
  missed=[q.conj(R(i,a),-E(i,b),F(i,a,b)) for a in vs for b in V if b not in (i,a)]
  reciprocal=[q.conj(R(i,a),R(i,b),F(i,a,b),F(i,b,a)) for a,b in combinations(vs,2)]
  q.max(external+reciprocal,10*k-2*size)
  q.max(external+missed+reciprocal+reciprocal,4*k)
  cross={a:[q.conj(Q(i,b),F(i,a,b)) for b in V if b not in (i,a)] for a in vs}
  if h>1:
   zcap=min(4*k,10*k-2*size)
   counts={a:q.thresholds(cross[a],2)[1:] for a in vs}
   for l in range(h+1,min(size,h+1+zcap//5)+1):
    for subset in combinations(vs,l):
     lits=[-R(i,a) for a in subset]+[F(i,a,b) for a,b in permutations(subset,2)]
     need=5*(l-h)
     if need>zcap:q.add(*lits)
     else:q.min([x for a in subset for x in counts[a]],need,q.conj(*[-x for x in lits]))
   for subset in combinations(vs,5):q.add(*[-R(i,a) for a in subset],*[-q.disj(F(i,a,b),F(i,b,a)) for a,b in combinations(subset,2)])
 for a,b in mutual:
  if hs[a]==hs[b]==1:
   for v in P:q.add(-R(a,v),-R(b,v),F(a,b,v))
 odd={a:q.v(('odd',a)) for a in W};q.min(list(odd.values()),7)
 deg={};light={};evenone={}
 maxsat=2*sum(qs)-4*B-2*(n-1)-2*max(0,7-3-1)-2*min(sum(r[1]) for r in rows)
 maxsat=max(4,maxsat)
 for a in W:
  lim=maxsat if a in P else 2*max(r[1][a] for r in rows)
  d=deg[a]=q.thresholds(tags(a),lim+1)
  q.add(-d[lim+1])
  for k in range(1,lim,2):q.add(-d[k],d[k+1])
  if a in P:
   q.add(d[2]);q.add(-odd[a],d[4]);light[a]=q.conj(odd[a],d[4],-d[5]) if lim>=5 else odd[a]
   evenone[a]=q.conj(-odd[a],d[2],-d[3])
 os=q.thresholds([odd[v] for v in P],n+1);ls=q.thresholds(list(light.values()),n+1)
 lm={i:q.thresholds([q.conj(light[v],R(i,v)) for v in P],n+1) for i in S}
 gates=[]
 for ix,(Dbits,p,Sodd,L,nn,lows,highs,BB) in enumerate(rows):
  g=q.v(('ledger',ix));gates.append(g)
  for i in S:
   q.add(-g,odd[i] if Dbits[i] else -odd[i]);q.add(-g,deg[i][2*p[i]]);q.add(-g,-deg[i][2*p[i]+1]);q.add(-g,lm[i][lows[i]]);q.add(-g,-lm[i][highs[i]+1])
  q.add(-g,os[Sodd]);q.add(-g,-os[Sodd+1]);q.add(-g,ls[L]);q.add(-g,-ls[L+1])
 q.add(*gates)
 marks={}
 for i in S:
  if qs[i]!=4:continue
  if not out[i]:elig=T
  elif len(out[i])==1 and (out[i][0],i) not in arcs:
   j=out[i][0];js=[q.conj(R(i,a),F(i,a,j)) for a in P];ds=q.thresholds(js,2);elig=q.conj(ds[1],-ds[2])
  else:elig=Z
  ms=[]
  for v in P:
   m=q.v(('mark',i,v));marks[i,v]=m;ms.append(m);q.add(-m,elig);q.add(-m,R(i,v));q.add(-m,-light[v]);high=[]
   for a in W:
    if a in (i,v):continue
    outs=[q.conj(R(i,b),F(i,a,b)) for b in W if b not in (i,a)]
    high.append(q.conj(Tag(i,a,v),q.thresholds(outs,2)[2]))
   q.min(high,2,m)
  q.exact(ms,1,elig)
 for v in P:
  mt=q.thresholds([m for (i,w),m in marks.items() if w==v],3)
  zero=[q.conj(R(i,v),-q.disj(*[Tag(i,a,v) for a in W if a not in (i,v)])) for i in S]
  ct=q.thresholds(tags(v)+zero,10)
  for k in range(1,3):q.min(tags(v),2*k,mt[k]);q.add(-mt[k],-odd[v],ct[4+2*k])
 for v in P:
  lightv=light[v];one=evenone[v];rr=q.thresholds([R(i,v) for i in S],4)
  ts=[(i,a,Tag(i,a,v)) for i in S for a in W if a not in (i,v) and Tag(i,a,v)!=Z]
  for (i,a,t),(j,b,u) in combinations(ts,2):
   g=q.conj(one,t,u)
   if a==b:q.add(-g);continue
   for r in range(4):
    gate=q.conj(g,rr[r],-rr[r+1]);q.add(-gate,G(v,a,b) if r%2 else -G(v,a,b))
    q.exact([q.conj(R(h,v),G(v,a,h)) for h in S],r//2,gate)
    if r%2==0:q.exact([q.conj(R(h,v),G(v,b,h)) for h in S],r//2,gate)
    else:
     for h,l in combinations(S,2):q.add(-gate,-R(h,v),-R(l,v),G(v,a,h),G(v,a,l),G(v,h,l))
  exc=q.v(('singleton_exception',v));normal=q.conj(lightv,-exc);q.add(-exc,lightv);q.add(-exc,rr[3])
  if level>=4:q.add(-exc)
  for i,j in combinations(S,2):
   q.add(-exc,G(v,i,j));q.add(-normal,R(i,v),R(j,v),G(v,i,j))
   q.add(-normal,-R(i,v),R(j,v),-G(v,i,j));q.add(-normal,R(i,v),-R(j,v),-G(v,i,j))
  for i in S:
   q.add(-normal,R(i,v),*[red(i,a,v) for a in P if a!=v])
   q.add(-normal,R(i,v),E(v,i))
  for i,a,t in ts:
   q.add(-lightv,-t,-T if a in S else T)
   q.add(-normal,-R(i,v),-red(i,a,v))
   for j in S:
    q.add(-normal,-t,R(j,v),-G(v,j,a))
    q.add(-exc,-t,G(v,j,a))
   q.add(-exc,-t,F(i,v,a))
   for b in V:
    if b not in (a,v):q.add(-exc,-t,-Pa(v,a,b))
  for a in W:
   if a==v:continue
   ats=[Tag(i,a,v) for i in S if i!=a]
   q.max(ats,1,normal)
   q.min(ats,2,q.conj(exc,q.disj(*ats)))
 if level>=1:
  for v in V:
   vs=[a for a in V if a!=v]
   for a in vs:
    ps=[Pa(v,a,b) for b in vs if b!=a];ts=[Tag(i,a,v) for i in S if i not in (a,v)]
    q.max(ps+ts,2);gg=[G(a,v,b) for b in vs if b!=a];q.min(ps+ts,2,q.thresholds(gg,4)[4])
   for a,b in combinations(vs,2):p=Pa(v,a,b);q.add(-p,-F(v,a,b));q.add(-p,-F(v,b,a))
   for a,b,c in combinations(vs,3):q.add(-Pa(v,a,b),-Pa(v,b,c),-Pa(v,c,a))
   for a,b,c,d in combinations(vs,4):
    for x,y,z in ((b,c,d),(b,d,c),(c,b,d)):q.add(-Pa(v,a,x),-Pa(v,x,y),-Pa(v,y,z),-Pa(v,z,a))
   for b in vs:
    for a,c in combinations([x for x in vs if x!=b],2):
     p=q.conj(Pa(v,a,b),Pa(v,b,c));f=F(a,b,c);h=F(b,c,a)
     q.add(-p,f,h);q.add(-p,-f,-h)
     for x,y,fl in ((a,c,f),(c,a,h)):
      o=F(v,x,y);t=Tag(y,x,v);g=q.conj(p,fl);q.add(-g,o,t);q.add(-g,-o,-t);q.add(-g,-F(v,y,x))
      for z in vs:
       if z not in (x,b):q.add(-g,-t,-Pa(v,x,z))
      if v in S and y in P:q.add(-g,-o,-R(v,x),-R(v,y),-light[y])
 if level>=2:
  # A128/A36 blue other endpoint and red reverse-pairing laws.
  for v in W:
   for i in S:
    if i==v:continue
    for a in W:
     if a in (i,v):continue
     t=Tag(i,a,v)
     if t==Z:continue
     rd=red(i,a,v)
     for b in W:
      if b in (i,a,v):continue
      z=q.conj(t,F(i,a,b),-F(a,v,b))
      q.add(-z,Pa(v,a,b),Tag(b,a,v))
      if v in P:
       q.add(-z,-evenone[v],Pa(v,a,b))
       q.add(-z,-light[v],q.v(('singleton_exception',v)),Pa(v,a,b))
       for j in S:
        if j==b:continue
        q.add(-z,-light[v],q.v(('singleton_exception',v)),R(j,v),G(v,j,b))
        q.add(-z,-light[v],q.v(('singleton_exception',v)),-R(j,v),-G(v,j,b))
     for p in V:
      if p in (i,a,v):continue
      z=q.conj(rd,Pa(v,a,p));q.add(-z,F(a,p,i));q.add(-z,Pa(i,a,p))
      if v in P:
       q.add(-z,-F(p,v,i),Pa(i,p,v));q.add(-z,-F(p,v,i),F(v,p,i))
       q.add(-z,-F(p,i,v),R(i,p),Pa(v,p,i));q.add(-z,-F(p,i,v),R(i,p),F(i,p,v))
       q.add(-z,-F(p,i,v),-R(i,p),red(i,p,v))
       q.add(-z,-evenone[v],F(p,v,i))
     if v in P:
      q.add(-rd,-evenone[v],E(v,i));q.add(-rd,-evenone[v],-G(v,i,a))
 if level>=3:
  for v in P:
   one=evenone[v];normal=q.conj(light[v],-q.v(('singleton_exception',v)))
   tsource={a:q.disj(*[Tag(i,a,v) for i in S if i!=a]) for a in W if a!=v}
   redtags=[red(i,a,v) for i in S for a in W if a not in (i,v)]
   q.max(redtags,1,one)
   for a,b in combinations(tsource,2):
    g=q.conj(tsource[a],tsource[b]);p=Pa(v,a,b)
    q.add(-one,-g,-p);q.add(-normal,-g,-p)
    for c in V:
     if c not in (v,a,b):q.add(-one,-g,-Pa(v,a,c),-Pa(v,b,c))
 if level>=4:
  for v in P:
   norm=light[v]
   src={a:q.disj(*[Tag(i,a,v) for i in S if i!=a]) for a in W if a!=v}
   outer={a:q.disj(src[a],R(a,v)) for a in src}
   for a,b,c in combinations(outer,3):q.add(-norm,-outer[a],-outer[b],-outer[c],G(v,a,b),G(v,a,c),G(v,b,c))
   bluepartners={b:[] for b in W if b!=v}
   for i in S:
    for a in W:
     if a in (i,v):continue
     t=Tag(i,a,v)
     if t==Z:continue
     for b in W:
      if b in (i,a,v):continue
      z=q.conj(t,F(i,a,b),-F(a,v,b));bluepartners[b].append(z)
      if hs[i]==1:q.add(-norm,-z,-R(i,v),-R(i,b),R(b,i))
      for c in outer:
       if c==b:q.add(-norm,-z,-outer[c])
       else:q.add(-norm,-z,-outer[c],-G(v,b,c))
   bp={b:q.disj(*zs) for b,zs in bluepartners.items()}
   for b,d in combinations(bp,2):q.add(-norm,-bp[b],-bp[d],G(v,b,d))
 if level>=6:
  ords={};anoms={};sinks={};single={};redtags={};ordinary={}
  for v in W:
   for a in W:
    if a==v:continue
    single[v,a]=q.thresholds([Tag(i,a,v) for i in S if i not in (a,v)],2)[2]
  for i in S:
   for a in W:
    if a==i:continue
    good=q.conj(R(i,a),-R(a,i))
    if good==Z:continue
    o=q.v(('ordinary_source',i,a));an=q.v(('anomaly_source',i,a));sk=q.v(('sink_source',i,a));ords[i,a]=o;anoms[i,a]=an;sinks[i,a]=sk
    q.add(-good,o,an,sk)
    for t in (o,an,sk):q.add(-t,good)
    q.max([o,an,sk],1)
    for v in W:
     if v in (i,a):continue
     rd=red(i,a,v);redtags[i,a,v]=rd;ot=q.conj(rd,o);ordinary[i,a,v]=ot
     q.add(-rd,-an,single[v,a]);q.add(-ot,-single[v,a])
     if v in P:
      q.add(-rd,-evenone[v],o)
      companions=[q.conj(Pa(v,a,p),R(i,p),F(p,i,v)) for p in V if p not in (i,a,v)]
      q.add(-rd,-R(i,v),o,single[v,a],*companions)
     for p in V:
      if p in (i,a,v):continue
      z=q.conj(rd,Pa(v,a,p));q.add(-z,-F(p,v,i),R(v,p),o);q.add(-z,-F(p,i,v),-o);q.add(-z,-R(v,p),-o)
     q.add(-rd,deg[i][1],R(i,v))
  for (i,a,v),ot in ordinary.items():
   if v in S and (v,a) in sinks:q.add(-ot,-R(v,a),sinks[v,a])
  for i in S:
   ss=[x for (j,a),x in sinks.items() if j==i];aa=[x for (j,a),x in anoms.items() if j==i];kap=1 if hs[i]==1 else 2
   st=q.thresholds(ss,len(ss));at=q.thresholds(aa,len(aa))
   for k in range(1,len(ss)+1):
    need=2*((k+kap-1)//kap);q.add(-st[k],deg[i][need] if need<len(deg[i]) else Z)
   for k in range(1,len(aa)+1):
    need=2*((k+1)//2);q.add(-at[k],deg[i][need] if need<len(deg[i]) else Z)
   for v in P:
    q.add(-light[v],R(i,v),*[q.conj(rd,sinks[i,a]) for (j,a,w),rd in redtags.items() if j==i and w==v])
  for v in W:
   ts=[ot for (i,a,w),ot in ordinary.items() if w==v]+[x for (w,a),x in single.items() if w==v]
   dt=q.thresholds(ts,min(len(ts),len(deg[v])//2+1))
   for k in range(1,len(dt)):q.add(-dt[k],deg[v][2*k] if 2*k<len(deg[v]) else Z)

 if level>=7:
  # Exact colour type partition and A11 path capacity identity.
  ctags={key:[] for key in redtags};cpairs={}
  for i in S:
   for v in W:
    if i==v:continue
    for a,b in combinations([a for a in W if a not in (i,v)],2):
     x=(i,a,v);y=(i,b,v)
     cp=q.conj(redtags.get(x,Z),redtags.get(y,Z),Pa(v,a,b))
     if cp!=Z:
      cpairs[i,a,b,v]=cp;ctags[x].append(cp);ctags[y].append(cp)
  dual={};outward={}
  for (i,a,v),rd in redtags.items():
   dt=[]
   if v in S:
    for b in W:
     if b in (i,a,v):continue
     x=q.conj(rd,Pa(v,a,b),R(v,b),F(b,v,i))
     q.add(-x,redtags.get((v,b,i),Z))
     dt.append(x)
   dt=dual[i,a,v]=q.disj(*dt)
   ct=q.disj(*ctags[i,a,v]);ot=ordinary[i,a,v];st=q.conj(rd,single[v,a])
   q.max([dt,ct,ot,st],1)
   outt=outward[i,a,v]=q.conj(rd,-dt,-ct,-ot,-st)
   # A54: an anomalous target i need only be GOOD at v, not nonresidual at v.
   # A11 unit-path-profiles explicitly permits outgoing-only site targets in R_v.
   q.add(-outt,sinks[i,a]);q.add(-outt,E(i,v));q.add(-outt,-R(i,v))
   q.add(-outt,-F(v,a,i));q.add(-outt,-F(v,i,a))
   q.add(-ot,E(i,v));q.add(-ot,-R(v,i));q.add(-ot,-G(v,a,i))
   if v in P:
    q.add(-outt,-evenone[v]);q.add(-dt,-evenone[v]);q.add(-ct,-evenone[v]);q.add(-st,-evenone[v])
   for b in V:
    if b in (i,a,v):continue
    z=q.conj(rd,Pa(v,a,b),F(b,i,v),-R(i,b))
    q.add(-z,outt)
  for v in W:
   for a in W:
    if a==v:continue
    q.exact([redtags.get((i,a,v),Z) for i in S if i not in (a,v)],1,single[v,a])
   load=[x for (i,a,w),x in ordinary.items() if w==v]+[x for (i,a,w),x in dual.items() if w==v]+[x for (i,a,b,w),x in cpairs.items() if w==v]+[x for (w,a),x in single.items() if w==v]
   if v in S:
    load += [x for (i,a,w),x in outward.items() if i==v]+[x for (i,a,b,w),x in cpairs.items() if i==v]
   pmax=(len(deg[v])-1)//2
   dt=q.thresholds(load,pmax+1);q.add(-dt[pmax+1])
   for k in range(1,pmax+1):
    q.add(-dt[k],deg[v][2*k]);q.add(dt[k],-deg[v][2*k])
  # A55 zero membership bound extends to all good residual leaves.
  zeros={}
  for i in S:
   mi=sum((i,j) in arcs and (j,i) in arcs for j in S if i!=j)
   for v in W:
    if i==v:continue
    zero=zeros[i,v]=q.conj(R(i,v),-R(v,i),-q.disj(*[Tag(i,a,v) for a in W if a not in (i,v)]))
    q.min([q.conj(R(i,a),q.disj(F(i,a,v),F(i,v,a))) for a in W if a not in (i,v)],3,R(i,v))
    q.add(-zero,*[F(i,h,v) for h in S if h!=i and (i,h) in arcs and (h,i) in arcs and h!=v])
   q.max([x for (j,v),x in zeros.items() if i==j],mi)
  for v in P:
   q.add(-light[v],*[zeros[i,v] for i in S])
   q.exact([x for (i,a,w),x in ordinary.items() if w==v],2,light[v])
   q.exact([x for (i,a,w),x in redtags.items() if w==v],1,evenone[v])
   for i in S:
    outs=[x for (j,a,w),x in outward.items() if j==i and w==v]
    q.exact(outs,1,q.conj(light[v],-R(i,v)))
    q.max(outs,0,q.conj(light[v],R(i,v)))
    ots=[x for (j,a,w),x in ordinary.items() if j==i and w==v]
    db=q.conj(light[v],q.thresholds(ots,2)[2])
    q.add(-db,deg[i][4] if len(deg[i])>4 else Z)
    # Two ordinary arrivals force another outward red recipient via an RR sink.
    q.add(-db,*[x for (j,a,w),x in outward.items() if j==i and w!=v])
 if level>=8:
  # A128 split theorem and A36 virtual marks.
  virtual={}
  for i in S:
   if qs[i]!=8:continue
   vs=[a for a in W if a!=i]
   ext=[q.conj(R(i,a),-R(i,b),F(i,a,b)) for a in vs for b in V if b not in (i,a)]
   rec=[q.conj(R(i,a),R(i,b),F(i,a,b),F(i,b,a)) for a,b in combinations(vs,2)]
   split=q.thresholds(ext+rec,2)[2]
   sides={a:q.v(('split_side55',i,a)) for a in vs}
   for s in (0,1):
    mem={a:q.conj(R(i,a),sides[a] if s else -sides[a]) for a in vs}
    q.exact(list(mem.values()),4,split)
    eligible=q.conj(split,*[-mem[a] for a in vs if a in S])
    for a,b in combinations(vs,2):
     q.add(-split,-mem[a],-mem[b],F(i,a,b),F(i,b,a))
     q.add(-eligible,-mem[a],-mem[b],-F(i,a,b),-F(i,b,a))
    hi={a:q.conj(mem[a],q.thresholds([q.conj(mem[b],F(i,a,b)) for b in vs if b!=a],2)[2]) for a in vs}
    distinguished=[]
    for v in P:
     d=q.conj(eligible,mem[v],q.thresholds([q.conj(hi[a],F(i,a,v)) for a in vs if a!=v],2)[2])
     distinguished.append(d)
     m=virtual[i,s,v]=q.conj(d,-q.disj(*[q.conj(R(i,a),-mem[a],F(i,a,v)) for a in vs if a!=v]))
     q.add(-m,-light[v])
    q.exact(distinguished,1,eligible)
  for v in P:
   ms=[m for (i,w),m in marks.items() if w==v]+[m for (i,s,w),m in virtual.items() if w==v]
   mt=q.thresholds(ms,4);q.add(-mt[4])
   zs=[zeros[i,v] for i in S];ct=q.thresholds(tags(v)+zs,10)
   for k in range(1,4):
    q.min(tags(v),2*k,mt[k]);q.add(-mt[k],-odd[v],ct[4+2*k])
 return q

def solve_case(key,rows,root,cadical,checker=None,limit=120,level=1,keep=False):
 pid,mask,n=key;q=build(pid,mask,n,rows,level);dat=q.dimacs();root=Path(root);root.mkdir(exist_ok=True,parents=True)
 src=root/f'p{pid}m{mask}n{n}l{level}.cnf';src.write_bytes(dat);proof=src.with_suffix('.lrat')
 args=[cadical,'-q',str(src)] if checker is None else [cadical,'-q','--lrat','--no-binary',str(src),str(proof)]
 rec={'pid':pid,'mask':mask,'n':n,'level':level,'rows':len(rows),'vars':len(q.ids),'clauses':len(q.cs),'cnf_sha256':hashlib.sha256(dat).hexdigest()}
 try:sol=subprocess.run(args,capture_output=True,text=True,timeout=limit)
 except subprocess.TimeoutExpired:rec['status']='TIMEOUT';return rec
 if sol.returncode==20:
  rec['status']='UNSAT'
  if checker:
   ck=subprocess.run([checker,str(src),str(proof)],capture_output=True,text=True,timeout=limit)
   if ck.returncode or 'PASS Lean Std.LRAT' not in ck.stdout:raise RuntimeError(ck.stdout+ck.stderr)
   rec.update(status='LEAN_UNSAT',check=ck.stdout.strip(),lrat_sha256=hashlib.sha256(proof.read_bytes()).hexdigest())
 elif sol.returncode==10:
  rec['status']='SAT_RELAXATION';vals={int(t) for ln in sol.stdout.splitlines() if ln.startswith('v ') for t in ln[2:].split() if int(t)>0};src.with_suffix('.model.json').write_text(json.dumps([k for k,x in q.ids.items() if x in vals and k[0] in ('R','E','F','G','odd','mark','ledger','singleton_exception')]))
 else:rec.update(status='ERROR',code=sol.returncode,output=sol.stdout[-200:]+sol.stderr[-200:])
 if not keep and rec['status'] in ('UNSAT','LEAN_UNSAT'):src.unlink();proof.unlink(missing_ok=True)
 return rec

def main():
 p=argparse.ArgumentParser();p.add_argument('--root',default='three5-out');p.add_argument('--cadical',default='cadical');p.add_argument('--checker');p.add_argument('--profiles',default='0,1,2,3,4,5');p.add_argument('--limit',type=int,default=120);p.add_argument('--workers',type=int,default=1);p.add_argument('--level',type=int,default=1);p.add_argument('--keep',action='store_true');p.add_argument('--keys');a=p.parse_args();d=allcases(tuple(map(int,a.profiles.split(','))))
 if a.keys:d={k:v for k,v in d.items() if ':'.join(map(str,k)) in a.keys.split(',')}
 print('cases',len(d),'ledgers',sum(map(len,d.values())),flush=True)
 def job(k):return solve_case(k,d[k],a.root,a.cadical,a.checker,a.limit,a.level,a.keep)
 rs=[]
 with concurrent.futures.ThreadPoolExecutor(max_workers=a.workers) as ex:
  for r in ex.map(job,d):print(json.dumps(r,sort_keys=True),flush=True);rs.append(r)
 Path(a.root).mkdir(exist_ok=True,parents=True);Path(a.root,'manifest.json').write_text(json.dumps(rs,sort_keys=True,separators=(',',':'))+'\n')
 if a.checker and any(r['status']!='LEAN_UNSAT' for r in rs):sys.exit(1)
if __name__=='__main__':main()
