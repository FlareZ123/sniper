#!/usr/bin/env python3
"""Exact directed high-neighbor count certificates; stdlib only."""
import json,base64,zlib
from pathlib import Path
from verify_ports import P, N, check, sm

def hull(*cs):return list(map(max,zip(*cs)))
D=json.loads(zlib.decompress(base64.b64decode(Path(__file__).with_name('multi_cert.b64').read_text())))
CASES=[(6,2,4,1,4,4),(6,3,3,1,4,2),(6,1,2,2,4,4),(7,2,2,1,4,1),(7,2,2,1,3,3),(7,1,3,1,4,2),(9,1,2,1,4,1),(9,1,2,1,3,3),(10,1,2,1,3,1)]
assert [tuple(c[k] for k in ('d','h','a','c','b','t')) for c in D['cases']]==CASES
if __name__=='__main__':
 total=0;deep=0;tests=0
 # Independently reverify the baseline P map. This also establishes the
 # degree-five root criterion using the root cap verified in verify_ports.py.
 z=check(sm((4,P)),P);print('baseline',z,flush=True);total+=z[0];deep=max(deep,z[1]);tests+=1
 # For an ordinary unrestricted root, test positive real part directly.
 wide=[10000000]*len(N)
 z=check(sm((5,P)),wide);print('ordinary root',z,flush=True);total+=z[0];deep=max(deep,z[1]);tests+=1
 for row in D['cases']:
  d,h,a,c,b,t=(row[k] for k in ('d','h','a','c','b','t'));S,Q0,Q1,R=(row[k] for k in ('S','Q0','Q1','R'));T=hull(P,S,R);Q=hull(Q0,Q1)
  print('CASE',d,h,a,c,b,t,flush=True)
  rows=[]
  rows.extend((f'A missing high k={k}',sm((k,Q),(a-1-k,T)),S) for k in range(min(c-1,a-1)+1))
  rows.extend((f'A missing low k={k}',sm((k,Q),(a-1-k,T)),R) for k in range(min(c,a-1)+1))
  rows.extend((f'X missing high k={k}',sm((k,Q0),(d-1-k,S)),Q0) for k in range(min(h-1,d-1)+1))
  rows.extend((f'X missing low k={k}',sm((k,Q0),(d-1-k,S)),Q1) for k in range(min(h,d-1)+1))
  rows.extend((f'B k={k}',sm((k,T),(b-1-k,P)),P) for k in range(min(t,b-1)+1))
  rows.extend((f'X root k={k}',sm((k,Q0),(d-k,S)),wide) for k in range(min(h,d)+1))
  leaves=0
  for name,src,dst in rows:
   z=check(src,dst);print(name,z,flush=True);leaves+=z[0];deep=max(deep,z[1]);tests+=1
  total+=leaves;print('CASE EXACT',d,h,a,c,b,t,leaves,flush=True)
 print('ALL EXACT PASS',tests,'image/root tests',total,'boundary leaves','maxdepth',deep,flush=True)
