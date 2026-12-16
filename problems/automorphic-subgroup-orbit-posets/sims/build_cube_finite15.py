#!/usr/bin/env python3
"""Generate closed Lean checks of the finite Hom matrix and support poset."""
from pathlib import Path
import json
from sympy import Matrix

HERE=Path(__file__).resolve().parent
SIMS=HERE
d=json.loads((SIMS/'low_cube_universal15.json').read_text())
H=Matrix(d['hom_logs']); J=H.inv()
assert H.det()==1 and all(x.q==1 for x in J)
n=len(d['nodes']);rel=set(map(tuple,d['relation']))
rows=[sum(1<<j for j in range(n) if (i,j) in rel) for i in range(n)]
inc=[sum(1<<j for j in range(n) if (i,j) not in rel and (j,i) not in rel) for i in range(n)]
def li(xs):return '['+','.join(str(x) for x in xs)+']'
def mat(m):return '['+','.join(li(map(int,m.row(i))) for i in range(m.rows))+']'
out='''import Std

/-! Closed finite arithmetic for the universal (6,3) Hom-support data.
The correspondence with the group problem is proved in the manuscript.
-/
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace CubeFinite15
'''
out+=f'def relationRows : List Nat := {li(rows)}\n'
out+=f'def incomparableRows : List Nat := {li(inc)}\n'
out+=f'def hom : List (List Int) := {mat(H)}\n'
out+=f'def homInverse : List (List Int) := {mat(J)}\n'
out+='''
def rel (i j : Nat) : Bool := (relationRows.getD i 0).testBit j
def inc (i j : Nat) : Bool := (incomparableRows.getD i 0).testBit j
def nodes := List.range 41
def incomparablePairs : List (Nat × Nat) :=
  nodes.flatMap fun i => (nodes.filter (fun j => i < j && inc i j)).map (i, ·)

theorem relation_reflexive : nodes.all (fun i => rel i i) = true := by decide
theorem relation_antisymmetric :
    nodes.all (fun i => nodes.all (fun j => i == j || !(rel i j && rel j i))) = true := by decide
theorem relation_transitive :
    nodes.all (fun i => nodes.all (fun j =>
      !rel i j || ((relationRows.getD i 0) &&& (relationRows.getD j 0)) == relationRows.getD j 0))
      = true := by decide
theorem incomparability_exact :
    nodes.all (fun i => nodes.all (fun j => inc i j == (!(rel i j) && !(rel j i))))
      = true := by decide
theorem no_three_pairwise_incomparable :
    incomparablePairs.all (fun ij =>
      ((incomparableRows.getD ij.1 0) &&& (incomparableRows.getD ij.2 0)) == 0)
      = true := by decide
theorem forty_incomparable_pairs : incomparablePairs.length = 40 := by decide
theorem eighty_one_nonempty_antichains : nodes.length + incomparablePairs.length = 81 := by decide

def mul (a b : List (List Int)) : List (List Int) :=
  a.map fun row => (List.range b.length).map fun j =>
    (List.zipWith (· * ·) row (b.map (fun r => r.getD j 0))).sum
def identity (n : Nat) : List (List Int) :=
  (List.range n).map fun i => (List.range n).map fun j => if i == j then 1 else 0

theorem hom_left_inverse : mul homInverse hom = identity 27 := by decide
theorem hom_right_inverse : mul hom homInverse = identity 27 := by decide

#print axioms relation_reflexive
#print axioms relation_antisymmetric
#print axioms relation_transitive
#print axioms incomparability_exact
#print axioms no_three_pairwise_incomparable
#print axioms forty_incomparable_pairs
#print axioms eighty_one_nonempty_antichains
#print axioms hom_left_inverse
#print axioms hom_right_inverse
end CubeFinite15
'''
(HERE/'CubeFinite15.lean').write_text(out)
print(json.dumps({'nodes':n,'hom_dimension':H.rows,'hom_determinant':int(H.det()),
                  'bytes':len(out)}))
