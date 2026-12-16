import Std
namespace WindmillIntersection95

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

def profileOK (r d c k : Nat) : Prop :=
  choose (2*r-2-d+c) k + (r-1-c)*choose (2*r-2-d+c) (k-1)
    ≤ choose (3*r-d) (k-1)

instance (r d c k : Nat) : Decidable (profileOK r d c k) :=
  inferInstanceAs (Decidable (_ ≤ _))

theorem rank_four : ∀ d c : Fin 6, 1 ≤ c.val → c.val ≤ d.val →
    (∀ k : Fin 5, 1 ≤ k.val → 4-k.val ≤ d.val-c.val →
      profileOK 4 d.val c.val k.val) →
    (d.val = 3 → 2 ≤ c.val) ∧ (4 ≤ d.val → 3 ≤ c.val) := by decide

theorem bridge_3433_excluded : ¬ profileOK 4 3 1 2 := by decide

theorem rank4_intersection_42_excluded : ¬ profileOK 4 4 2 2 := by decide

theorem rank4_intersection_52_excluded : ¬ profileOK 4 5 2 1 := by decide

theorem logarithmic_core (r k a b : Nat) (hk : 1 ≤ k)
    (ha : 0 < a) (hbound : b < 2^(k-1)*a)
    (hprof : (r-k-2)*a ≤ b) : r < 2^(k-1)+k+2 := by
  apply Classical.byContradiction
  intro hn
  have h : 2^(k-1) ≤ r-k-2 := by omega
  have hmul := Nat.mul_le_mul_right a h
  omega

theorem same_side_hit (x y z : Nat) (hxy : x+y=1) (hyz : y+z=1) : x=z := by omega

#print axioms rank_four
#print axioms bridge_3433_excluded
#print axioms rank4_intersection_42_excluded
#print axioms rank4_intersection_52_excluded
#print axioms logarithmic_core
#print axioms same_side_hit
end WindmillIntersection95
