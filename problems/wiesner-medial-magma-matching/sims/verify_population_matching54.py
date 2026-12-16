#!/usr/bin/env python3
"""Independent matching-cut verifier, extending the previous exact checker."""
import math,json,sys,glob,os,itertools
import numpy as np
import verify_population_ext54 as ext
from verify_population_ext54 import ensure,domain,histograms
import verify_moment54 as base
old_coefficients=ext.coefficients

def coefficients(label,g,H):
 m=len(g);a=19-m;t=label[0]
 if t in ('exacthall','degree'):
  if t=='degree':
   _,z,l,k,U=label;ensure(0<=z<m and 1<=l<=19 and 0<k<a,'invalid degree parameters')
   _,K=old_coefficients(('rankcap',z,l),g,H);ensure(k==K,'invalid degree population bound')
  else:
   w=label[1:-1];U=label[-1];ensure(len(w)==m and all(type(v) is int and 0<=v<=19 for v in w) and sum(w)>=10,'invalid exact Hall anchor')
  ensure(type(U) is int and 0<U<=(1<<m)-1,'invalid exact Hall subset')
  def maxmixed(u):
   idx=[z for z in range(m) if u>>z&1];out=np.full(len(H),m,dtype=np.int64)
   for t0 in range(1<<len(idx)):
    I=[z for j,z in enumerate(idx) if t0>>j&1];J=[z for j,z in enumerate(idx) if not t0>>j&1];v=H[:,I].sum(1)+int((g[:,J].sum(1)>0).sum());out=np.minimum(out,v)
   return out
  I=[z for z in range(m) if U>>z&1];mass=H[:,I].sum(1);d=mass-maxmixed(U);e=mass-m+maxmixed(((1<<m)-1)^U)
  ensure((d>=0).all() and (d<=e).all() and (e<=a).all(),'invalid AA-degree interval')
  if t=='degree':row=(H[:,z]>=l)*d-np.minimum(e,k)
  else:row=(H>=w).all(1)*np.maximum(d-1,0)-(np.minimum(H,w).sum(1)<=9)*(e>0)
  b=0
 elif t=='mixedmatch':
  _,Q,U=label;ensure(type(Q) is int and 0<Q<(1<<m) and type(U) is int and 0<U<(1<<m),'invalid mixed matching rectangle')
  B=[b for b in range(m) if Q>>b&1];I=[z for z in range(m) if U>>z&1];G=g[B];r=np.full(len(H),len(B),dtype=np.int64)
  for t0 in range(1<<len(I)):
   T=[z for j,z in enumerate(I) if t0>>j&1];J=[z for j,z in enumerate(I) if not t0>>j&1];v=H[:,T].sum(1)+int((G[:,J].sum(1)>0).sum());r=np.minimum(r,v)
  row=-r;b=-int(G[:,I].sum())
 elif t=='mixedsupport':
  _,raw=label;W=json.loads(raw);ensure(len(W)==m and all(len(w)==m and all(type(v) is int and abs(v)<=1000 for v in w) for w in W),'invalid mixed support weights')
  row=np.full(len(H),1<<30,dtype=np.int64)
  for sig in itertools.product(*[np.flatnonzero(q).tolist() for q in g]):
   C=[sig.count(z) for z in range(m)];v=-sum(W[b][z] for b,z in enumerate(sig));ok=(H>=C).all(1);row[ok]=np.minimum(row[ok],v)
  ensure((row<1<<30).all(),'mixed signature domain infeasible');b=-sum(int(g[b,z])*W[b][z] for b in range(m) for z in range(m))
 else:return old_coefficients(label,g,H)
 return row.astype(np.int64),int(b)

base.coefficients=coefficients
verify=base.verify

if __name__=='__main__':
 m=int(sys.argv[1]);profiles=np.loadtxt(sys.argv[2],dtype=np.int16).reshape(-1,m,m);allH=histograms(m);ensure(len(allH)==math.comb(19+m-1,m-1) and np.all(allH.sum(1)==19),'histogram generation');done=set();gaps=[]
 for p in sys.argv[3:]:
  if os.path.isdir(p):files=sorted(glob.glob(p+'/*.json'),key=lambda f:int(os.path.basename(f).split('.')[0]));records=(json.load(open(f)) for f in files)
  else:records=(json.loads(l) for l in open(p) if l.strip())
  for rec in records:
   if 'cert' not in rec and not rec.get('empty'):continue
   i=rec['i'];ensure(type(i) is int and 1<=i<=len(profiles),'invalid profile index');ensure(i not in done,'duplicate certified profile');g=profiles[i-1];H=domain(g,allH);gap=verify(g,H,rec);done.add(i);gaps.append(gap);print(i,gap,flush=True)
 print('CERTIFIED',len(done),'of',len(profiles),'minimum',min(gaps) if gaps else None,file=sys.stderr)
