"""Replay the three stages closing all 115 previously pending orientations."""
from state_branch import *
m=json.load(open('manifest_m4_final.json'));prev=json.load(open('manifest.json'))
J=m['strong_closed']+m['literal_closed']+m['state_closed']
assert len(J)==115 and sorted(J)==prev['pending_indices'] and len(set(J))==115
assert m['first_refinement_closed']+len(J)==m['residual_orientations']==1443
nodes=0
for k in m['strong_closed']:
 base,V,o,B=load(k);s,z=strong_system(base,V,o,B,rounds=6,gap=False)
 assert s in ('dual','phase'),(k,s)
 print('strong',k,s,flush=True)
for k in m['literal_closed']:
 base,V,o,B=load(k);s,z=lit_system(base,V,o,B,rounds=40)
 assert s in ('dual','phase'),(k,s)
 print('literal',k,s,flush=True)
for k in m['state_closed']:
 base,V,o,B=load(k);s,z=lit_system(base,V,o,B,rounds=20)
 if s=='branch':
  V,adj,rows,lam,red,U,cs,x,stat=z;q=StateBranch(base,V,o,B,rows,adj,cs)
  assert q.solve(1200),(k,q.stat)
  nodes+=q.stat['nodes'];print('state',k,dict(q.stat),flush=True)
 else:assert s in ('dual','phase'),(k,s)
print('PASS: all 115 pending orientations; state nodes',nodes,flush=True)
