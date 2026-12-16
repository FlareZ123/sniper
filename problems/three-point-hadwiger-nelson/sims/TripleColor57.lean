import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace TripleColor57

def coord (i : Fin 9) : Int := Int.ofNat i.val - 4

def max3 (a b c : Nat) : Nat := max (max a b) c

def nearPattern (x y z : Int) : Prop :=
  let a := x.natAbs
  let b := y.natAbs
  let c := z.natAbs
  let m := max3 a b c
  let s := a + b + c
  ((x % 2 = 0 ∧ y % 2 = 0 ∧ z % 2 = 0) ∧
    ((0 < s ∧ m ≤ 2) ∨ (m = 4 ∧ s = 4))) ∨
  ((x % 2 = 1 ∧ y % 2 = 1 ∧ z % 2 = 1) ∧ m ≤ 3 ∧ s ≤ 5)

instance (x y z : Int) : Decidable (nearPattern x y z) := by
  unfold nearPattern
  infer_instance

theorem residue_census : ∀ i j k : Fin 9,
    nearPattern (coord i) (coord j) (coord k) →
    (3 * coord i + 5 * coord j - 6 * coord k) % 30 ≠ 0 := by
  decide

theorem coordinate_encoding (x : Int) (h1 : -4 ≤ x) (h2 : x ≤ 4) :
    ∃ i : Fin 9, coord i = x := by
  let n : Nat := (x + 4).toNat
  have hn : n < 9 := by omega
  exact ⟨⟨n, hn⟩, by unfold coord; dsimp [n]; omega⟩

theorem global_residue_exclusion (x y z : Int)
    (hx : -4 ≤ x ∧ x ≤ 4) (hy : -4 ≤ y ∧ y ≤ 4) (hz : -4 ≤ z ∧ z ≤ 4)
    (hp : nearPattern x y z) : (3*x+5*y-6*z) % 30 ≠ 0 := by
  obtain ⟨i, hi⟩ := coordinate_encoding x hx.1 hx.2
  obtain ⟨j, hj⟩ := coordinate_encoding y hy.1 hy.2
  obtain ⟨k, hk⟩ := coordinate_encoding z hz.1 hz.2
  rw [← hi, ← hj, ← hk] at hp ⊢
  exact residue_census i j k hp

theorem color_numerator (a b c : Int) :
    3*(2*a+c)+5*(2*b+c)-6*c = 2*(3*a+5*b+c) := by omega

theorem modulo_bridge (a b c : Int) :
    (3*a+5*b+c) % 15 = 0 ↔
    (3*(2*a+c)+5*(2*b+c)-6*c) % 30 = 0 := by
  rw [color_numerator]
  omega

theorem projection_support (x y : Int) (hx : x ≤ 2) (hxy : x+y ≤ 3) :
    2*(x-2)+(y-1) ≤ 0 := by omega

#print axioms residue_census
#print axioms coordinate_encoding
#print axioms global_residue_exclusion
#print axioms color_numerator
#print axioms modulo_bridge
#print axioms projection_support
end TripleColor57
