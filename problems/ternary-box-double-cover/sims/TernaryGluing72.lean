import Std

namespace TernaryGluing72

-- Core per-mask charge identity. A mask cannot meet both distinguished
-- all-pair boxes, so at least one intersection count vanishes.
theorem charge_identity (a b u v : Nat)
    (hu : u ≤ a) (hv : v ≤ b) (hz : u = 0 ∨ v = 0) :
    (a-u)*(b-v) + b*u + a*v = a*b := by
  rcases hz with h | h
  · subst u
    simp only [Nat.sub_zero, Nat.mul_zero, Nat.add_zero]
    rw [← Nat.mul_add, Nat.sub_add_cancel hv]
  · subst v
    simp only [Nat.sub_zero, Nat.mul_zero, Nat.add_zero]
    rw [Nat.mul_comm b u, ← Nat.add_mul, Nat.sub_add_cancel hu]

-- Aggregate the identity over an arbitrary finite list of masks.
def valid (a b : Nat) (z : Nat × Nat) : Prop :=
  z.1 ≤ a ∧ z.2 ≤ b ∧ (z.1 = 0 ∨ z.2 = 0)

def sumU (xs : List (Nat × Nat)) : Nat := (xs.map Prod.fst).sum

def sumV (xs : List (Nat × Nat)) : Nat := (xs.map Prod.snd).sum

def sumW (a b : Nat) (xs : List (Nat × Nat)) : Nat :=
  (xs.map fun z => (a-z.1)*(b-z.2)).sum

theorem aggregate (a b : Nat) (xs : List (Nat × Nat))
    (h : ∀ z ∈ xs, valid a b z) :
    sumW a b xs + b*sumU xs + a*sumV xs = xs.length*(a*b) := by
  induction xs with
  | nil => simp [sumU, sumV, sumW]
  | cons z zs ih =>
    have hz := h z (List.mem_cons_self)
    have tail := ih (fun q hq => h q (List.mem_cons_of_mem z hq))
    have head := charge_identity a b z.1 z.2 hz.1 hz.2.1 hz.2.2
    simp only [sumW, sumU, sumV, List.map_cons, List.sum_cons,
      List.length_cons, Nat.mul_add, Nat.add_mul, Nat.one_mul] at *
    omega

-- The three combinatorial counting inequalities imply the exact lower bound.
theorem gluing_lower (a b c c1 c2 U V W : Nat)
    (ha : 0 < a) (hb : 0 < b)
    (hw : W + b*U + a*V = c*(a*b))
    (ht : a*b*((a-1)*(b-1)) ≤ W)
    (hu : a*c2 ≤ U) (hv : b*c1 ≤ V) :
    c1+c2+(a-1)*(b-1) ≤ c := by
  have hU := Nat.mul_le_mul_left b hu
  have hV := Nat.mul_le_mul_left a hv
  have hC : (a*b)*(c1+c2+(a-1)*(b-1)) ≤ (a*b)*c := by
    calc
      (a*b)*(c1+c2+(a-1)*(b-1)) =
          a*b*((a-1)*(b-1)) + b*(a*c2) + a*(b*c1) := by
            simp only [Nat.mul_add]
            ac_rfl
      _ ≤ W + b*U + a*V := by omega
      _ = (a*b)*c := by rw [hw, Nat.mul_comm c]
  exact Nat.le_of_mul_le_mul_left hC (Nat.mul_pos ha hb)

-- Padding is the one-sided version: all odd tests of the first factor
-- are available, and no disjointness of the first projection is required.
theorem padding_lower (a b c c1 V W : Nat) (ha : 0 < a) (hb : 0 < b)
    (hw : W + a*V = c*(a*b))
    (ht : a*b*(a*(b-1)) ≤ W) (hv : b*c1 ≤ V) :
    c1+a*(b-1) ≤ c := by
  have hV := Nat.mul_le_mul_left a hv
  have hC : (a*b)*(c1+a*(b-1)) ≤ (a*b)*c := by
    calc
      (a*b)*(c1+a*(b-1)) = a*b*(a*(b-1)) + a*(b*c1) := by
        simp only [Nat.mul_add]
        ac_rfl
      _ ≤ W + a*V := by omega
      _ = (a*b)*c := by rw [hw, Nat.mul_comm c]
  exact Nat.le_of_mul_le_mul_left hC (Nat.mul_pos ha hb)

#print axioms charge_identity
#print axioms aggregate
#print axioms gluing_lower
#print axioms padding_lower

end TernaryGluing72
