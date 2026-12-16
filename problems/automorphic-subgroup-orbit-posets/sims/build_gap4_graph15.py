#!/usr/bin/env python3
"""Merge the analytic F/J ledger and export finite graph checks to Lean.

No numerical prime census is read.  The common graph comes from the universal
195-scheme certificate; the two exceptional ledgers are the proved formulas.
"""
from pathlib import Path
import json

HERE=Path(__file__).resolve().parent
SIMS=next(p for p in (HERE,HERE.parent/'research'/'automorphic'/'sims')
          if (p/'gap4_square_order15.json').is_file())
D=json.loads((SIMS/'gap4_square_order15.json').read_text())
P=json.loads((SIMS/'low_cube_gap4_pairs15.json').read_text())
names=D['primitive_names'];assert names==[p['name'] for p in P]
labels=D['labels'];N=len(labels);assert N==1179
lookup={tuple(l):i for i,l in enumerate(labels)};assert len(lookup)==N
common=set(map(tuple,D['flag_input_edges']));assert len(common)==4180
base={42:[[2,4,75],[22],[5,56],[75,76]],51:[[4,73],[21,83],[2,31],[54,75]]}
extra={42:[[66]],51:[[42]]}

def edges(ledger):
    out=set()
    for source,targets in ledger.items():
        s=[0]*55;s[names.index('S3_6_'+str(source))]=1
        si=lookup[tuple(s)]
        for ts in targets:
            target=[0]*55
            for t in ts:target[names.index('S3_6_'+str(t))]+=1
            out.add((si,lookup[tuple(target)]))
    return out

binary_extra=edges(base);parity_extra=edges(extra);odd_extra=binary_extra|parity_extra
assert len(binary_extra)==8 and len(odd_extra)==10 and len(parity_extra)==2
assert not common&odd_extra and not binary_extra&parity_extra
lengths=[sum(p['exps']) for p in P]
caps=[p['capacity'] for p in P]
sparse=[[i for i,v in enumerate(label) for _ in range(v)] for label in labels]
ranks=[20-sum(lengths[i] for i in l) for l in sparse]
rankword=sum(v<<(5*i) for i,v in enumerate(ranks))
binary=sorted(common|binary_extra);odd=sorted(common|odd_extra)
assert all(ranks[v]==ranks[u]+1 for u,v in odd)
result=dict(vertices=N,common_covers=4180,binary_covers=len(binary),odd_covers=len(odd),
            prime_scope='binary versus every odd prime, by universal common rules and analytic F/J ledger',
            primitive_names=names,primitive_capacities=caps,primitive_lengths=lengths,
            labels=sparse,ranks=ranks,common_edges=sorted(common),
            binary_extra=sorted(binary_extra),odd_extra=sorted(odd_extra),
            odd_only=sorted(parity_extra),binary_edges=binary,odd_edges=odd)
(HERE/'gap4_final_graph15.json').write_text(json.dumps(result,separators=(',',':'))+'\n')

def li(xs):return '['+','.join(str(x) for x in xs)+']'
def pairs(xs):return '['+','.join(f'({a},{b})' for a,b in xs)+']'
def code(es):return li(u*N+v for u,v in sorted(es))
out='''import Std

/-! Closed finite checks for the (7,3), multiplicities (2,2), cover graphs.
The universal Hom/quotient and analytic F/J proofs justify the input ledger.
No assertion about arbitrary primes is assumed by this finite checker.
-/
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Gap4Graph15
'''
out+=f'def capacities : List (Nat × Nat) := {pairs(caps)}\n'
out+=f'def lengths : List Nat := {li(lengths)}\n'
out+='def labels : List (List Nat) := ['+','.join(li(x) for x in sparse)+']\n'
out+=f'def rankWord : Nat := {rankword}\n'
out+=f'def common : List Nat := {code(common)}\n'
out+=f'def binaryExtra : List Nat := {code(binary_extra)}\n'
out+=f'def oddExtra : List Nat := {code(odd_extra)}\n'
out+='''
def enumerate : List (Nat × Nat) → Nat → Nat → Nat → List (List Nat)
  | [], _, _, _ => [[]]
  | (a,b)::cs, i, r, s =>
      let count := min (if a == 0 then r+s else r/a) (if b == 0 then r+s else s/b)
      (List.range (count+1)).flatMap fun k =>
        (enumerate cs (i+1) (r-k*a) (s-k*b)).map (fun tail => List.replicate k i ++ tail)
def increasing : List Nat → Bool
  | [] | [_] => true
  | a::b::cs => a < b && increasing (b::cs)
def labelRank (l : List Nat) : Nat := 20 - (l.map (fun i => lengths.getD i 0)).sum
def rankAt (i : Nat) : Nat := (rankWord >>> (5*i)) &&& 31
def edgeOK (e : Nat) : Bool :=
  e/1179 < 1179 && e%1179 < 1179 && rankAt (e/1179)+1 == rankAt (e%1179)

theorem exact_label_enumeration : enumerate capacities 0 2 2 = labels := by decide +kernel
theorem label_count : labels.length = 1179 := by decide +kernel
theorem rank_encoding :
    labels.zipIdx.all (fun li => rankAt li.2 == labelRank li.1) = true := by decide +kernel
theorem common_sorted : increasing common = true := by decide +kernel
theorem binary_extra_sorted : increasing binaryExtra = true := by decide +kernel
theorem odd_extra_sorted : increasing oddExtra = true := by decide +kernel
theorem extra_disjoint : oddExtra.all (fun e => !(common.contains e)) = true := by decide +kernel
theorem common_edges_raise_rank : common.all edgeOK = true := by decide +kernel
theorem exceptional_edges_raise_rank : oddExtra.all edgeOK = true := by decide +kernel
theorem binary_subset_odd : binaryExtra.all oddExtra.contains = true := by decide +kernel
theorem common_count : common.length = 4180 := by decide +kernel
theorem binary_count : common.length + binaryExtra.length = 4188 := by decide +kernel
theorem odd_count : common.length + oddExtra.length = 4190 := by decide +kernel
theorem two_extra_edges :
    oddExtra.filter (fun e => !(binaryExtra.contains e)) =
      [169*1179+170,170*1179+112] := by decide +kernel
theorem edge_counts_differ :
    common.length + binaryExtra.length ≠ common.length + oddExtra.length := by decide +kernel

#print axioms exact_label_enumeration
#print axioms label_count
#print axioms rank_encoding
#print axioms common_sorted
#print axioms binary_extra_sorted
#print axioms odd_extra_sorted
#print axioms extra_disjoint
#print axioms common_edges_raise_rank
#print axioms exceptional_edges_raise_rank
#print axioms binary_subset_odd
#print axioms common_count
#print axioms binary_count
#print axioms odd_count
#print axioms two_extra_edges
#print axioms edge_counts_differ
end Gap4Graph15
'''
(HERE/'Gap4Graph15.lean').write_text(out)
print(json.dumps({k:result[k] for k in ('vertices','common_covers','binary_covers','odd_covers','odd_only')}))
