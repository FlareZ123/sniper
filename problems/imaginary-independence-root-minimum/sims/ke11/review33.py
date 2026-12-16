#!/usr/bin/env python3
"""Independent exact replay of the two pinned A33 certificates."""
from verify_joint11 import *
from pathlib import Path
BASE=Path(__file__).resolve().parents[1]/'ke33'
def old26(path):
 D=json.loads(gzip.decompress(Path(path).read_bytes()));m=D['m'];B=[z+[0] for z in D['z4']];R={tuple(ws):rows for ws,rows in D['z5']};stats=Counter();worst=None
 assert m==26 and len(R)==len(D['z5'])
 for ws in partitions(m):
  if ws in R:
   qs=set();u=ws.count(1)
   for lo,hi,z in R[ws]:
    assert 1<=lo<=hi<=u and len(z)==5 and all(type(a)==int for a in z) and z[4]<=0
    v=lower(m,ws,hi,z,False)+z[4]*(comb(hi,2)-comb(lo,2));assert v>0,(ws,lo,hi,v)
    qs.update(range(lo,hi+1));stats['interval']+=1;worst=v if worst is None else min(worst,v)
   assert qs==set(range(1,u+1));stats['conditioned']+=1
  else:
   for z in B:
    v=lower(m,ws,None,z,False)
    if v>0:break
   assert v>0,ws;stats['global']+=1;worst=v if worst is None else min(worst,v)
 assert stats['conditioned']==len(R)
 print('A33 matching26 independent exact replay',stats,'min',worst,flush=True)
def oldgap(path):
 D=json.loads(gzip.decompress(Path(path).read_bytes()));stats=Counter();worst=None;seen=set();E=[];X=(0,1,0,0)
 for v in range(21):
  for pp in partitions(v):
   if len(pp)>9:continue
   a=mul(X,X)
   for s in pp:a=mul(a,(1,s,0,0))
   E.append(a)
 E.append(Z)
 for f,ws,d,z in D:
  ws=tuple(ws);k=(f,ws);assert k not in seen and 0<=f<=11 and ws in partitions(11-f);seen.add(k)
  assert 0<=d<=4 and len(z)==4 and all(type(a)==int for a in z)
  h=yp(1+f);z1=[dot(z,mul(h,tuple(int(i==j) for i in range(4)))) for j in range(4)]
  v=lower(11-f,ws,None,z1+[0],False)+f*z[1]+d*min(dot(z,a) for a in E)
  assert v>0,(k,d,v);stats[d+1]+=1;worst=v if worst is None else min(worst,v)
 assert seen=={(f,ws) for f in range(12) for ws in partitions(11-f)}
 assert next(d for f,ws,d,z in D if f==0 and ws==[1]*11)==3
 print('A33 gap23 independent exact replay',stats,'min',worst,flush=True)
if __name__=='__main__':
 old26(BASE/'sat_compact_26.json.gz')
 oldgap(BASE/'sat_gap_23.json.gz')
