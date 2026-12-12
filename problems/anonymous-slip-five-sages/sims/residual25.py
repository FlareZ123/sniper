#!/usr/bin/env python3
"""Exact inherited frontier and frozen checked-translation reduction."""
from translation_replay25 import CNF,anchor_rows,table,CLOSED0
from geometry107 import census,word,COL
from pathlib import Path
import numpy as np
import hashlib,base64,zlib,csv,json,sys

def b64(path,digest):
 raw=zlib.decompress(base64.b64decode(Path(path).read_text().strip(),validate=True));assert hashlib.sha256(raw).hexdigest()==digest,path;return raw

def original(D,base,flat=False):
 vs,A,C,bad,stab=[D[k] for k in ('vs','A','C','bad','stab')];N=len(A);ix={v:i for i,v in enumerate(vs)};allbits=(1<<N)-1
 B={(v,c):int.from_bytes(np.packbits(A[:,ix[v]]==c,bitorder='little').tobytes(),'little') for v in vs for c in range(3)}
 def cover(words):
  cov=0
  for w in set(words):
   assert len(w)==100 and set(w)<=set('-012');vals=[(v,int(c)) for v,c in enumerate(w) if c!='-'];assert all(v in ix for v,c in vals)
   for g in stab:
    for q in COL:
     hits=allbits
     for v,c in vals:hits&=B[g[v],q[c]]
     cov|=hits
  return np.unpackbits(np.frombuffer(cov.to_bytes((N+7)//8,'little'),dtype=np.uint8),bitorder='little')[:N].astype(bool)
 def p(dir,name):return base/name if flat else base/dir/name
 old=[]
 for name,digest in [('greedy300.b64','11013b7d8ec7e15156891a6b03fdfd40c629e905dc8a9c410440cc228d1b2f59'),('min300.b64','1960a87f653cdde6479059a44c5e2132203a08ad0935bdc6bfdbfdb0c0a994f8')]:old+=b64(p('mask20-cores79',name),digest).decode().splitlines()
 O=cover(old);assert int((O&~bad).sum())==32463
 Q=np.zeros(N,bool)
 for i,digest in [(7,'8e7ddb210690a3b98a01b03918022bae3fba66d1975c6fd10f9116a989724ded'),(14,'341f38e07beb24df862936c3f6a702574582c6f605a5e28954d9cbf48fdb2b9b'),(21,'17958ea87ee0a35d37c5adf3c50b4d1dc26aa1cba441862ba54322bb5cf97eb3')]:
  raw=b64(p('mask20-unknown69',f'{i}-{i+7}.b64'),digest);assert len(raw)==4375;Q[5000*i:5000*(i+7)]=np.unpackbits(np.frombuffer(raw,dtype=np.uint8),bitorder='little')
 assert Q.sum()==20622 and not(Q&bad).any() and int((O&Q).sum())==12
 W=b64(p('mask20-cores107','batch1.b64'),'948be060e8b1bd2156be7fca50859ee8c1fff452b0bdc946513b56fb0fe426c7').decode().splitlines();assert len(W)==190
 T=cover(W);assert int((T&~bad).sum())==1319 and int((T&~(bad|O|Q)).sum())==722
 residual=~(bad|O|Q|T);assert residual.sum()==43880
 # Derive the interior code independently of any locally cached C1.
 from replay25 import WI
 w=np.array([3**i for i in range(len(WI)-1,-1,-1)],dtype=np.uint64);C1=A[:,[ix[v] for v in WI]]@w
 for g in stab:
  for q in COL:C1=np.minimum(C1,np.array(q,dtype=np.uint8)[A[:,[ix[g[v]] for v in WI]]]@w)
 assert len(np.unique(C1))==56
 residual &= ~np.isin(C1,list(CLOSED0));assert residual.sum()==37159
 return residual,C1

def frozen(D,old,records,extra):
 remain=old.copy();covered={};closed=set(CLOSED0)
 for r in records:
  o=r['orbit'];_,_,ids,p=anchor_rows(D,o);cs=[set(c) for c in r['cores']];assert sum(x[1] for x in r['receipts'])==len(cs)
  cases={i for i in range(100) if any(c<={313+i//10,323+i%10} for c in cs)};cases.update(x[0] for x in r.get('mdd',[]));covered.setdefault(o,set()).update(cases)
 for r in extra:covered.setdefault(r['orbit'],set()).update(r['cases'])
 for o,cs in covered.items():
  _,_,ids,p=anchor_rows(D,o);remain[ids[np.isin(p,list(cs))]]=False
  if set(p)<=cs:closed.add(o)
 return remain,closed

def ordered(D,orbit,mask):
 vs,R,ids,p=anchor_rows(D,orbit);ok=mask[ids];R,ids,p=R[ok],ids[ok],p[ok];order=np.lexsort((ids,p));return vs,R[order],ids[order],p[order]

def formula(D,mask,o,a,b):
 vs,R,ids,p=ordered(D,o,mask);assert 0<=a<b<=len(ids);R,ids,p=R[a:b],ids[a:b],p[a:b];q=CNF().build(o)
 for c in range(100):
  if c not in set(p):q.add(-(313+c//10),-(323+c%10))
 nodes=table(q,vs,R);return q,ids,nodes

if __name__=='__main__':
 D=np.load('anchor.npz');old,C1=original(D,Path('olddata'),True);records=json.loads(zlib.decompress(base64.b64decode(Path('translation-checkpoint2.b64').read_text())));extra=[json.loads(p.read_text()) for p in Path('mdd25').glob('*/*.json')];extra.sort(key=lambda r:(r['orbit'],r['cases']));Path('translation-mdd-extra.json').write_text(json.dumps(extra,separators=(',',':'))+'\n');remain,closed=frozen(D,old,records,extra);np.savez('frozen25.npz',mask=remain,C1=C1,old=old);print('baseline',old.sum(),'remain',remain.sum(),'gain',old.sum()-remain.sum(),'closed',len(closed),sorted(closed),'masksha',hashlib.sha256(np.packbits(remain,bitorder='little').tobytes()).hexdigest());print('orbits',sorted((int(((C1==o)&remain).sum()),int(o)) for o in np.unique(C1) if ((C1==o)&remain).any()))
