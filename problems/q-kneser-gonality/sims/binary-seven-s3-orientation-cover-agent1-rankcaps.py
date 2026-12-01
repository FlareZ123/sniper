import json,numpy as np
from itertools import product
from functools import lru_cache
H,C=json.load(open('high-profiles.json'));H=np.array(H,dtype=np.int8);D=np.array([*H.tolist(),*C],dtype=np.int8)
@lru_cache(None)
def localcap(h0,h1,d0,d1,m):
 h=[h0,h1];d=[d0,d1]
 if m<2 and h!=d:return (-1,-1)
 if m==0:return (0,0)
 mx=mt=-1
 r=[range(max(h[s],d[s]),min(6,1+h[s]+d[s])+1) for s in range(2)]
 for n00,n01,n10,n11 in product(r[0],r[0] if m==2 else [h[0]],r[1],r[1] if m==2 else [h[1]]):
  n=[[n00,n01],[n10,n11]]
  if max(n[0])+max(n[1])>7:continue
  ok=True
  for s in range(2):
   if sum(n[s])-2*h[s]>1+d[s]+min(1+d[s],3-h[s]):ok=False
   if sum(n[s])-2*d[s]>1+h[s]+min(1+h[s],3-d[s]):ok=False
  if not ok:continue
  val=[sum(2*(1<<n[s][t])-(1<<h[s])-(1<<d[s]) for s in range(2)) for t in range(2)]
  mx=max(mx,*val);mt=max(mt,sum(val))
 return mx,mt
lookup=np.array([[localcap(*x,m) for m in range(3)] for x in product(range(4),repeat=4)],dtype=np.int16)
P=H[:,None,:].astype(np.int16);Q=D[None,:,:].astype(np.int16)
code=(P[:,:,::2]*64+P[:,:,1::2]*16+Q[:,:,::2]*4+Q[:,:,1::2]).reshape(-1,9)
ws=[(a<<4)|(b<<6) for a in range(1,4) for b in range(1,4)]
@lru_cache(maxsize=1024)
def caps(status):
 vals=lookup[code,np.array(status),:];vals=vals[(vals>=0).all(axis=(1,2))]
 if not len(vals):return None
 vals=np.unique(vals,axis=0);one=vals[:,:,0].max(axis=0);both=vals[:,:,1].max(axis=0)
 bothmat=vals[:,:,1].astype(np.int32);subsets=[]
 for m in range(1,1<<9):
  ids=[i for i in range(9) if m>>i&1]
  if any(status[i]==0 for i in ids) or len(ids)<2:continue
  b=int(bothmat[:,ids].sum(axis=1).max());base=int(both[ids].sum())
  if b<base:subsets.append((tuple(ids),b))
 return one,both,subsets,len(vals)
