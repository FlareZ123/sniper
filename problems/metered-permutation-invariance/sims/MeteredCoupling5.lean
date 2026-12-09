import Std

namespace MeteredCoupling5

/-- With larger free set G and smaller free set H, choosing first free sites
    from the same preference and deleting them preserves inclusion. -/
theorem greedy_delete_mono {H G : Nat → Prop} {p x y : Nat}
    (incl : ∀ z, H z → G z)
    (_hx : G x) (hy : H y)
    (px : p ≤ x) (py : p ≤ y)
    (firstG : ∀ z, p ≤ z → G z → x ≤ z)
    (firstH : ∀ z, p ≤ z → H z → y ≤ z) :
    ∀ z, H z ∧ z ≠ y → G z ∧ z ≠ x := by
  intro z hz
  refine ⟨incl z hz.1, ?_⟩
  intro e
  subst z
  have hxy := firstG y py (incl y hy)
  have hyx := firstH x px hz.1
  exact hz.2 (Nat.le_antisymm hxy hyx)

/-- Common scheduled release preserves the same inclusion. -/
theorem common_release_mono {H G : Nat → Prop} {r : Nat}
    (h : ∀ z, H z → G z) :
    ∀ z, H z ∨ z = r → G z ∨ z = r := by
  intro z hz
  exact hz.elim (fun q => Or.inl (h z q)) Or.inr

/-- If two full traces each extend the ghost occupied set by at most one
    site, any two disjoint occupied blocks of the first trace cannot both
    be broken in the second. This is the tagged resampling bridge. -/
theorem two_blocks_after_resample {P Q G A B : Nat → Prop}
    (ghostQ : ∀ x, G x → Q x)
    (one : ∀ x y, P x → P y → ¬ G x → ¬ G y → x = y)
    (pa : ∀ x, A x → P x) (pb : ∀ x, B x → P x)
    (disj : ∀ x, A x → ¬ B x) :
    (∀ x, A x → Q x) ∨ (∀ x, B x → Q x) := by
  classical
  by_cases ha : ∀ x, A x → Q x
  · exact Or.inl ha
  · right
    obtain ⟨x, hx⟩ := Classical.not_forall.mp ha
    obtain ⟨hax, hxq⟩ := not_imp.mp hx
    intro y hby
    apply Classical.byContradiction
    intro hyq
    have hxg : ¬ G x := fun h => hxq (ghostQ x h)
    have hyg : ¬ G y := fun h => hyq (ghostQ y h)
    have e := one x y (pa x hax) (pb y hby) hxg hyg
    exact disj x hax (e.symm ▸ hby)

/-- The earlier of two distinct first-free choices is occupied in the
    process making the later choice. -/
theorem earlier_choice_occupied {H : Nat → Prop} {p x y : Nat}
    (px : p ≤ x) (hxy : x < y)
    (firstH : ∀ z, p ≤ z → H z → y ≤ z) : ¬ H x := by
  intro hx
  exact Nat.not_le_of_lt hxy (firstH x px hx)

/-- The contraction coefficient is at most 1/16 in the new sufficient regime. -/
theorem contraction_integer {n B t s : Nat}
    (hts : t ≤ s) (hwide : 64 * B * s ≤ n) :
    16 * (4 * B * t) ≤ n := by
  have h := Nat.mul_le_mul_left (64 * B) hts
  have e : 16 * (4 * B * t) = 64 * B * t := by simp [← Nat.mul_assoc]
  rw [e]
  omega

/-- The mismatch-envelope induction, stated after scaling by n^2/t.
    The analytic coupling supplies the step hypothesis. -/
theorem uniform_envelope (u : Nat → Rat) (a : Rat)
    (ha : a ≤ 1/16) (hzero : u 0 ≤ 44)
    (step : ∀ m, 0 < m → ∀ U : Rat,
      (∀ j, j < m → u j ≤ U) → u m ≤ a * U + 41) :
    ∀ m, u m ≤ 44 := by
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases hz : m = 0
    · simpa [hz] using hzero
    · have hstep := step m (by omega) 44 ih
      have hm := Rat.mul_le_mul_of_nonneg_right ha (show (0 : Rat) ≤ 44 by decide)
      have hc : (1/16 : Rat) * 44 + 41 ≤ 44 := by grind
      grind

/-- Cross-multiplied scalar margin: with n >= 64 B s the negative
    mismatch contribution and tagged-car loss leave at least 13/96. -/
theorem strict_margin_integer {n B t s : Nat}
    (hB : 0 < B) (hts : t ≤ s) (hwide : 64 * B * s ≤ n) :
    960 * s + 4224 * B * t ≤ 81 * n := by
  have hs : s ≤ B*s := by
    have h := Nat.mul_le_mul_right s (show 1 ≤ B by omega)
    simpa using h
  have ht := Nat.mul_le_mul_left B hts
  have hw := Nat.mul_le_mul_left 81 hwide
  have e : 81 * (64 * B * s) = 5184 * (B*s) := by simp [← Nat.mul_assoc]
  rw [e] at hw
  have e' : 4224 * B * t = 4224 * (B*t) := by rw [Nat.mul_assoc]
  rw [e']
  omega

/-- Integer count recurrence given strict cross-multiplied hazard ordering. -/
theorem recurrence_step {n A B C D E F : Nat}
    (horder : C ≤ A) (hh : B*C < D*A)
    (hE : E+B = n*A) (hF : F+D = n*C) : F < E := by
  have H := congrArg (fun z : Nat => z*C) hE
  have K := congrArg (fun z : Nat => z*A) hF
  simp only [Nat.add_mul] at H K
  have hcom : n*A*C = n*C*A := by ac_rfl
  rw [hcom] at H
  have hstrict : F*A < E*C := by omega
  have hle : E*C ≤ E*A := Nat.mul_le_mul_left E horder
  exact Nat.lt_of_mul_lt_mul_right (Nat.lt_of_lt_of_le hstrict hle)

/-- The all-length conclusion of adjacent hazard ordering. -/
theorem adjacent_counts {n s : Nat} {At Bt As Bs : Nat → Nat}
    (rt : ∀ m, At (m+1)+Bt m = n*At m)
    (rs : ∀ m, As (m+1)+Bs m = n*As m)
    (eq : ∀ m, m ≤ s → As m = At m)
    (haz : ∀ m, s ≤ m → Bt m * As m < Bs m * At m) :
    (∀ m, As m ≤ At m) ∧ (∀ m, s < m → As m < At m) := by
  have H : ∀ m, As m ≤ At m ∧ (s < m → As m < At m) := by
    intro m
    induction m with
    | zero => have h := eq 0 (by omega); omega
    | succ m ih =>
      by_cases h : s ≤ m
      · have hk := recurrence_step ih.1 (haz m h) (rt m) (rs m)
        omega
      · have he := eq (m+1) (by omega)
        omega
  exact ⟨fun m => (H m).1, fun m => (H m).2⟩

end MeteredCoupling5

#print axioms MeteredCoupling5.greedy_delete_mono
#print axioms MeteredCoupling5.common_release_mono
#print axioms MeteredCoupling5.two_blocks_after_resample
#print axioms MeteredCoupling5.earlier_choice_occupied
#print axioms MeteredCoupling5.contraction_integer
#print axioms MeteredCoupling5.uniform_envelope
#print axioms MeteredCoupling5.strict_margin_integer
#print axioms MeteredCoupling5.recurrence_step
#print axioms MeteredCoupling5.adjacent_counts
