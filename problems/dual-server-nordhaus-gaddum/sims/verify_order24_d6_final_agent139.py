"""Optimizer-free exact replay of all order-24 degree-six profile cells."""
from verify_order24_singleton_agent139 import *
from hashlib import sha256

D6=6
V6=n-D6-1
OPEN={(2,0),(3,0),(3,1),(3,2),(4,0),(4,1),(4,2),(4,3),
      (5,0),(5,1),(5,2),(6,0),(6,1),(6,2)}

def verify(parts):
 assert (n,A,D6,V6,threshold(D6))==(24,11,6,17,11)
 packed=''.join(Path(p).read_text().strip() for p in parts)
 raw=gzip.decompress(base64.b64decode(packed,validate=True))
 assert sha256(raw).hexdigest()=='83d267f7630f79adbe94f8602161444d49bd42c02b7056be1b5fc19c068821e7'
 coarse,refined,single=json.loads(raw)
 worst=None;counts={'empty':0,'farkas':0,'mixture':0,'analytic':0}
 def check(M,ps,cert,T):
  nonlocal worst
  ps=list(ps)
  if cert is None:
   assert any(m and all(p[0]!=g for p,c in ps) for g,m in enumerate(M))
   counts['empty']+=1;return
  assert isinstance(cert,list) and len(cert)==5 and ps
  aa,ww,st,sa,D=cert
  assert type(D)==int and D>0
  z=boundN(M,ps,aa,ww,expand(st,len(M)*(len(M)-1)//2),expand(sa,len(ps[0][1])),D,T)
  if aa:
   assert z<12,(M,z)
   counts['mixture']+=1;worst=z if worst is None else max(worst,z)
  else:
   assert z<0,(M,z)
   counts['farkas']+=1
 c=threshold(D6);seen=set();opens=set()
 for k,l,w,cert in coarse:
  key=k,l,w
  assert key not in seen;seen.add(key)
  if cert=='open':
   assert w==0 and (k,l) in OPEN;opens.add((k,l));continue
  check((k,D6-k,l,V6-l),profiles(D6,k,l,c,w),cert,2)
 assert seen==set(cases(D6)) and len(seen)==139 and opens==OPEN
 assert sum(counts.values())==125
 print('coarse: 125 certificates; 14 exact residual rows',flush=True)
 seen=set();zero=set()
 for k,l,t,cert in refined:
  assert (k,l) in OPEN and k<D6 and 0<=t<=k and (k,l,t) not in seen
  seen.add((k,l,t))
  if cert=='open':
   assert t==0;zero.add((k,l));continue
  check((t,k-t,D6-k,l,V6-l),refined_profiles(D6,k,l,t,0),cert,3)
 assert seen=={(k,l,t) for k,l in OPEN if k<D6 for t in range(k+1)}
 assert zero=={(k,l) for k,l in OPEN if k<D6}
 assert len(seen)==53 and sum(counts.values())==167
 print('eligible-center refinement: 42 certificates; 11 t=0 residual rows',flush=True)
 seen=set()
 for k,l,sh,sl,cert in single:
  assert (k,l) in OPEN and 0<=sh<=l and 0<=sl<=V6-l and (k,l,sh,sl) not in seen
  seen.add((k,l,sh,sl))
  if cert=='no-W-singletons':
   assert sh==sl==0
   no_singletons(D6,l);counts['analytic']+=1;continue
  check((k,D6-k,sh,l-sh,sl,V6-l-sl),singleton_profiles(D6,k,l,sh,sl,0,k<D6),cert,2)
 assert seen=={(k,l,sh,sl) for k,l in OPEN for sh in range(l+1) for sl in range(V6-l+1)}
 assert len(seen)==478 and sum(counts.values())==645
 assert counts=={'empty':0,'farkas':109,'mixture':522,'analytic':14}
 assert worst==F(1079997257,90000000)
 print('singleton-count refinement: 478 covered; no residual',flush=True)
 print('PASS',counts,'worst exact bound',worst,'raw sha256',sha256(raw).hexdigest(),flush=True)
 return worst,counts

if __name__=='__main__':
 assert len(sys.argv)>1
 verify(sys.argv[1:])
