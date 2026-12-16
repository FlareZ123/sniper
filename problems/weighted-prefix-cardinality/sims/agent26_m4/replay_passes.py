"""Replay the checkpoint, including exact coverage of all nonpending cases."""
from refine import *
m=json.load(open('manifest.json'))
d=json.load(open('phase_m4s4_all.json'))
assert d['through']==m['bases']==4976
assert d['stats']=={'cutoff':118,'orientation_impossible':2896,'dual':15093,'bad':1443}
assert len(d['bad'])==1443
assert len(m['pending_indices'])==115
assert len({tuple(d['bad'][k][0]) for k in m['pending_indices']})==33
assert 4*m['bases']==4*m['cutoff_bases']+m['phase_impossible']+m['phase_dual_closed']+m['residual_orientations']
bases={}
for l in open('m4s4.txt'):
 ids=list(map(int,l.split()));i=ids.index(0);bases[tuple(ids[:i])]=tuple(map(decode,ids[i+1:]))
assert len(bases)==4976
pending=set(m['pending_indices']);n=0
for k,(ids,o,B,U) in enumerate(d['bad']):
 if k in pending:continue
 assert solve(tuple(map(decode,ids)),bases[tuple(ids)],o,B,100), k
 n+=1
 if n%100==0:print('closed',n,flush=True)
assert n==1328
print('PASS: 1328 refinement orientations; 115 intentionally pending')
