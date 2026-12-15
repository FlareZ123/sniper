from verify_order24_singleton_agent139 import *

def check(M,ps,cert,T):
 if cert is None:
  assert any(m and all(p[0]!=i for p,_ in ps) for i,m in enumerate(M))
  return None
 aa,ww,st,sa,D=cert
 z=boundN(M,ps,aa,ww,expand(st,len(M)*(len(M)-1)//2),expand(sa,len(ps[0][1])),D,T)
 assert z<(12 if aa else 0),(M,z)
 return z if aa else None

def verify(path):
 doc=json.loads(gzip.decompress(base64.b64decode(Path(path).read_bytes())))
 seen=set();count=0;worst=F(0);assert threshold(5)==11
 for d,k,l,rows in doc['singleton']:
  assert (d,k,l) not in seen;seen.add((d,k,l));V=n-d-1;keys=set()
  for sh,sl,cert in rows:
   assert 0<=sh<=l and 0<=sl<=V-l and (sh,sl) not in keys
   keys.add((sh,sl));count+=1
   if cert=='no-W-singletons':assert sh==sl==0;no_singletons(d,l);continue
   M=(k,d-k,sh,l-sh,sl,V-l-sl);ps=list(singleton_profiles(d,k,l,sh,sl,0,False))
   z=check(M,ps,cert,2)
   if z is not None:worst=max(worst,z)
  assert keys==set(product(range(l+1),range(V-l+1)))
 assert seen=={(5,5,l) for l in (2,3,4)} and count==190
 seen=set()
 for d,k,l,t,cert in doc['eligible']:
  assert (d,k,l)==(5,3,0) and 0<=t<=k and t not in seen;seen.add(t)
  M=(t,k-t,d-k,l,n-d-1-l);ps=list(refined_profiles(d,k,l,t))
  z=check(M,ps,cert,3)
  if z is not None:worst=max(worst,z)
 assert seen==set(range(4))
 print('PASS 190 singleton and 4 eligible-center subdivisions; worst positive bound',worst,float(worst))
if __name__=='__main__':verify(sys.argv[1])
