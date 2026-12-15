from verify_order24_high_agent139 import *
from verify_order24_singleton_agent139 import expand
def verify_partial(path):
 doc=json.loads(gzip.decompress(base64.b64decode(Path(path).read_bytes())))
 d=doc['d'];c=threshold(d)
 assert d==5 and c==11 and doc['c']==c and doc['sparse'] is True
 seen=set();worst=F(0);allcases=set(cases(d))
 for k,l,w,cert in doc['rows']:
  assert (k,l,w) in allcases and (k,l,w) not in seen;seen.add((k,l,w))
  M=(k,d-k,l,n-d-1-l);ps=list(profiles(d,k,l,c,w))
  if cert is None:
   assert any(m and all(p[0]!=g for p,_ in ps) for g,m in enumerate(M));continue
  aa,ww,st,sa,D=cert
  z=bound(M,ps,aa,ww,expand(st,6),expand(sa,len(ps[0][1])),D)
  assert z<(12 if aa else 0),(d,k,l,w,z)
  if aa:worst=max(worst,z)
 assert len(seen)==103 and len(allcases)==109
 assert allcases-seen=={(3,0,0)}|{(5,l,0) for l in range(5)}
 print('PASS 103 coarse degree-five cases; worst',worst,'remaining coarse',sorted(allcases-seen))
if __name__=='__main__':verify_partial(sys.argv[1])
