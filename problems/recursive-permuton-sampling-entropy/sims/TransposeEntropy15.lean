import Std

namespace TransposeEntropy15

-- The root digit permutation on a square m by m grid.
def transpose (m i : Nat) : Nat := (i % m) * m + i / m

theorem row_col_code (m r c : Nat) (hc : c < m) :
    (r*m+c)/m = r ∧ (r*m+c)%m = c := by
  have hm : 0 < m := by omega
  rw [Nat.add_comm (r*m) c, Nat.add_mul_div_right c r hm,
      Nat.div_eq_of_lt hc, Nat.zero_add,
      Nat.add_mul_mod_self_right c r m, Nat.mod_eq_of_lt hc]
  exact ⟨rfl,rfl⟩

theorem code_lt (m r c : Nat) (hr : r < m) (hc : c < m) : r*m+c < m*m := by
  have h := Nat.mul_le_mul_right m (Nat.succ_le_of_lt hr)
  rw [Nat.succ_mul] at h
  omega

theorem transpose_formula (m r c : Nat) (hc : c < m) :
    transpose m (r*m+c) = c*m+r := by
  obtain ⟨hd,hm⟩ := row_col_code m r c hc
  simp [transpose,hd,hm]

theorem transpose_closed (m i : Nat) (hm : 0 < m) (hi : i < m*m) :
    transpose m i < m*m := by
  exact code_lt m (i%m) (i/m) (Nat.mod_lt i hm) ((Nat.div_lt_iff_lt_mul hm).2 hi)

theorem transpose_involution (m i : Nat) (hm : 0 < m) (hi : i < m*m) :
    transpose m (transpose m i) = i := by
  have hd : i/m < m := (Nat.div_lt_iff_lt_mul hm).2 hi
  unfold transpose at *
  obtain ⟨h1,h2⟩ := row_col_code m (i%m) (i/m) hd
  rw [h1,h2, Nat.mul_comm (i/m) m]
  exact Nat.div_add_mod i m

theorem transpose_injective (m : Nat) (hm : 0 < m) :
    ∀ i j, i < m*m → j < m*m → transpose m i = transpose m j → i=j := by
  intro i j hi hj he
  have h := congrArg (transpose m) he
  rwa [transpose_involution m i hm hi, transpose_involution m j hm hj] at h

-- Coarse row order is unaffected by any within-row rearrangement; similarly
-- for columns after transposing. This is the deterministic rank-coupling core.
theorem coarse_order (m r s c e : Nat) (hrs : r < s) (hc : c < m) :
    r*m+c < s*m+e := by
  have h := Nat.mul_le_mul_right m (Nat.succ_le_of_lt hrs)
  rw [Nat.succ_mul] at h
  omega

theorem coarse_column_order (m r s c e : Nat) (hr : r < m) (hc : c < m)
    (he : e < m) (hce : c < e) : transpose m (r*m+c) < transpose m (s*m+e) := by
  rw [transpose_formula m r c hc, transpose_formula m s e he]
  exact coarse_order m c e r s hce hr

-- Within each block, the two orderings differ only by a rank relabeling
-- fixing the block label. This abstract identity expresses the pattern
-- transformation P' = Y o P o X^{-1} without any order-specific assumptions.
theorem rank_relabel {A B C : Type} (x : A → B) (x' : A → B)
    (y : A → C) (y' : A → C) (X : B → B) (Xi : B → B)
    (Y : C → C) (P : B → C) (P' : B → C)
    (surj : ∀ b, ∃ a, x' a = b)
    (hx : ∀ a, X (x a) = x' a) (hxi : ∀ b, Xi (X b) = b)
    (hy : ∀ a, Y (y a) = y' a)
    (hp : ∀ a, P (x a) = y a) (hp' : ∀ a, P' (x' a) = y' a) :
    ∀ b, P' b = Y (P (Xi b)) := by
  intro b
  obtain ⟨a,ha⟩ := surj b
  rw [←ha, ←hx, hxi, hp, hy, hx, hp']

-- If the row and column blocks are equal for two rank maps on the same
-- labels, their induced rank relabeling preserves every coarse block.
theorem relabel_block {A B D : Type} (x x' : A → B) (X : B → B)
    (block : B → D) (surj : ∀ b, ∃ a, x a = b)
    (hx : ∀ a, X (x a) = x' a)
    (hb : ∀ a, block (x a) = block (x' a)) :
    ∀ b, block (X b) = block b := by
  intro b
  obtain ⟨a,ha⟩ := surj b
  rw [←ha,hx,←hb]

-- Exact arithmetic in the explicit example m=128, d=m^2. The analytic
-- geometric-tail bound is 14*d/(d-1)^2 + 2/(d-1); it is < 1/4.
theorem explicit_tail_bound :
    4 * (14 * 16384 + 2 * (16384-1)) < (16384-1)*(16384-1) := by decide

-- A lower 8/3 and upper 9/4 separate by at least 5/12 nats.
theorem gap_certificate : (8:Nat)*4 - 9*3 = 5 := by decide

-- The explicit stationary nonuniform weights have one numerator 1,
-- d-1 numerators 2, denominator 2d-1 (positive and normalized).
theorem split_numerators (d : Nat) (hd : 2 ≤ d) :
    1+2*(d-1)=2*d-1 ∧ 0 < 1 ∧ 2 < 2*d-1 := by omega

#print axioms row_col_code
#print axioms transpose_closed
#print axioms transpose_involution
#print axioms transpose_injective
#print axioms coarse_order
#print axioms coarse_column_order
#print axioms rank_relabel
#print axioms relabel_block
#print axioms explicit_tail_bound
#print axioms gap_certificate
#print axioms split_numerators
end TransposeEntropy15
