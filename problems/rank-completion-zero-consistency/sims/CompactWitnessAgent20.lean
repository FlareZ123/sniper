import Std

/- The baseline row of the compact binary witness is all ones. Subtracting
   it from the other rows produces the triangular equations represented
   by extra below. This verifies the kernel obstruction, for every size
   and arbitrary values of the three missing entries, over exact rationals.
   The paper gives the identical argument over C. -/

def extra (m : Nat) (u v w : Rat) (x : Fin (m+4) → Rat)
    (i : Fin (m+4)) : Rat :=
  if i.val = 0 then u * x ⟨1, by omega⟩
  else if i.val = 1 then v * x ⟨2, by omega⟩
  else if i.val = 2 then w * x ⟨3, by omega⟩
  else 0

def baseline (m : Nat) (x : Fin (m+4) → Rat) (last : Rat) : Rat :=
  (List.ofFn x).sum + last

theorem zeros_sum (n : Nat) : (List.ofFn (fun _ : Fin n => (0 : Rat))).sum = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [List.ofFn_succ, List.sum_cons]
    change (0 : Rat) + (List.ofFn (fun _ : Fin n => (0 : Rat))).sum = 0
    rw [ih, Rat.zero_add]

theorem compact_kernel (m : Nat) (u v w : Rat)
    (x : Fin (m+4) → Rat) (last : Rat)
    (hbase : baseline m x last = 0)
    (hrows : ∀ i, baseline m x last + x i + extra m u v w x i = 0) :
    (∀ i, x i = 0) ∧ last = 0 := by
  have hlarge (i : Fin (m+4)) (hi : 3 ≤ i.val) : x i = 0 := by
    have h := hrows i
    have h0 : i.val ≠ 0 := by omega
    have h1 : i.val ≠ 1 := by omega
    have h2 : i.val ≠ 2 := by omega
    simpa [extra, hbase, h0, h1, h2, Rat.zero_add, Rat.add_zero] using h
  have hx3 : x ⟨3, by omega⟩ = 0 := hlarge _ (by simp)
  have hx2 : x ⟨2, by omega⟩ = 0 := by
    have h := hrows ⟨2, by omega⟩
    change baseline m x last + x ⟨2, by omega⟩ + w * x ⟨3, by omega⟩ = 0 at h
    rw [hbase, hx3, Rat.mul_zero, Rat.zero_add, Rat.add_zero] at h
    exact h
  have hx1 : x ⟨1, by omega⟩ = 0 := by
    have h := hrows ⟨1, by omega⟩
    change baseline m x last + x ⟨1, by omega⟩ + v * x ⟨2, by omega⟩ = 0 at h
    rw [hbase, hx2, Rat.mul_zero, Rat.zero_add, Rat.add_zero] at h
    exact h
  have hx0 : x ⟨0, by omega⟩ = 0 := by
    have h := hrows ⟨0, by omega⟩
    change baseline m x last + x ⟨0, by omega⟩ + u * x ⟨1, by omega⟩ = 0 at h
    rw [hbase, hx1, Rat.mul_zero, Rat.zero_add, Rat.add_zero] at h
    exact h
  have hall (i : Fin (m+4)) : x i = 0 := by
    by_cases h0 : i.val = 0
    · have h : i = ⟨0, by omega⟩ := Fin.ext h0
      rw [h]; exact hx0
    by_cases h1 : i.val = 1
    · have h : i = ⟨1, by omega⟩ := Fin.ext h1
      rw [h]; exact hx1
    by_cases h2 : i.val = 2
    · have h : i = ⟨2, by omega⟩ := Fin.ext h2
      rw [h]; exact hx2
    exact hlarge i (by omega)
  refine ⟨hall, ?_⟩
  have hfun : x = fun _ => 0 := funext hall
  unfold baseline at hbase
  rw [hfun, zeros_sum, Rat.zero_add] at hbase
  exact hbase

/- Deleting one row and one column cannot cover all three matching holes.
   Therefore every (n-1)-square minor of the compact witness is incomplete. -/
theorem three_holes_survive (i j : Nat) :
    ∃ k : Nat, k < 3 ∧ k ≠ i ∧ k+1 ≠ j := by
  by_cases h0 : 0 = i ∨ 1 = j
  · by_cases h1 : 1 = i ∨ 2 = j
    · exact ⟨2, by omega, by omega, by omega⟩
    · exact ⟨1, by omega, by omega, by omega⟩
  · exact ⟨0, by omega, by omega, by omega⟩
