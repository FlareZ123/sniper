#!/usr/bin/env python3
"""Six necessary projected CNFs for sparse B=0 masks 10,18,20.
The final case has one rigorously derived hidden-group closure clause.
Requires bundled CaDiCaL 2.1.2 and the repository's Lean Std LRAT checker.
See ../im-results/two-clean-support56-agent74.md for graph necessity.
"""
from itertools import combinations, permutations, product
from collections import Counter
from pathlib import Path
import argparse,subprocess,time,hashlib,json

class CNF:
 def __init__(self): self.ids={}; self.cs=[]; self.true=self.v(('true',));self.cs.append((self.true,))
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
 def thresholds(self,xs,k):
  # Return literals for >=1,...,>=k, exact recurrence.
  prev=[self.true]+[-self.true]*k
  for x in xs:
   prev=[self.true]+[self.disj(prev[j],self.conj(x,prev[j-1])) for j in range(1,k+1)]
  return [self.true]+prev[1:]+[-self.true]
 def exact(self,xs,k,gate=None):
  ts=self.thresholds(xs,k+1);g=-gate if gate else -self.true
  self.add(g,ts[k]);self.add(g,-ts[k+1])
 def max(self,xs,k,gate=None):
  if len(xs)<=k:return
  g=-gate if gate else -self.true
  self.add(g,-self.thresholds(xs,k+1)[k+1])
 def min(self,xs,k,gate=None):
  g=-gate if gate else -self.true
  self.add(g,self.thresholds(xs,k)[k])
 def dimacs(self):return (f'p cnf {len(self.ids)} {len(self.cs)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in self.cs)).encode()

ARCS={10:((0,2),(1,0)),18:((0,2),(1,2)),20:((0,3),(1,2))}

def build(mask,n,mode='full'):
 q=CNF();V=list(range(4+n));P=V[4:];sites=V[:4];T=q.true;F0=-T
 def R(a,b):
  if a>=4 or a==b:return F0
  if b<4:return T if (a,b) in ARCS[mask] else F0
  return q.v(('R',a,b))
 def E(a,b):return F0 if a==b else q.v(('E',*sorted((a,b))))
 def F(a,b,c):return F0 if len({a,b,c})<3 else q.v(('F',*sorted((a,b)),c))
 def G(a,b,c):return F0 if len({a,b,c})<3 else q.v(('G',a,*sorted((b,c))))
 def Q(a,b):return q.conj(E(a,b),-R(a,b))
 def Tag(a,b,c):return q.conj(F(a,b,c),q.disj(R(a,b),R(b,a)))
 for a in sites:q.exact([R(a,b) for b in P],3 if a<2 else 4)
 # Symmetry: sort saturated membership columns by their 4-bit masks.
 for a,b in zip(P,P[1:]):
  for x in range(16):
   for y in range(x):
    q.add(*[-R(i,a) if x>>i&1 else R(i,a) for i in sites],*[-R(i,b) if y>>i&1 else R(i,b) for i in sites])
 for a,b in combinations(V,2):
  e=E(a,b);q.add(-R(a,b),e);q.add(-R(b,a),e)
  fs=[F(a,b,c) for c in V if c not in (a,b)]
  for f in fs:q.add(-f,e)
  q.max(fs,2)
  q.min(fs,2,q.disj(R(a,b),R(b,a)))
 for a in V:
  W=[b for b in V if b!=a]
  for b,c in combinations(W,2):
   g=G(a,b,c);f,h=F(a,b,c),F(a,c,b)
   q.add(-g,Q(a,b));q.add(-g,Q(a,c))
   q.add(-g,f,h);q.add(-g,-f,-h)
   q.add(-Q(a,b),-f,g);q.add(-Q(a,c),-h,g)
   q.add(-R(a,b),-R(a,c),f,h)
   # Every pair within a residual clique has a conflict. For clean rows,
   # the tournament lemma gives exactly one direction.
   if a in (2,3):q.add(-R(a,b),-R(a,c),-f,-h)
  for b,c,d in combinations(W,3):
   x,y,z=G(a,b,c),G(a,b,d),G(a,c,d)
   q.add(-x,-y,z);q.add(-x,-z,y);q.add(-y,-z,x)
  for b in W:
   gs=[G(a,b,c) for c in W if c!=b]
   q.max(gs,4)
   # In a projected part of a regular K5, both indegree and outdegree <=2.
   # The outgoing condition already follows from the edge image size.
   ins=[q.conj(G(a,b,c),F(a,c,b)) for c in W if c!=b]
   outs=[F(a,b,c) for c in W if c!=b]
   q.max(ins,2)
   gt=q.thresholds(gs,4);it=q.thresholds(ins,2);ot=q.thresholds(outs,2)
   for k in (3,4):q.add(-gt[k],it[k-2]);q.add(-gt[k],ot[k-2])
  if a<4:
   for b in W:
    # Positive internal indegree in residual K4.
    q.add(-R(a,b),*[q.conj(R(a,c),F(a,c,b)) for c in W if c!=b])
 # tag counts, parities, counterexample O>=6, and per-site/recipient bounds.
 odd={a:q.v(('odd',a)) for a in V}
 q.min(list(odd.values()),6)
 deg={}
 for a in V:
  tags=[Tag(b,c,a) for b,c in combinations([x for x in V if x!=a],2)]
  deg[a]=q.thresholds(tags,10)
  d=deg[a]
  q.add(d[2]);q.add(-odd[a],d[4]);q.add(-d[9])
  # explicitly exclude all odd degrees in range (degree 1 impossible)
  for j in (3,5,7):q.add(-d[j],d[j+1])
 # clean/eligible near-clean marked center selection
 marks={}
 for i in sites:
  if i<2:
   j=ARCS[mask][i][1]
   js=[q.conj(R(i,a),F(i,a,j)) for a in P]
   d=q.thresholds(js,2)
   # Eligible iff exactly one incoming hit at the unique site leaf.
   elig=q.conj(d[1],-d[2])
  else:elig=T
  ms=[]
  for v in P:
   m=q.v(('mark',i,v));marks[i,v]=m;ms.append(m)
   q.add(-m,elig);q.add(-m,R(i,v))
   # At least two sources of internal outdegree two point to v.
   high=[]
   for a in V:
    if a in (i,v):continue
    out=[q.conj(R(i,b),F(i,a,b)) for b in V if b not in (i,a)]
    hi=q.conj(R(i,a),F(i,a,v),q.thresholds(out,2)[2]);high.append(hi)
   q.min(high,2,m)
  q.exact(ms,1,elig)
 for v in P:
  mt=q.thresholds([marks[i,v] for i in sites],4);d=deg[v]
  for k in range(1,5):
   q.add(-mt[k],d[2*k]);q.add(-mt[k],-odd[v],d[4+2*k] if 4+2*k<len(d)-1 else F0)
 # Explicit site tags bound and correct aggregate deductions, useful for solver.
 D=q.thresholds([odd[a] for a in sites],4)
 q.add(D[2]);q.add(-D[4]);
 if mask in (10,18):q.add(-D[3])
 # D=2: U=12, all site counts are minimal; S=4.
 for a in sites:
  q.add(D[3],-odd[a],-deg[a][5]);q.add(D[3],odd[a],-deg[a][3])
 S=q.thresholds([odd[a] for a in P],5)
 q.add(D[3],S[4]);q.add(D[3],-S[5]);q.add(-D[3],S[3]);q.add(-D[3],-S[4])
 # For u=2 recipient with a mark, all tags come from this center, so
 # positive internal indegree means that center is its only residual membership.
 for v in P:
  for i in sites:
   for j in sites:
    if i!=j:q.add(-marks[i,v],deg[v][3],-R(j,v))
 # Same-group triangle projection is already implicit through common physical F.
 return q,(R,E,F,G,Tag,odd,marks,deg)

def clause(q,aux,cert,n):
 R,E,F,G,Tag,odd,marks,deg=aux;V=list(range(4+n));fours=cert['four'];tree=cert['tree'];im=cert['images'];v=cert['v'];five=cert['five'];bad=cert['bad'];full=dict(cert['full']);lits=[]
 def require(x):lits.append(x)
 def regular(a,g,exact=False):
  assert len(g)==(4 if exact else 5) and len(set(g))==len(g) and set(g)<=set(V)-{a}
  anchor=min(g)
  for b in g:
   if b!=anchor:require(G(a,anchor,b))
  if exact:
   for b in V:
    if b!=a and b not in g:require(-G(a,anchor,b))
 # Four-leaf projected groups each determine one unique omitted leaf h_a.
 for a in V:regular(a,fours[a],True)
 C={0}
 for a,b in tree:
  assert a in fours[b] and b in fours[a] and ((a in C)!=(b in C));C|={a,b}
  # At most one represented endpoint; exactly two actual endpoints. Since
  # each group has exactly one omitted leaf, shared f(a,b) forces h_a=h_b.
  t=q.thresholds([F(a,b,c) for c in V if c not in (a,b)],2)[2];require(-t)
 assert C==set(V)
 for a in V:
  assert len(set(im[a]))==2 and set(im[a])<=set(fours[a]);
  for b in im[a]:
   t=q.thresholds([F(a,b,c) for c in V if c not in (a,b)],2)[2];require(t)
 # f(h,a)=im[a]: both selected b's have their two image targets in W, so
 # h beats them in the regular five-tournament at a. Thus at h the graph
 # of these arcs is confined to regular five-groups; five-connected blocks
 # exhaust those groups. (h is outside the site set, hence saturated.)
 C={v}
 while True:
  D=C|{b for a in C for b in im[a]}|{a for a in V if set(im[a])&C}
  if C==D:break
  C=D
 assert len(C)==5
 # v's two local groups are exactly G4+h and G5; all W other than v covered.
 regular(v,five);assert set(five).isdisjoint(fours[v]) and set(five)|set(fours[v])==set(V)-{v}
 assert v>=4
 for a in V:
  if a==v:continue
  if a in bad:require(R(a,v))
  elif v in fours[a]:pass
  else:
   g=full[a];assert v in g;regular(a,g)
 # All good leaves in these two groups have their extras in W+h. Hence no
 # paired edge leaves W+h, and every path endpoint/tag source lies inside.
 # Outside good leaves lie in complete groups covered by paired cycles,
 # hence in pairs of five-groups. Therefore t_v=2+2k, contradict odd[v].
 require(odd[v])
 return tuple(dict.fromkeys(-x for x in lits))

CERT = {'bad': [0, 1, 2], 'five': [0, 4, 6, 7, 8], 'four': [[2, 4, 6, 9], [3, 4, 6, 8], [0, 1, 6, 7], [0, 1, 4, 5], [1, 7, 8, 9], [1, 2, 3, 9], [0, 5, 8, 9], [0, 2, 3, 8], [2, 4, 5, 7], [3, 5, 6, 7]], 'full': [[4, [0, 2, 3, 5, 6]], [7, [1, 4, 5, 6, 9]]], 'images': [[4, 9], [6, 8], [1, 6], [0, 4], [7, 9], [1, 2], [5, 8], [0, 3], [2, 5], [3, 7]], 'tree': [[0, 2], [0, 6], [2, 7], [6, 9], [5, 9], [3, 5], [1, 3], [1, 4], [4, 8]], 'v': 5}

def main():
 p=argparse.ArgumentParser();p.add_argument('--root',default='replay-two-clean56-74');p.add_argument('--cadical',default='cadical');p.add_argument('--checker',default='./Mask594LRAT33');p.add_argument('--keep',action='store_true');args=p.parse_args()
 root=Path(args.root);root.mkdir(exist_ok=True,parents=True);manifest=[]
 for m in ARCS:
  for n in (5,6):
   q,aux=build(m,n)
   if (m,n)==(20,6):q.add(*clause(q,aux,CERT,n))
   dat=q.dimacs();src=root/f'm{m}n{n}.cnf';proof=src.with_suffix('.lrat');src.write_bytes(dat)
   solver=subprocess.run([args.cadical,'-q','--lrat','--no-binary',str(src),str(proof)],capture_output=True,text=True,timeout=180)
   if solver.returncode!=20:raise RuntimeError(f'{m},{n} not UNSAT: {solver.returncode} {solver.stdout[-100:]}')
   checked=subprocess.run([args.checker,str(src),str(proof)],capture_output=True,text=True,timeout=180)
   if checked.returncode!=0 or 'PASS Lean Std.LRAT' not in checked.stdout:raise RuntimeError(f'{m},{n} check failed: {checked.stdout} {checked.stderr}')
   rec={'mask':m,'support':n,'vars':len(q.ids),'clauses':len(q.cs),'cnf_sha256':hashlib.sha256(dat).hexdigest(),'lrat_sha256':hashlib.sha256(proof.read_bytes()).hexdigest(),'status':'LEAN_UNSAT'};manifest.append(rec);print(m,n,checked.stdout.strip(),flush=True)
   if not args.keep:src.unlink();proof.unlink()
 assert len(manifest)==6
 mp=root/'manifest.json';mp.write_text(json.dumps(manifest,separators=(',',':'),sort_keys=True)+'\n');print('LEAN_UNSAT',len(manifest),'manifest_sha256',hashlib.sha256(mp.read_bytes()).hexdigest())
if __name__=='__main__':main()
