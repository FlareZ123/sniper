"""Full exact profile and branch coverage replay for the augmented odd model.
Run from sims directory after the two proposal generators.
"""
import contextlib,io,sys,json,gzip,base64,hashlib
from pathlib import Path
from collections import Counter
import strict_cut_odd_frontier_agent18 as b
import strict_cut_odd_augmentation_agent18 as pre
import strict_cut_odd_attachments_v2_agent18 as a

def load(name):
 raw=gzip.decompress(base64.b64decode(Path(name).read_text()));print('SHA256',name,hashlib.sha256(raw).hexdigest(),flush=True);return json.loads(raw)

def check(h):
 old=load(f'odd-frontier-{h}.json.gz.b64');new=load(f'attachments-v2-residue-{h}.json.gz.b64')
 actual={};count=Counter();tot=Counter();mins={}
 def record(k,v,n):
  count[k]+=1;tot[k]+=n
  if v is not None:mins[k]=min(v,mins.get(k,v))
 # Replay all original duals before monkeypatching the model.
 for row in old:
  hh,p,aug,double=row[:4];assert hh==h
  key=(tuple(p),aug,double);assert key not in actual;actual[key]='old'
  v,n=b.verify(row);a.clear();record(('old',aug,double),v,n)
 for p,aug,double,rows,fails in new:
  p=tuple(p);key=(p,aug,double);assert key not in actual and not fails and rows;actual[key]='new'
  expected=None
  if any(br is None for br,cert in rows):assert len(rows)==1 and rows[0][0] is None
  else:
   assert not a.structural(h,p,aug,double)
   N=b.sizes(h,*p)
   expected={(pp,-1,-1) for pp in a.allowed_p(h,p,aug,double)} if aug or double else {(-1,ja,jb) for ja in (2,3) for jb in (5,6,7) if N[ja] and N[jb]}
   got={tuple(br) for br,cert in rows};assert len(got)==len(rows) and got==expected,(p,got,expected)
  for br,cert in rows:
   assert cert[0]==h and tuple(cert[1])==p and cert[2]==aug and cert[3]==double
   v,n=a.verify([br,cert]);record(('structural' if len(cert)==6 else 'new',aug,double),v,n)
 # The old marked-case prefilter is the only source of residual keys.
 allkeys=set()
 for aug in (True,False):
  with contextlib.redirect_stdout(io.StringIO()) as log:marked=pre.prove(h,int(aug))
  print(log.getvalue().splitlines()[0],flush=True)
  keys={(tuple(x[:6]),aug,bool(x[6])) for x in marked};allkeys|=keys
  print('KEY COVERAGE',h,aug,len(keys),flush=True)
 assert allkeys==set(actual),(allkeys-set(actual),set(actual)-allkeys)
 for k in sorted(count):print('EXACT',h,k,'certificates',count[k],'options',tot[k],'min finite',mins.get(k),flush=True)
 print('PASS full two-stage coverage',h,len(actual),'profiles',sum(count.values()),'certificates',sum(tot.values()),'local options',flush=True)
if __name__=='__main__':
 for h in map(int,sys.argv[1:]):check(h)
