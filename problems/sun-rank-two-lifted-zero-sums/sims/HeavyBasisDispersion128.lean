import Std

/-! Core-Lean checks of the finite combinatorial span and no-wrap arithmetic
    in Agent128's heavy-basis rational-model theorem. No group-algebra or
    lattice-geometric theorem is assumed as an axiom. -/
namespace HeavyBasisDispersion128

/-- A walk with increments at most `2*w`, starting at zero, crosses a reached
    threshold in the interval `[T,T+2*w)`. -/
theorem crossing (a : Nat → Nat) (w T n : Nat) (hw : 0 < w)
    (hzero : a 0 = 0) (hstep : ∀ i, a (i+1) ≤ a i + 2*w)
    (hreach : T ≤ a n) : ∃ i ≤ n, T ≤ a i ∧ a i < T + 2*w := by
  induction n with
  | zero =>
    exact ⟨0, Nat.le_refl _, hreach, by omega⟩
  | succ n ih =>
    by_cases h : T ≤ a n
    · obtain ⟨i, hi, h1, h2⟩ := ih h
      exact ⟨i, by omega, h1, h2⟩
    · exact ⟨n+1, Nat.le_refl _, hreach, by have := hstep n; omega⟩

/-- A finite pigeonhole principle, using explicit `finRange` lists. -/
theorem no_injection_succ (J : Nat) (f : Fin (J+1) → Fin J)
    (hinj : ∀ x y, f x = f y → x = y) : False := by
  have hn : ((List.finRange (J+1)).map f).Nodup := by
    rw [List.nodup_iff_pairwise_ne]
    exact List.Pairwise.map f (fun x y hne he => hne (hinj x y he))
      (List.nodup_finRange (J+1))
  have hl := hn.length_le_of_subset (l₂ := List.finRange J)
      (fun x _ => List.mem_finRange x)
  simp at hl
  omega

/-- Actual finite span lemma, not a check of a numerical instance. If two
    walk positions in the same one of J boxes differ by at most w, the final
    coordinate cannot reach `3*w*J`. The proof uses all J+1 threshold crossings. -/
theorem span_lt (a : Nat → Nat) (box : Nat → Fin J)
    (w n : Nat) (hw : 0 < w) (hzero : a 0 = 0)
    (hstep : ∀ i, a (i+1) ≤ a i + 2*w)
    (hsame : ∀ i j, i ≤ n → j ≤ n → box i = box j → a i ≤ a j + w) :
    a n < 3*w*J := by
  apply Nat.lt_of_not_ge
  intro hreach
  let ex (r : Fin (J+1)) := crossing a w (3*w*r.val) n hw hzero hstep
      (Nat.le_trans (Nat.mul_le_mul_left (3*w) (by omega : r.val ≤ J)) hreach)
  let idx (r : Fin (J+1)) : Nat := Classical.choose (ex r)
  have spec (r : Fin (J+1)) : idx r ≤ n ∧ 3*w*r.val ≤ a (idx r) ∧
      a (idx r) < 3*w*r.val + 2*w := Classical.choose_spec (ex r)
  let f (r : Fin (J+1)) := box (idx r)
  have ordered (r s : Fin (J+1)) (h : r.val < s.val) : f r ≠ f s := by
    intro he
    have hmul := Nat.mul_le_mul_left (3*w) (by omega : r.val+1 ≤ s.val)
    rw [Nat.mul_add, Nat.mul_one] at hmul
    have hr := spec r
    have hs := spec s
    have hclose := hsame (idx s) (idx r) hs.1 hr.1 he.symm
    omega
  apply no_injection_succ J f
  intro r s he
  apply Fin.ext
  by_cases h : r.val < s.val
  · exact False.elim (ordered r s h he)
  · by_cases h' : s.val < r.val
    · exact False.elim (ordered s r h' he.symm)
    · omega

/-- No nonzero multiple of p^2 can fit in the scaled no-wrap bound. -/
theorem exact_of_scaled_bound (p q : Nat) (z : Int)
    (hp : 0 < p) (hq : 2 ≤ q)
    (hdiv : ((p*p : Nat) : Int) ∣ z)
    (hbound : q*q*z.natAbs ≤ 3*(p*p)) : z = 0 := by
  apply Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hdiv
  simp only [Int.natAbs_natCast]
  apply Nat.lt_of_not_ge
  intro hz
  have hq4 : 4 ≤ q*q := Nat.mul_le_mul hq hq
  have hprod := Nat.mul_le_mul hq4 hz
  have hp2 := Nat.mul_pos hp hp
  omega

/-- The actual products used for the common-denominator no-wrap estimate. -/
theorem no_wrap_products (p q j m : Nat) (z : Int)
    (hp : 0 < p) (hq : 2 ≤ q)
    (hj : q*j ≤ p) (hm : q*j*m ≤ p)
    (hdiv : ((p*p : Nat) : Int) ∣ z)
    (hbound : q*z.natAbs ≤ j*p*(2*m+1)) : z = 0 := by
  apply exact_of_scaled_bound p q z hp hq hdiv
  have h1 := Nat.mul_le_mul_left q hbound
  have h2 : 2*(q*j*m) + q*j ≤ 3*p := by omega
  have h3 := Nat.mul_le_mul_left p h2
  calc
    q*q*z.natAbs = q*(q*z.natAbs) := by ac_rfl
    _ ≤ q*(j*p*(2*m+1)) := h1
    _ = p*(2*(q*j*m)+q*j) := by simp only [Nat.mul_add, Nat.mul_one]; ac_rfl
    _ ≤ p*(3*p) := h3
    _ = 3*(p*p) := by ac_rfl

/-- Enough capacity for two reserved occurrences plus a small signed
    difference; larger-cell and contiguous-block uses are also covered. -/
theorem reserve_budget (p Q H k r u v : Nat)
    (hQ : 0 < Q) (hH : 16*p ≤ Q*H) (hk : 16*p ≤ Q*k)
    (hr : Q*r ≤ p) (hu : Q*u ≤ 2*p) (hv : Q*v ≤ 2*p) :
    r+u ≤ H ∧ r+v ≤ H ∧ r+u+v ≤ k := by
  constructor
  · apply Nat.le_of_mul_le_mul_left (c := Q) _ hQ
    rw [Nat.mul_add]; omega
  constructor
  · apply Nat.le_of_mul_le_mul_left (c := Q) _ hQ
    rw [Nat.mul_add]; omega
  · apply Nat.le_of_mul_le_mul_left (c := Q) _ hQ
    rw [Nat.mul_add, Nat.mul_add]; omega

/-- Bound the number of fixed-denominator signed chunks by summing their
    lengths, rather than multiplying by the number of fine cells. -/
theorem chunk_count (p Q J m N C G : Nat)
    (hm : 0 < m) (hfloor : p ≤ 2*Q*J*m) (hN : N ≤ 6*p)
    (hG : G ≤ 2*J) (hchunks : (C-G)*m ≤ N) :
    C ≤ 12*Q*J+2*J := by
  have h1 := Nat.mul_le_mul_left 6 hfloor
  have h2 : N ≤ (12*Q*J)*m := by
    calc
      N ≤ 6*p := hN
      _ ≤ 6*(2*Q*J*m) := h1
      _ = (12*Q*J)*m := by ac_rfl
  have h3 : C-G ≤ 12*Q*J := Nat.le_of_mul_le_mul_right (Nat.le_trans hchunks h2) hm
  omega

/-- The exact (unscaled) first-moment multiplication after chunk counting. -/
theorem moment_budget (p Q J C X Y : Nat)
    (hQ : 1 ≤ Q) (hC : C ≤ 12*Q*J+2*J)
    (hX : Q*X ≤ C*(4*J*p)) (hY : Q*Y ≤ C*(4*J*p)) :
    X+Y ≤ 128*J*J*p := by
  have h1 := Nat.mul_le_mul_right (4*J*p) hC
  have h2 : C*(4*J*p) ≤ 48*Q*J*J*p + 8*J*J*p := by
    calc
      C*(4*J*p) ≤ (12*Q*J+2*J)*(4*J*p) := h1
      _ = _ := by simp only [Nat.add_mul]; ac_rfl
  have h3 := Nat.mul_le_mul_right (8*J*J*p) hQ
  simp only [Nat.one_mul] at h3
  have h4 : 8*J*J*p ≤ 8*Q*J*J*p := by
    calc
      _ ≤ Q*(8*J*J*p) := h3
      _ = _ := by ac_rfl
  apply Nat.le_of_mul_le_mul_left (c := Q) _ (by omega)
  rw [Nat.mul_add]
  have hh48 : 48*Q*J*J*p = 48*(Q*J*J*p) := by ac_rfl
  have hh8 : 8*Q*J*J*p = 8*(Q*J*J*p) := by ac_rfl
  have hh112 : 112*Q*J*J*p = 112*(Q*J*J*p) := by ac_rfl
  rw [hh48] at h2
  rw [hh8] at h4
  have h5 : Q*X + Q*Y ≤ 112*Q*J*J*p := by rw [hh112]; omega
  have h6 := Nat.mul_le_mul_right (Q*J*J*p) (by decide : 112 ≤ 128)
  calc
    Q*X+Q*Y ≤ 112*Q*J*J*p := h5
    _ ≤ 128*Q*J*J*p := by simpa only [Nat.mul_assoc] using h6
    _ = Q*(128*J*J*p) := by ac_rfl

/-- The exceptional-cell budget is enough to retain the ordinary correction
    threshold. -/
theorem remaining_correction (p E : Nat) (hp : E+4 ≤ p) :
    4*p-1 ≤ 6*p-5-E := by omega

#print axioms crossing
#print axioms no_injection_succ
#print axioms span_lt
#print axioms exact_of_scaled_bound
#print axioms no_wrap_products
#print axioms reserve_budget
#print axioms chunk_count
#print axioms moment_budget
#print axioms remaining_correction
end HeavyBasisDispersion128
