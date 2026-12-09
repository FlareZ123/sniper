#!/usr/bin/env python3
"""Generate a pure-kernel finite Bellman certificate from the independent census."""
import contextlib
import io
import runpy
from pathlib import Path
import argparse

HERE=Path(__file__).resolve().parent
p=argparse.ArgumentParser()
p.add_argument('--chunk',type=int,default=128)
p.add_argument('--chunks',type=int,default=0,help='zero means all chunks')
p.add_argument('--output',default='FanoBellmanCertificateAgent17.lean')
args=p.parse_args()
with contextlib.redirect_stdout(io.StringIO()):
    data=runpy.run_path(str(HERE/'q2_exceptional_states.py'))
assert 16384%args.chunk==0

def packed(values):
    return '0x'+''.join(format(v,'x') for v in reversed(values))

def natmatch(name,values):
    return 'def '+name+' : Nat → Nat\n'+''.join(f'  | {i} => {v}\n' for i,v in enumerate(values))+'  | _ => 0\n'

out=['''import Std

/-!
Pure-kernel finite Bellman certificate, Agent 17.

Bits 0..6: points 1..7. Bits 7..13: lines
123,145,167,246,257,347,356 in that order.

`value` is an untrusted proposed table. `checkRow` verifies the literal game
recurrence against all 14 indications and all four closed-neighborhood
replies for each legal indication. No compiled evaluator or added axiom is
used to establish the theorems below: every chunk uses `decide +kernel`.

The rank table is not formalized here. This certificate establishes the
finite game recurrence only; real-rank correspondence is separately justified
by the independent modular computation and Hadamard bound in the manuscript.
-/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option linter.unusedVariables false
set_option Elab.async false

namespace FanoGameCertificateAgent17

''']
out.append('def packedValues : Nat := '+packed(data['F'])+'\n\n')
out.append('def value (u : Nat) : Nat := (packedValues >>> (4*u)) % 16\n\n')
out.append(natmatch('hood',data['NB'])+'\n')
out.append('def replies : Nat → List Nat\n')
for i in range(14):
    js=[j for j in range(14) if data['NB'][i]>>j&1]
    out.append('  | '+str(i)+' => ['+','.join(map(str,js))+']\n')
out.append('  | _ => []\n\n')
out.append('''def hasBit (u i : Nat) : Bool := ((u >>> i) % 2) == 1

def child (u j : Nat) : Nat :=
  (replies j).foldl (fun m k => if hasBit m k then m - (1 <<< k) else m) u

def replyMaximum (u i : Nat) : Nat :=
  (replies i).foldl (fun m j => max m (value (child u j))) 0

def bellman (u : Nat) : Nat :=
  if u == 0 then 0 else
  (List.range 14).foldl
    (fun m i => if hasBit u i then min m (1 + replyMaximum u i) else m) 14

def checkRow (u : Nat) : Bool := value u == bellman u

def checkChunk (start count : Nat) : Bool :=
  (List.range count).all (fun k => checkRow (start+k))

def neighborhoodCheck : Bool :=
  (List.range 14).all (fun i => (List.range 14).all
    (fun j => (replies i).contains j == hasBit (hood i) j))

theorem exact_closed_neighborhoods : neighborhoodCheck = true := by decide +kernel

''')
n=args.chunks or 16384//args.chunk
for i in range(n):
    start=i*args.chunk
    out.append(f'theorem chunk_{i:03d} : checkChunk {start} {args.chunk} = true := by decide +kernel\n')
    if (i+1)%8==0:
        out.append(f'#check chunk_{i:03d}\n')
out.append('\ndef AllBellmanRows : Prop :=\n  '+' ∧\n  '.join(f'(checkChunk {i*args.chunk} {args.chunk} = true)' for i in range(n))+'\n\n')
combined=f'chunk_{n-1:03d}'
for i in reversed(range(n-1)):
    combined=f'(And.intro chunk_{i:03d} {combined})'
out.append('theorem all_bellman_rows : AllBellmanRows :=\n  '+combined+'\n\n')
out.append('theorem empty_value : value 0 = 0 := by decide +kernel\n')
out.append('theorem full_value : value 16383 = 8 := by decide +kernel\n\n')
out.append('theorem minimum_circuit_value : value 414 = 5 := by decide +kernel\n')
out.append('theorem flag_cycle_value : value 3891 = 6 := by decide +kernel\n')
out.append('theorem star_complement_value : value 3963 = 7 := by decide +kernel\n\n')
out.append('#print axioms exact_closed_neighborhoods\n#print axioms all_bellman_rows\n#print axioms empty_value\n#print axioms full_value\n#print axioms minimum_circuit_value\n#print axioms flag_cycle_value\n#print axioms star_complement_value\n\nend FanoGameCertificateAgent17\n')
path=HERE/args.output
source=''.join(out)
if args.chunks:
    path.write_text(source)
    print(path, path.stat().st_size, 'bytes;',n*args.chunk,'Bellman rows')
else:
    # Bound proof-reduction memory by checking eight chunks in each module.
    # The final file imports the already kernel-checked declarations and
    # combines their exact equalities, rather than evaluating an oracle.
    directory=HERE/'FanoBellmanAgent17'
    directory.mkdir(exist_ok=True)
    base=source[:source.index('theorem chunk_000')]
    (directory/'Base.lean').write_text(base+'end FanoGameCertificateAgent17\n')
    modules=[]
    for block,start in enumerate(range(0,n,8)):
        name=f'Chunk{block:02d}'
        modules.append(name)
        body=['import FanoBellmanAgent17.Base\n\n',
              'set_option maxRecDepth 200000\nset_option maxHeartbeats 0\n',
              'set_option Elab.async false\n\nnamespace FanoGameCertificateAgent17\n\n']
        for i in range(start,min(start+8,n)):
            body.append(f'theorem chunk_{i:03d} : checkChunk {i*args.chunk} {args.chunk} = true := by decide +kernel\n')
        body.append(f'\n#check chunk_{min(start+8,n)-1:03d}\nend FanoGameCertificateAgent17\n')
        (directory/(name+'.lean')).write_text(''.join(body))
    tail=source[source.index('\ndef AllBellmanRows'):]
    root=''.join(f'import FanoBellmanAgent17.{name}\n' for name in modules)
    root+='\nset_option maxRecDepth 200000\nset_option maxHeartbeats 0\nset_option Elab.async false\n\nnamespace FanoGameCertificateAgent17\n'
    path.write_text(root+tail)
    print(path,'aggregates',len(modules),'bounded proof modules;',n*args.chunk,'Bellman rows')
