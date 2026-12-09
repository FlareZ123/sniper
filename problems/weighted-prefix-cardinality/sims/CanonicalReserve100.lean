import Std
namespace CanonicalReserve100

def expand (xs : List Nat) : List Nat :=
  xs.flatMap (fun x => [x, 2*x])

theorem sum_expand (xs : List Nat) : (expand xs).sum = 3*xs.sum := by
  induction xs with
  | nil => simp [expand]
  | cons x xs ih =>
    simp [expand, List.flatMap_cons, Nat.mul_add] at *
    omega

theorem expansion_group_mass (xs : List Nat) (w : Nat) (h : xs.sum = w) :
    xs.sum = w ∧ (xs.map (fun x => 2*x)).sum = 2*w := by
  constructor
  · exact h
  · have aux : ∀ ys : List Nat, (ys.map (fun x => 2*x)).sum = 2*ys.sum := by
      intro ys
      induction ys with
      | nil => simp
      | cons y ys ih => simp [ih, Nat.mul_add]
    rw [aux, h]

-- Move the half-weight marked token's a-child into the old b-child block.
theorem final_half_mark_repartition (w : Nat) (rest : List Nat)
    (hr : (w :: rest).sum = 2*w) :
    (w :: expand rest).sum = 4*w ∧ 2*w + (w :: expand rest).sum = 6*w := by
  simp only [List.sum_cons] at hr ⊢
  rw [sum_expand]
  omega

-- Exchange two threatened tokens for their unused double-weight partner.
theorem threatened_mark_carry (w : Nat) (other : List Nat) :
    (w :: w :: other).sum = (2*w :: other).sum ∧ [w,w].sum = 2*w := by
  simp [Nat.two_mul, Nat.add_assoc]

def skeletonMass : Nat → Nat
  | 0 => 1
  | h+1 => skeletonMass h + 2^(h+1)

theorem skeleton_mass (h : Nat) : skeletonMass h + 1 = 2^(h+1) := by
  induction h with
  | zero => decide
  | succ h ih =>
    simp only [skeletonMass]
    rw [Nat.pow_succ (m := h+1)]
    omega

def cap (R : Nat) : Nat := (R+1).log2 - 1

theorem log2_cap (R : Nat) (hr : 0 < R) :
    1 ≤ (R+1).log2 ∧ R.log2 ≤ cap R + 1 := by
  have h1 : 1 ≤ (R+1).log2 := (Nat.le_log2 (by omega)).2 (by simp; omega)
  have h2 : R.log2 ≤ (R+1).log2 := by
    apply (Nat.le_log2 (by omega)).2
    have hh := (Nat.le_log2 (by omega : R ≠ 0)).1 (Nat.le_refl R.log2)
    omega
  unfold cap
  omega

theorem cap_mass (R : Nat) (hr : 0 < R) : skeletonMass (cap R) ≤ R := by
  have h1 := (log2_cap R hr).1
  have h2 : cap R + 1 = (R+1).log2 := by unfold cap; omega
  have hs := skeleton_mass (cap R)
  rw [h2] at hs
  have hp := (Nat.le_log2 (by omega : R+1 ≠ 0)).1 (Nat.le_refl (R+1).log2)
  omega

theorem protected_rank_step (k D prev R : Nat) (hr : 0 < R)
    (hprev : k ≤ D+1+prev) (hR : k+1 ≤ D+R.log2) :
    k+1 ≤ D+1+min (prev+1) (cap R) := by
  have hc := (log2_cap R hr).2
  omega

theorem scalar_ancestor_bound (k a R D : Nat) (hr : 0 < R)
    (ha : 2^a ≤ R) (hd : a+D = k) : k ≤ R.log2+D := by
  have h := (Nat.le_log2 (by omega : R ≠ 0)).2 ha
  omega

theorem marker_leaf_lower (n d M : Nat) (hM : 0 < M)
    (h : 2^d*M ≤ n*M) : 2^d ≤ n := by
  exact Nat.le_of_mul_le_mul_right h hM

theorem marker_leaf_upper (d w : Nat) :
    2*w + (2^(d+1)-2)*w = 2^(d+1)*w := by
  have hp : 2 ≤ 2^(d+1) := Nat.pow_le_pow_right (n := 2) (by decide) (by omega : 1 ≤ d+1)
  rw [← Nat.add_mul]
  congr 1
  omega

#print axioms sum_expand
#print axioms expansion_group_mass
#print axioms final_half_mark_repartition
#print axioms threatened_mark_carry
#print axioms skeleton_mass
#print axioms log2_cap
#print axioms cap_mass
#print axioms protected_rank_step
#print axioms scalar_ancestor_bound
#print axioms marker_leaf_lower
#print axioms marker_leaf_upper
end CanonicalReserve100
