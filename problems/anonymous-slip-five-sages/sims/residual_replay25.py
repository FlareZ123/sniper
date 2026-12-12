#!/usr/bin/env python3
"""Replay the frozen translation delta and residual-table exclusions."""
from residual25 import original,frozen,formula,ordered
from translation_replay25 import CNF,anchor_rows,table,base,check
from geometry107 import census
from certtrans25 import write_formula
from pathlib import Path
import argparse,base64,zlib,json,hashlib,copy,csv
import numpy as np

def load(p):return json.loads(zlib.decompress(base64.b64decode(Path(p).read_text().strip(),validate=True)))
def merge(a,b):
 out={r['orbit']:copy.deepcopy(r) for r in a};assert len(out)==len(a)
 for r in b:
  o=r['orbit'];t=out.setdefault(o,{'orbit':o,'restricted':r['restricted'],'cores':[],'receipts':[],'mdd':[]});assert t['restricted']==r['restricted'];assert not r['receipts'] or r['receipts'][0][0]==len(t['cores'])
  for k in ('cores','receipts','mdd'):t.setdefault(k,[]).extend(r.get(k,[]))
 return [out[o] for o in sorted(out)]
def digest_ids(ids):return hashlib.sha256(np.asarray(ids,dtype='<u4').tobytes()).hexdigest()
def audit_translation(D,records,extra,a):
 act=0
 for rec in records:
  o=rec['orbit'];q,vs,R,ids,pairs=base(D,o,rec['restricted']);f=a.out/f'{o}-base.cnf';q.write(f);lines=f.read_text().splitlines();f.unlink();cores=[tuple(c) for c in rec['cores']];assert all(all(313<=x<333 for x in c) for c in cores)
  k=0
  for start,n,actions,cnfsha,lratsha in rec['receipts']:
   assert start==k and 0<n<=len(cores)-k;f=a.out/f'{o}-{start}-{n}.cnf';write_formula(lines,cores[k:k+n],cores[:k],f);check(a,f,cnfsha);k+=n;act+=actions
  assert k==len(cores)
  for case,actions,cnfsha,lratsha in rec.get('mdd',[]):
   sel=pairs==case;assert sel.any();qq=CNF().build(o);qq.add(313+case//10);qq.add(323+case%10);table(qq,vs,R[sel]);f=a.out/f'{o}-case-{case}.cnf';qq.write(f);check(a,f,cnfsha);act+=actions
 for r in extra:
  o=r['orbit'];vs,R,ids,p=anchor_rows(D,o);cs=r['cases'];assert cs==sorted(set(cs)) and set(cs)<=set(p);sel=np.isin(p,cs);assert sel.sum()==r['anchors'];q=CNF().build(o)
  for i in range(100):
   if i not in cs:q.add(-(313+i//10),-(323+i%10))
  assert table(q,vs,R[sel])==r['nodes'];f=a.out/f'{o}-extra-{cs[0]}.cnf';q.write(f);check(a,f,r['cnf_sha256']);act+=r['actions']
 return act

def slice_receipts(path):
 if path.suffix=='.csv':
  for r in csv.DictReader(path.open()):
   yield {k:int(v) if k in ('orbit','a','b','nodes','actions') else v for k,v in r.items()}
 else:yield from json.loads(path.read_text())

def slice_formula(D,mask,r):
 if r.get('mode','forward')=='forward':return formula(D,mask,r['orbit'],r['a'],r['b'])
 from strongtable25 import formula as strong
 assert r['mode'] in ('strong','strong-hybrid');return strong(D,mask,r['orbit'],r['a'],r['b'],r['mode'])

def main():
 p=argparse.ArgumentParser();p.add_argument('im',type=Path);p.add_argument('--out',type=Path,default=Path('residual_replay25'));p.add_argument('--replay',action='store_true');p.add_argument('--cadical',default='cadical');p.add_argument('--checker',default='./check');p.add_argument('--receipts',type=Path,nargs='*',default=[]);p.add_argument('--flat-old',type=Path);a=p.parse_args();a.out.mkdir(exist_ok=True,parents=True)
 if not Path('anchor.npz').exists():
  vs,A,C,bad,stab=census();np.savez('anchor.npz',vs=vs,A=A,C=C,bad=bad,stab=stab)
 D0=np.load('anchor.npz');D={k:D0[k] for k in D0.files};assert len(D['A'])==146916 and int(D['bad'].sum())==49241
 old,C1=original(D,a.flat_old or a.im,bool(a.flat_old));records=merge(load(a.im/'translation25-checkpoint1.b64'),load(a.im/'translation25-checkpoint2-delta.b64'));extra=json.loads((a.im/'translation25-mdd-extra.json').read_text());act=audit_translation(D,records,extra,a)
 mask,closed=frozen(D,old,records,extra);assert int(mask.sum())==28708 and len(closed)==18;assert hashlib.sha256(np.packbits(mask,bitorder='little').tobytes()).hexdigest()=='02336c32770f02062f4fbfc08f41cf3a62b39c852e945dc1b76dc06cc800c8ff'
 print('TRANSLATION PASS',act,'actions; frozen residual',int(mask.sum()),'closed',len(closed),flush=True);remain=mask.copy();seen=set();extraact=0
 for f in a.receipts:
  for r in slice_receipts(f):
   o,i,j=r['orbit'],r['a'],r['b'];q,ids,nodes=slice_formula(D,mask,r);assert nodes==r['nodes'] and digest_ids(ids)==r['ids_sha256'];ss=set(map(int,ids));assert not seen.intersection(ss);seen.update(ss);assert remain[ids].all();f=a.out/f'{o}-residual-{i}-{j}.cnf';q.write(f);check(a,f,r['cnf_sha256']);remain[ids]=False;extraact+=r['actions']
 print('RESIDUAL PASS',len(seen),'additional exclusions;',extraact,'actions; remaining',int(remain.sum()),'closed',56-len(np.unique(C1[remain])),flush=True)
 print('OPEN',sorted((int(((C1==o)&remain).sum()),int(o)) for o in np.unique(C1[remain])),flush=True)
if __name__=='__main__':main()
