#!/usr/bin/env python3
"""Exact directed-message polygon checks for high-degree port-buffer families."""
from pathlib import Path
import json,sys
import golden_separated_defect_agent4 as S
D=json.loads(Path(__file__).with_name('golden_multitype_cert_agent4.json').read_text())
assert D['scale']==10000
S.NORMALS=tuple(map(tuple,D['normals']))
assert len(S.NORMALS)==40
PARAMS=[(6,5,1,1,5),(6,4,2,2,5),(9,5,0,1,4),(10,3,0,1,4),(12,5,0,2,3),(8,4,1,1,4),(7,5,0,2,4),(8,4,0,3,4)]
assert [tuple(c['parameters']) for c in D['cases']]==PARAMS

def add(*terms):
 return [sum(c*v[i] for c,v in terms) for i in range(len(S.NORMALS))]

def check(case):
 d,p,a,b,t=case['parameters'];H,A0,A1,B=case['domains']
 assert d>=6 and 0<=a<=p-2 and 0<=b<=t-1
 U=list(map(max,zip(A0,A1,B)))
 inputs=[add((d-1,A0)),add((p-1-a,B),(a,U)),add((p-2-a,B),(a,U),(1,H)),add((t-1-b,B),(b,U))]
 roots=[add((d,A0)),inputs[1],add((p-1-a,B),(a,U),(1,H)),add((t-b,B),(b,U))]
 # Huge finite output polygon; the positivity test in image_check is the important part for root cases.
 big=[100000*(abs(x)+abs(y)) for x,y in S.NORMALS]
 for label,cs,tar in [(str(i),cs,tar) for i,(cs,tar) in enumerate(zip(inputs,[H,A0,A1,B]))]+[(f'root{i}',cs,big) for i,cs in enumerate(roots)]:
  print('PASS',case['parameters'],label,S.image_check(cs,tar),flush=True)
if __name__=='__main__':
 for i in (list(map(int,sys.argv[1:])) if len(sys.argv)>1 else range(len(D['cases']))):
  check(D['cases'][i])
 print('EXACT PASS all selected multitype cases',flush=True)
