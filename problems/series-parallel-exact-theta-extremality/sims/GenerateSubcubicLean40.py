#!/usr/bin/env python3
"""Generate eight exact Lean certificate chunks for the 83/50 disk proof."""
from pathlib import Path
from SubcubicDisk166_40 import DISKS,RUNS,Q,normup
N=4096
base=Path(__file__).with_name('SubcubicDisk40base.lean').read_text()
assert base.count('17/10')==1 and base.count('1024')==1
base=base.replace('17/10','83/50').replace('1024','4096').replace('chart h0 h1 h2)) 2','chart h0 h1 h2)) 3')
for j,(name,sgn) in enumerate([('plus',1),('minus',-1)]):
 chart=RUNS[j]
 for chunk in range(4):
  lo,hi=chunk*1024,(chunk+1)*1024
  rs=[]
  for i,(a,d) in enumerate(chart):
   b=chart[i+1][0] if i+1<len(chart) else N
   a=max(a,lo);b=min(b,hi)
   if a<b:rs.append((a,b,d))
  assert rs[0][0]==lo and rs[-1][1]==hi and all(rs[i][1]==rs[i+1][0] for i in range(len(rs)-1))
  s=base+'\n'
  for d in sorted({d for a,b,d in rs}):
   x,y,r=DISKS[d];c=int(normup((Q(x,10000),Q(y,10000)))*10**6)
   s+=f'def d{d} : Disc := ⟨{x},{y},{r},{c}⟩\n'
  s+='\nabbrev Run := Nat × Nat × Disc\n'
  s+='\ndef runs : List Run := ['+', '.join(f'({a},{b},d{d})' for a,b,d in rs)+']\n'
  for i,(a,b,d) in enumerate(rs):
   s+=f'\nset_option maxHeartbeats 0 in\nset_option maxRecDepth 100000 in\ntheorem part{i} : runOK ({sgn}) {a} {b} d{d} = true := by decide +kernel\n'
  s+=f'\nset_option maxHeartbeats 0 in\nset_option maxRecDepth 100000 in\ntheorem allOK : runs.all (fun r => runOK ({sgn}) r.1 r.2.1 r.2.2) = true := by\n  simp [runs, '+', '.join(f'part{i}' for i in range(len(rs)))+']\n'
  s+=f'\nset_option maxHeartbeats 0 in\nset_option maxRecDepth 100000 in\ntheorem cover : runs.flatMap (fun r => List.range\' r.1 (r.2.1-r.1)) = List.range\' {lo} {hi-lo} := by decide +kernel\n'
  s+='#print axioms allOK\n#print axioms cover\n\nend SubcubicDisk40\n'
  Path(f'SubcubicDisk166_{name}{chunk}.lean').write_text(s)
