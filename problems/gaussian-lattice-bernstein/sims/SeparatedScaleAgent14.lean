import Std

namespace SeparatedScaleAgent14

def geom (a : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => geom a n + a^n

theorem geom_identity (a : Rat) (n : Nat) :
    (1-a)*geom a n=1-a^n := by
  induction n with
  | zero => simp [geom]; grind
  | succ n ih =>
    rw [geom, Rat.mul_add, ih, Rat.pow_succ]
    grind

theorem geom_nonneg (a : Rat) (ha : 0 ≤ a) (n : Nat) : 0 ≤ geom a n := by
  induction n with
  | zero => simp [geom]
  | succ n ih =>
    rw [geom]
    exact Rat.add_nonneg ih (Rat.pow_nonneg ha)

theorem geom_half_bound (a : Rat) (ha : 0 ≤ a) (ha' : a ≤ 1/2) (n : Nat) :
    geom a n ≤ 2 := by
  have hnon := geom_nonneg a ha n
  have hpow : 0 ≤ a^n := Rat.pow_nonneg ha
  have hgeom := geom_identity a n
  have hmul := Rat.mul_le_mul_of_nonneg_right (show (1/2 : Rat) ≤ 1-a by grind) hnon
  grind

theorem deletion_budget (a : Rat) (ha : 0 ≤ a) (ha' : a ≤ 1/2) (n : Nat) :
    a*geom a n ≤ 2*a := by
  rw [Rat.mul_comm 2 a]
  exact Rat.mul_le_mul_of_nonneg_left (geom_half_bound a ha ha' n) ha

theorem absorb_total (B D E : Rat) (h1 : B ≤ D+E) (h2 : E ≤ B/2) : B ≤ 2*D := by
  grind

def scaledDifference (m : Nat → Rat) (L : Rat) (K j : Nat) : Rat :=
  m j - (L^j * m j)/L^K

theorem scaled_moments_cancel (m : Nat → Rat) (L : Rat) (K j : Nat)
    (hL : 0 < L) (hbelow : ∀ i, i < K → m i=0) (hj : j ≤ K) :
    scaledDifference m L K j = 0 := by
  rcases Nat.lt_or_eq_of_le hj with hlt | heq
  · simp [scaledDifference,hbelow j hlt]; grind
  · subst j
    have hp0 : 0 < L^K := Rat.pow_pos hL
    have hp : L^K ≠ 0 := by grind
    unfold scaledDifference
    rw [Rat.mul_comm (L^K), Rat.mul_div_cancel hp, Rat.sub_self]

inductive MergeTree where
  | leaf
  | merge (left right : MergeTree)

def leaves : MergeTree → Nat
  | .leaf => 1
  | .merge l r => leaves l + leaves r

def vertices : MergeTree → Nat
  | .leaf => 1
  | .merge l r => 1 + vertices l + vertices r

theorem tree_count (t : MergeTree) : vertices t+1=2*leaves t := by
  induction t with
  | leaf => decide
  | merge l r il ir =>
    simp [vertices,leaves,Nat.mul_add]
    omega

#print axioms geom_identity
#print axioms geom_nonneg
#print axioms geom_half_bound
#print axioms deletion_budget
#print axioms absorb_total
#print axioms scaled_moments_cancel
#print axioms tree_count
end SeparatedScaleAgent14
