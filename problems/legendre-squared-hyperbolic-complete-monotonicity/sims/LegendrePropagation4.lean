import Lean

/-! All-order algebraic core of squared-variable Riccati sign propagation.
    No calculus library is available in this core-only toolchain.  The
    hypotheses below explicitly isolate the analytic bridges: the origin
    values, the differentiated ODE, the positive integral average, and the
    first-zero principle. The coefficient type is arbitrary, not a finite
    rational test. -/
namespace LegendrePropagation4
open Lean.Grind Std

variable {R : Type} [CommRing R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

omit [LawfulOrderLT R] in
private theorem add_nn {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a+b := by
  have h := OrderedAdd.add_le_left ha b
  rw [AddCommMonoid.zero_add] at h
  exact Std.le_trans hb h

private theorem add_pn {a b : R} (ha : 0 < a) (hb : 0 ≤ b) : 0 < a+b := by
  have h := OrderedAdd.add_lt_left ha b
  rw [AddCommMonoid.zero_add] at h
  exact Std.lt_of_le_of_lt hb h

private theorem sum_nn (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.sum_cons]
    exact add_nn (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))

private theorem sum_p (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x)
    (hp : ∃ x ∈ xs, 0 < x) : 0 < xs.sum := by
  induction xs with
  | nil => simp at hp
  | cons a xs ih =>
    rw [List.sum_cons]
    obtain ⟨x, hx, hxp⟩ := hp
    have htail : ∀ x ∈ xs, 0 ≤ x := fun x hx => h x (by simp [hx])
    rcases List.mem_cons.mp hx with heq | hm
    · subst x
      exact add_pn hxp (sum_nn xs htail)
    · have hpos := ih htail ⟨x, hm, hxp⟩
      rw [Semiring.add_comm]
      exact add_pn hpos (h a (by simp))

-- F_r=(-1)^r G^(r), A_r=(-1)^r A^(r), C_r=(-1)^r C^(r),
-- B_j=(-1)^(j-1) B^(j) for j>=1.  w(r,j)=binom(r,j) in the ODE.
-- The j=0 contribution C_0 A_r is kept separate. The second convolution
-- uses (2tA)'=A+G, so only A_j,F_j of lower order occur here.
def tail (w : Nat → Nat → R) (F A C B : Nat → R → R) (r : Nat) (t : R) : R :=
  ((List.range r).map fun j => w r (j+1) *
    (C (j+1) t * A (r-(j+1)) t +
      (A j t + F j t + B (j+1) t) * F (r-(j+1)) t)).sum

theorem tail_nonneg (w : Nat → Nat → R) (F A C B : Nat → R → R)
    (r : Nat) (t : R)
    (hw : ∀ j, 0 ≤ w r j)
    (hF : ∀ j < r, 0 ≤ F j t) (hA : ∀ j < r, 0 ≤ A j t)
    (hC : ∀ j, 0 ≤ C j t) (hB : ∀ j, 0 ≤ B j t) :
    0 ≤ tail w F A C B r t := by
  unfold tail
  apply sum_nn
  intro x hx
  obtain ⟨j, hj, rfl⟩ := List.mem_map.mp hx
  have hjr := List.mem_range.mp hj
  have hsub : r-(j+1) < r := by omega
  exact OrderedRing.mul_nonneg (hw _) (add_nn
    (OrderedRing.mul_nonneg (hC _) (hA _ hsub))
    (OrderedRing.mul_nonneg (add_nn (add_nn (hA _ hjr) (hF _ hjr)) (hB _))
      (hF _ hsub)))

theorem tail_pos (w : Nat → Nat → R) (F A C B : Nat → R → R)
    (r : Nat) (t : R) (hr : 0 < r)
    (hw : ∀ j, 0 ≤ w r j) (hw1 : 0 < w r 1)
    (hF : ∀ j < r, 0 < F j t) (hA : ∀ j < r, 0 < A j t)
    (hC : ∀ j, 0 ≤ C j t) (hB : ∀ j, 0 ≤ B j t) :
    0 < tail w F A C B r t := by
  unfold tail
  apply sum_p
  · intro x hx
    obtain ⟨j, hj, rfl⟩ := List.mem_map.mp hx
    have hjr := List.mem_range.mp hj
    have hsub : r-(j+1) < r := by omega
    exact OrderedRing.mul_nonneg (hw _) (add_nn
      (OrderedRing.mul_nonneg (hC _) (Std.le_of_lt (hA _ hsub)))
      (OrderedRing.mul_nonneg
        (add_nn (add_nn (Std.le_of_lt (hA _ hjr)) (Std.le_of_lt (hF _ hjr))) (hB _))
        (Std.le_of_lt (hF _ hsub))))
  · have hs : r-(0+1) < r := by omega
    refine ⟨_, List.mem_map.mpr ⟨0, List.mem_range.mpr hr, rfl⟩, ?_⟩
    apply OrderedRing.mul_pos hw1
    have hprod := OrderedRing.mul_pos
      (add_pn (add_pn (hA 0 hr) (Std.le_of_lt (hF 0 hr))) (hB (0+1)))
      (hF _ hs)
    rw [Semiring.add_comm]
    exact add_pn hprod (OrderedRing.mul_nonneg (hC _) (Std.le_of_lt (hA _ hs)))

-- At the origin, after subtracting the j=0 term, the ODE is
-- d_r F_r(0)=tail, with d_r=(2r+1)-1/(2r+1)>0 for r>0.
-- a_r(0)=F_r(0)/(2r+1) preserves strict positivity. This gives a
-- second, non-imaginary-angle proof of the initial signs.
theorem origin_signs (w : Nat → Nat → R) (F A C B : Nat → R → R)
    (d : Nat → R)
    (hbase : 0 < F 0 0) (hscale : ∀ j, 0 < F j 0 → 0 < A j 0)
    (hw : ∀ r j, 0 ≤ w r j) (hw1 : ∀ r, 0 < r → 0 < w r 1)
    (hC : ∀ j, 0 ≤ C j 0) (hB : ∀ j, 0 ≤ B j 0)
    (hd : ∀ r, 0 < r → 0 < d r)
    (hEq : ∀ r, 0 < r → d r * F r 0 = tail w F A C B r 0) :
    ∀ r, 0 < F r 0 := by
  intro r
  induction r using Nat.strongRecOn with
  | ind r ih =>
    by_cases hr : r = 0
    · simpa [hr] using hbase
    · have hp : 0 < r := by omega
      have ht := tail_pos w F A C B r 0 hp (hw r) (hw1 r hp)
        ih (fun j hj => hscale j (ih j hj)) hC hB
      rw [← hEq r hp] at ht
      rcases (OrderedRing.mul_pos_iff.mp ht) with ⟨_, h⟩ | ⟨h, _⟩
      · exact h
      · exact False.elim (Std.not_lt_of_ge (Std.le_of_lt (hd r hp)) h)

-- Global propagation. The analytic first-zero premise records both the
-- first zero and the sign of the ordinary derivative D_r there; avg records
-- strict positivity of the integral A_r using arguments strictly below T.
-- Thus the theorem cannot be mistaken for an end-to-end calculus proof.
theorem all_signs (w : Nat → Nat → R) (F A C B D : Nat → R → R)
    (M : R → R) (L : Nat → R)
    (hw : ∀ r j, 0 ≤ w r j)
    (hC : ∀ j t, 0 < t → 0 ≤ C j t)
    (hC0 : ∀ t, 0 < t → 0 < C 0 t)
    (hB : ∀ j t, 0 < t → 0 ≤ B j t)
    (hinit : ∀ r, 0 < F r 0)
    (firstZero : ∀ r, 0 < F r 0 → ¬ (∀ t, 0 ≤ t → 0 < F r t) →
       ∃ T, 0 < T ∧ F r T = 0 ∧ D r T ≤ 0 ∧
          (∀ s, 0 ≤ s → s < T → 0 < F r s))
    (avg : ∀ r T, 0 < T → (∀ s, 0 ≤ s → s < T → 0 < F r s) → 0 < A r T)
    (hEq : ∀ r t, 0 < t → (2*t)*D r t + (L r + M t)*F r t =
       C 0 t * A r t + tail w F A C B r t) :
    ∀ r t, 0 ≤ t → 0 < F r t := by
  intro r
  induction r using Nat.strongRecOn with
  | ind r ih =>
    apply Classical.byContradiction
    intro hbad
    obtain ⟨T, hT, hz, hD, hbefore⟩ := firstZero r (hinit r) hbad
    have hAr := avg r T hT hbefore
    have hF : ∀ j < r, 0 ≤ F j T := fun j hj => Std.le_of_lt (ih j hj T (Std.le_of_lt hT))
    have hA : ∀ j < r, 0 ≤ A j T := fun j hj =>
      Std.le_of_lt (avg j T hT (fun s hs _ => ih j hj s hs))
    have ht := tail_nonneg w F A C B r T (hw r) hF hA
      (fun j => hC j T hT) (fun j => hB j T hT)
    have hright := add_pn (OrderedRing.mul_pos (hC0 T hT) hAr) ht
    rw [← hEq r T hT, hz, Semiring.mul_zero, Semiring.add_zero] at hright
    have htwo : (0 : R) < 2 := by grind
    have hp := OrderedRing.mul_pos htwo hT
    rcases OrderedRing.mul_pos_iff.mp hright with ⟨_, hd⟩ | ⟨hn, _⟩
    · exact Std.not_lt_of_ge hD hd
    · exact Std.not_lt_of_ge (Std.le_of_lt hp) hn

-- Field-specific checks for the exact Legendre origin factors q=2r+1.
theorem origin_coefficient_pos {K : Type} [Field K] [LE K] [LT K]
    [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]
    (q : K) (hq : 1 < q) : 0 < q - q⁻¹ := by
  have hp := Std.lt_trans (OrderedRing.zero_lt_one (R := K)) hq
  have hqq := OrderedRing.mul_lt_mul_of_pos_right hq hp
  rw [Semiring.one_mul] at hqq
  have hh : (1 : K) < q*q := Std.lt_trans hq hqq
  have hinv := (Field.IsOrdered.mul_inv_lt_iff_lt_mul (1 : K) q hp).mpr hh
  rw [Semiring.one_mul] at hinv
  exact OrderedAdd.sub_pos_iff.mpr hinv

theorem origin_average_pos {K : Type} [Field K] [LE K] [LT K]
    [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]
    (f q : K) (hf : 0 < f) (hq : 0 < q) : 0 < f*q⁻¹ :=
  OrderedRing.mul_pos hf (Field.IsOrdered.inv_pos_iff.mpr hq)

#print axioms origin_coefficient_pos
#print axioms origin_average_pos
#print axioms tail_nonneg
#print axioms tail_pos
#print axioms origin_signs
#print axioms all_signs
end LegendrePropagation4
