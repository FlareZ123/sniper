import Lean

namespace Harm77

def adj (u v : Fin 27) : Prop := u ≠ v ∧
  ((u.val < 8 ∧ v.val < 8) ∨
    ((u.val < 4 ∨ 8 ≤ u.val) ∧ (v.val < 4 ∨ 8 ≤ v.val)))

theorem noIndependentTriple (u v w : Fin 27)
    (huv : u ≠ v) (huw : u ≠ w) (hvw : v ≠ w)
    (a : ¬ adj u v) (b : ¬ adj u w) (c : ¬ adj v w) : False := by
  simp only [adj] at a b c
  omega

theorem matchingSize (m t : Nat) (h : 2*m+t=27) (ht : t≤2) : m=13 := by omega

def hIndex : Rat := 6/26 + 6/7 + 171/22 + 32/33 + 152/48

theorem exactHarmonic : hIndex = (13010:Rat)/1001 := by decide +kernel

theorem strictCounterexample : hIndex < 13 := by decide +kernel

#print axioms noIndependentTriple
#print axioms matchingSize
#print axioms exactHarmonic
#print axioms strictCounterexample
end Harm77
