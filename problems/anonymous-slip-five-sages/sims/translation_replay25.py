#!/usr/bin/env python3
"""Rebuild each fixed-interior translation proof; exact checked-prefix union."""
from translate25 import CNF,H,MARKS,WI
from replay25 import transform_rows,word
from geometry107 import census,SV,VS
from certtrans25 import write_formula,sha
from pathlib import Path
import numpy as np
import argparse,base64,csv,hashlib,json,subprocess,zlib
CLOSED0={1051114,2103840,5660093,5774308,6187406,6302332,6540962,6541276,8074294,8199444,8612542,8721645,992068,2706191}
def anchor_rows(D,orbit):
 vs,R,ids=transform_rows(D,orbit);ix={v:i for i,v in enumerate(vs)};M=[(SV[VS[m][0]][0],m,SV[VS[m][0]][4]) for m in MARKS];hh=H(3)
 A=np.array([[hh.index(tuple(np.bincount([r[ix[v]] for v in x],minlength=3))) for x in M] for r in R]);p=10*A[:,0]+A[:,1]
 return vs,R,ids,p

def base(D,orbit,restricted):
 vs,R,ids,p=anchor_rows(D,orbit);cases=sorted(set(map(int,p)));q=CNF().build(orbit)
 if restricted:
  for i in range(100):
   if i not in cases:q.add(-(313+i//10),-(323+i%10))
 return q,vs,R,ids,p

def table(q,vs,rows):
 # Reduced ordered ternary table. Every row receives an audited extension.
 todo=[]
 for j,v in enumerate(vs):
  if len(set(rows[:,j]))==1:q.add(q.x(int(v),int(rows[0,j])))
  else:todo.append(j)
 chosen=[]
 while todo:
  j=min(todo,key=lambda j:(len(np.unique(rows[:,chosen+[j]],axis=0)),j));chosen.append(j);todo.remove(j)
 todo=chosen;R=sorted(set(map(tuple,rows[:,todo].tolist())));assert len(R)==len(rows)
 variables=[int(vs[j]) for j in todo];layers=[{} for _ in variables];nodes={};terminal=q.var();q.add(terminal)
 def build(t,depth):
  if depth==len(variables):return terminal
  arcs=[]
  for c in range(3):
   child=[w for w in t if w[depth]==c];arcs.append(build(child,depth+1) if child else 0)
  key=tuple(arcs)
  if key in layers[depth]:return layers[depth][key]
  v=q.var();layers[depth][key]=v;nodes[v]=(depth,key);return v
 root=build(R,0);base=len(q.cl);q.add(root)
 for v,(d,arcs) in nodes.items():
  for c,w in enumerate(arcs):
   x=q.x(variables[d],c)
   if w==0:q.add(-v,-x)
   else:q.add(-v,-x,w)
 for r in R:
  live={terminal};u=root;values={q.x(v,int(c)) for v,c in zip(variables,r)}
  for c in r:live.add(u);u=nodes[u][1][c];assert u!=0
  assert u==terminal;values|=live
  assert all(any((x>0)==(abs(x) in values) for x in cl) for cl in q.cl[base:])
 return len(nodes)

def check(a,f,h):
 assert sha(f)==h
 if a.replay:
  l=f.with_suffix('.lrat');log=f.with_suffix('.log')
  with log.open('wb') as out:assert subprocess.run([a.cadical,'--lrat','--binary',str(f),str(l)],stdout=out,stderr=subprocess.STDOUT).returncode==20
  ret=subprocess.run([a.checker,str(f),str(l)],capture_output=True,text=True);assert ret.returncode==0 and 'PASS' in ret.stdout,ret.stdout
  l.unlink()
 f.unlink()

def main():
 p=argparse.ArgumentParser();p.add_argument('data',type=Path);p.add_argument('--out',type=Path,default=Path('translation_replay25'));p.add_argument('--replay',action='store_true');p.add_argument('--cadical',default='cadical');p.add_argument('--checker',default='./check');p.add_argument('--frontier',type=Path);p.add_argument('--frontier-csv',type=Path);a=p.parse_args();a.out.mkdir(exist_ok=True,parents=True)
 if not Path('anchor.npz').exists():
  vs,A,C,bad,stab=census();np.savez('anchor.npz',vs=vs,A=A,C=C,bad=bad,stab=stab)
 D=np.load('anchor.npz');assert len(D['A'])==146916 and int(D['bad'].sum())==49241
 old=None
 if a.frontier:
  old={int(s.split()[0]) for s in a.frontier.read_text().splitlines()};assert len(old)==43880
 counts={};full={};excluded=set();act=0;closed=set();cases_out={};raw=zlib.decompress(base64.b64decode(a.data.read_text(),validate=False));records=json.loads(raw)
 for rec in records:
  orbit=rec['orbit'];q,vs,R,ids,pairs=base(D,orbit,rec['restricted']);f=a.out/f'{orbit}-base.cnf';q.write(f);lines=f.read_text().splitlines();f.unlink();cores=[tuple(c) for c in rec['cores']];assert all(all(313<=x<333 for x in c) for c in cores)
  k=0
  for start,n,actions,cnfsha,lratsha in rec['receipts']:
   assert start==k and 0<n<=len(cores)-k;f=a.out/f'{orbit}-{start}-{n}.cnf';write_formula(lines,cores[k:k+n],cores[:k],f);check(a,f,cnfsha);k+=n;act+=actions
  assert k==len(cores)
  cov={i for i in range(100) if any(set(c)<={313+i//10,323+i%10} for c in cores)}
  for case,actions,cnfsha,lratsha in rec.get('mdd',[]):
   sel=pairs==case;assert sel.any();qq=CNF().build(orbit);qq.add(313+case//10);qq.add(323+case%10);table(qq,vs,R[sel]);f=a.out/f'{orbit}-case-{case}.cnf';qq.write(f);check(a,f,cnfsha);cov.add(case);act+=actions
  c=cases_out.setdefault(orbit,set());c.update(cov);hit=ids[np.isin(pairs,list(cov))];excluded.update(map(int,hit))
  if set(map(int,pairs))<=c:closed.add(orbit)
  print('ORBIT',orbit,'checked pair union',len(set(map(int,pairs))&c),'/',len(set(pairs)),'nonforced anchors',len(ids[np.isin(pairs,list(c))]),'/',len(ids),flush=True)
 # The stored CSV is an independently generated translation-pair census.
 if a.frontier_csv:
  rows=list(csv.DictReader(a.frontier_csv.open()));assert sum(int(r['nonforced']) for r in rows)==97675 and sum(int(r['residual']) for r in rows)==37159
  expected={(int(r['orbit']),int(r['case'])):(int(r['nonforced']),int(r['residual'])) for r in rows}
  gain=sum(n for (o,c),(m,n) in expected.items() if c in cases_out.get(o,set()))
  for o in sorted(cases_out):
   vs,R,ids,pairs=anchor_rows(D,o)
   for c in set(pairs):assert expected[o,int(c)][0]==int((pairs==c).sum())
  print('DISJOINT GAIN from CSV',gain,'remaining upper bound',37159-gain,flush=True)
  if old is not None:
   actual={};seen=set()
   # Audit every one of the 56 canonical interior orbits, not just covered ones.
   for o in sorted({o for o,c in expected}):
    vs,R,ids,pairs=anchor_rows(D,o);assert not seen.intersection(map(int,ids));seen.update(map(int,ids))
    for c in set(pairs):
     ii=ids[pairs==c];actual[o,int(c)]=(len(ii),0 if o in CLOSED0 else len(old.intersection(map(int,ii))))
   assert actual==expected and len(seen)==97675
   print('EXACT FRONTIER CSV AUDIT PASS',flush=True)
 print('CERTIFICATE UNION',len(excluded),'nonforced anchors, closed',sorted(closed),'checked actions recorded',act,'replayed',a.replay,'data sha',hashlib.sha256(raw).hexdigest(),flush=True)
if __name__=='__main__':main()
