import Lean

-- A nonnegative periodic table has a pointwise upper bound by its sum.
-- The manuscript identifies that sum with period * uniform mean.
theorem table_entry_le_sum (xs : List Nat) (x : Nat) (hx : x ∈ xs) : x ≤ xs.sum := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    simp only [List.mem_cons, List.sum_cons] at hx ⊢
    rcases hx with h | h
    · omega
    · have h' := ih h
      omega

-- Aggregate arbitrary local-period envelopes with a uniform multiplier.
theorem envelope_sum (xs : List (Nat × Nat)) (M : Nat)
    (h : ∀ a ∈ xs, a.1 ≤ M * a.2) :
    (xs.map Prod.fst).sum ≤ M * (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have h1 := h a (by simp)
    have h2 := ih (fun b hb => h b (by simp [hb]))
    rw [Nat.mul_add]
    omega

-- For a mean-zero real function, its L1 norm is twice its negative
-- mass. This is the cleared scalar identity; the Fourier bridge is prose.
theorem centered_l1 (pos neg cap : Int) (hmean : pos = neg)
    (hcap : neg ≤ cap) : pos + neg ≤ 2*cap := by omega

-- Exact global truncation accounting, in units of 1/(2*2^t).
-- The omitted mass loss costs <= 4/2^(t+1), the boundary <= 2/2^t.
theorem global_tail_gate (s err boundary : Int) (hs : 16 ≤ s)
    (herr : err ≤ 4) (hb : boundary ≤ 4) :
    -2*s + err + boundary ≤ -s := by omega

-- At a genuinely negative integral conditional minimum, full tilting
-- uses delta=1. If A <= 2M, the boundary is absorbed by the dyadic tail.
theorem dyadic_lower (t : Nat) : t + 1 ≤ 2^t := by
  induction t with
  | zero => decide
  | succ t ih => rw [Nat.pow_succ]; omega

theorem conditional_tail_gate (M t : Nat) (ht : 32*(M+1) ≤ t) :
    1 + 4*M ≤ 2^t := by
  have h := dyadic_lower t
  omega

-- Budget of large-prime incidences, after extracting p-1 from phi(m).
theorem incidence_sum (xs : List (Nat × Nat)) (Y : Nat)
    (h : ∀ a ∈ xs, Y*a.1 ≤ a.2) :
    Y * (xs.map Prod.fst).sum ≤ (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have h1 := h a (by simp)
    have h2 := ih (fun b hb => h b (by simp [hb]))
    rw [Nat.mul_add]
    omega

theorem heavy_count (xs : List Nat) (B : Nat)
    (h : ∀ x ∈ xs, B ≤ x) : B*xs.length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.length_cons, List.sum_cons]
    have h1 := h x (by simp)
    have h2 := ih (fun y hy => h y (by simp [hy]))
    rw [Nat.mul_add]
    omega

#print axioms table_entry_le_sum
#print axioms envelope_sum
#print axioms centered_l1
#print axioms global_tail_gate
#print axioms dyadic_lower
#print axioms conditional_tail_gate
#print axioms incidence_sum
#print axioms heavy_count
