#!/usr/bin/env python3
"""Exact replay of every positive-common order-21 six-server case.
Read the proof in im-results/order21-six-agent115.md. Standard library only.
"""
from profiles import profiles,bound,threshold,dense
from fractions import Fraction as F
from itertools import product
import base64,gzip,json
from pathlib import Path

def expand(pairs,size,nonnegative=False):
 out=[0]*size;seen=set()
 for i,v in pairs:
  assert type(i)==type(v)==int and 0<=i<size and i not in seen and v!=0
  assert not nonnegative or v>0
  seen.add(i);out[i]=v
 return out

def main():
 n,A=21,10;root=Path(__file__).parent
 chunks=[root/f'cert21.{i:02}.b64' for i in range(4)]
 rows=json.loads(gzip.decompress(base64.b64decode(''.join(p.read_text().strip() for p in chunks),validate=True)))
 assert all(dense(n,d,A)[0]<A+1 for d in range(8,n))
 assert [threshold(n,d,A) for d in range(2,8)]==[7,7,7,10,10,11]
 split={(5,5,l) for l in range(3)}
 expected={(d,k,l,'S',v) for d in range(2,8) for k,l in product(range(d+1),range(n-d))
           for v in ((1,2) if (d,k,l) in split else (0,))}
 expected|={(d,0,0,'B',0) for d in range(3,8)}
 seen=set();counts=[0,0,0];P=0;worst=F(0);strongest=None
 for d,k,l,mode,v,cert in rows:
  key=d,k,l,mode,v
  assert key in expected and key not in seen;seen.add(key)
  V=n-d-1;c=threshold(n,d,A);M=(k,d-k,l,V-l) if mode=='S' else (d,V)
  ps=list(profiles(n,A,d,k,l,c,mode,v));P+=len(ps)
  if cert is None:
   assert any(m and all(p[0]!=g for p,_ in ps) for g,m in enumerate(M))
   counts[0]+=1;continue
  aa,ww,st,sl,D=cert;assert ps and type(D)==int and D>0
  th=expand(st,len(M)*(len(M)-1)//2);la=expand(sl,len(ps[0][1]),True)
  val=bound(M,ps,aa,ww,th,la,D,n,A,d,mode,v)
  assert val<(A+1 if aa else 0),(key,val)
  counts[2 if aa else 1]+=1
  if aa and val>worst:worst=val;strongest=key
 assert seen==expected and len(seen)==535
 assert counts==[38,134,363]
 print('PASS cases',len(seen),'empty/Farkas/mixture',counts,'profiles',P)
 print('Largest mixture bound',worst,'at',strongest,'< 11')
if __name__=='__main__':main()
