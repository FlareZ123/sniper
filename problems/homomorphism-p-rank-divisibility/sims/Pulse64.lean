import Std

/-! Logical core of the projective translation filter.
   The operations are those of a two-dimensional vector space over F_p.
   The vector-space facts used here are explicitly hypotheses; this file
   proves the filter and counting reductions, not finite-group theory. -/
namespace Pulse64

section Translation

variable {K E : Type}
variable (add sub : E → E → E) (scale : K → E → E)
variable (zK : K) (zE : E) (C : E → Prop)

/-- A proper cone containing a vector off every nonzero line has no
    nonzero additive period. The basis hypothesis is the ordinary
    two-dimensional vector-space fact about independent pairs. -/
theorem no_nonzero_period
    (closed : ∀ a v, C v → C (scale a v))
    (preimage : ∀ a, a ≠ zK → ∀ v, C v →
      ∃ w, C w ∧ scale a w = v)
    (dist : ∀ a v w, scale a (add v w) = add (scale a v) (scale a w))
    (scale_zero : ∀ v, scale zK v = zE)
    (add_zero : ∀ v, add v zE = v)
    (offLine : ∀ d, d ≠ zE → ∃ v, C v ∧ ∀ a, v ≠ scale a d)
    (basis : ∀ d v, d ≠ zE → (∀ a, v ≠ scale a d) →
      ∀ u, ∃ a b, u = add (scale b v) (scale a d))
    (proper : ∃ u, ¬ C u)
    (d : E) (period : ∀ w, C w → C (add w d)) : d = zE := by
  by_cases hd : d = zE
  · exact hd
  exfalso
  have allScaled : ∀ a w, C w → C (add w (scale a d)) := by
    intro a w hw
    by_cases ha : a = zK
    · simpa [ha, scale_zero, add_zero] using hw
    · obtain ⟨v, hv, hscale⟩ := preimage a ha w hw
      have ht := closed a (add v d) (period v hv)
      rw [dist, hscale] at ht
      exact ht
  obtain ⟨v, hv, hoff⟩ := offLine d hd
  obtain ⟨u, hu⟩ := proper
  obtain ⟨a, b, hab⟩ := basis d v hd hoff u
  exact hu (hab ▸ allScaled a (scale b v) (closed b v hv))

/-- The gate family is C(V + x(w-v0)) for every w in C.
    It allows x=0 iff V lies in C; otherwise it forces V=x*v0.
    These are the exact operations used by the group pullbacks. -/
theorem pulse_exact
    (zeroScale : ∀ w, scale zK w = zE)
    (addZero : ∀ w, add w zE = w)
    (closed : ∀ a w, C w → C (scale a w))
    (nonzeroPreimage : ∀ a, a ≠ zK → ∀ v,
      ∃ w, scale a w = v)
    (nonzeroReflect : ∀ a, a ≠ zK → ∀ v, C (scale a v) → C v)
    (subZero : ∀ u v, sub u v = zE → u = v)
    (combine : ∀ a u w v,
      add (scale a u) (scale a (sub w v)) =
        scale a (add w (sub u v)))
    (combineSame : ∀ a w v,
      add (scale a v) (scale a (sub w v)) = scale a w)
    (periodFree : ∀ d, (∀ w, C w → C (add w d)) → d = zE)
    (v0 : E) (hv0 : C v0) (V : E) (x : K) :
    (∀ w, C w → C (add V (scale x (sub w v0)))) ↔
    (x = zK ∧ C V) ∨ (x ≠ zK ∧ V = scale x v0) := by
  constructor
  · intro H
    by_cases hx : x = zK
    · left
      exact ⟨hx, by simpa [hx, zeroScale, addZero] using H v0 hv0⟩
    · right
      obtain ⟨u, hu⟩ := nonzeroPreimage x hx V
      have per : ∀ w, C w → C (add w (sub u v0)) := by
        intro w hw
        have hh := H w hw
        rw [← hu, combine] at hh
        exact nonzeroReflect x hx _ hh
      have eq := subZero u v0 (periodFree (sub u v0) per)
      exact ⟨hx, by rw [← hu, eq]⟩
  · intro H w hw
    rcases H with ⟨hx, hV⟩ | ⟨_, hV⟩
    · simpa [hx, zeroScale, addZero] using hV
    · rw [hV, combineSame]
      exact closed x w hw

end Translation

section Counting

/-- Binary active flags with at most one active index. -/
def OnePulse {n : Nat} (f : Fin n → Bool) : Prop :=
  ∀ i j, f i = true → f j = true → i = j

def encode {n : Nat} : Option (Fin n) → Fin n → Bool
  | none => fun _ => false
  | some i => fun j => decide (i = j)

theorem encode_valid {n : Nat} (a : Option (Fin n)) : OnePulse (encode a) := by
  cases a with
  | none => simp [OnePulse, encode]
  | some k =>
    intro i j hi hj
    simp [encode] at hi hj
    exact hi.symm.trans hj

theorem encode_injective {n : Nat} : Function.Injective (@encode n) := by
  intro a b hab
  cases a with
  | none =>
    cases b with
    | none => rfl
    | some j =>
      have eq := congrFun hab j
      simp [encode] at eq
  | some i =>
    cases b with
    | none =>
      have eq := congrFun hab i
      simp [encode] at eq
    | some j =>
      have eq := congrFun hab i
      simp [encode] at eq
      exact congrArg some eq.symm

theorem encode_surjective {n : Nat} (f : Fin n → Bool) (hf : OnePulse f) :
    ∃ a : Option (Fin n), encode a = f := by
  classical
  by_cases h : ∃ i, f i = true
  · obtain ⟨i, hi⟩ := h
    refine ⟨some i, ?_⟩
    funext j
    by_cases hj : i = j
    · subst j
      simp [encode, hi]
    · have hnot : f j ≠ true := fun htrue => hj (hf i j hi htrue)
      have hz : f j = false := by cases hval : f j <;> simp_all
      simp [encode, hj, hz]
  · refine ⟨none, ?_⟩
    funext j
    have hz : f j = false := by
      cases hval : f j
      · rfl
      · exact False.elim (h ⟨j, hval⟩)
    simp [encode, hz]

/-- At odd characteristic a sum gate forbids two active bits. -/
theorem sum_gate_exclusion {K : Type} (add : K → K → K) (zero t a b : K)
    (ht0 : add t t ≠ zero) (htt : add t t ≠ t)
    (gate : add a b = zero ∨ add a b = t) : ¬ (a = t ∧ b = t) := by
  intro ⟨ha, hb⟩
  rw [ha, hb] at gate
  exact gate.elim ht0 htt

/-- Positive bit multiplicities do not restrict achievable residues. -/
theorem positive_slope (M d c b0 : Int) (hM : 0 < M) :
    ∃ b : Int, 1 ≤ b ∧ (c + d*b) % M = (c + d*b0) % M := by
  let b := b0 % M + M
  have hb : 1 ≤ b := by
    have h := Int.emod_nonneg b0 (by omega : M ≠ 0)
    dsimp [b]
    omega
  have hm : b % M = b0 % M := by
    dsimp [b]
    rw [Int.add_emod, Int.emod_self, Int.add_zero, Int.emod_emod]
    exact Int.emod_emod b0 M
  refine ⟨b, hb, ?_⟩
  rw [Int.add_emod c, Int.add_emod c, Int.mul_emod d b, Int.mul_emod d b0, hm]

/-- The adjusted cyclic term is C+(p-1)L even when C is a nonunit.
    If C and the required normalized value are in the same affine
    residue coset, a strictly positive pulse multiplicity suffices. -/
theorem adjust_cyclic (M d C F a : Int) (hM : 0 < M)
    (h : F % M = (C+d*a) % M) :
    ∃ b : Int, 1 ≤ b ∧ (C+d*b) % M = F % M := by
  obtain ⟨b,hb,he⟩ := positive_slope M d C a hM
  exact ⟨b,hb,he.trans h.symm⟩

/-- A sum of height-specific rank-one contributions. -/
def tailWeight (z w : Nat → Int) (a : Nat) : Nat → Int
  | 0 => 0
  | n+1 => (z a-z (a+1))*w a + tailWeight z w (a+1) n

theorem flat_tail (z w : Nat → Int) (a n : Nat)
    (flat : ∀ i, a ≤ i → i ≤ a+n → z i = 1) : tailWeight z w a n = 0 := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih =>
    simp only [tailWeight, flat a (by omega) (by omega),
      flat (a+1) (by omega) (by omega), Int.sub_self, Int.zero_mul, Int.zero_add]
    exact ih (a+1) (fun i hlo hhi => flat i (by omega) (by omega))

/-- At the last non-one height, all later minimal-support classes vanish.
    This is the residue-field calculation used for a varying anchor. -/
theorem last_height_weight (z w : Nat → Int) (a n : Nat)
    (flat : ∀ i, a+1 ≤ i → i ≤ a+1+n → z i = 1) :
    tailWeight z w a (n+1) = (z a-1)*w a := by
  simp [tailWeight, flat (a+1) (by omega) (by omega), flat_tail z w (a+1) n flat]

end Counting
end Pulse64

#print axioms Pulse64.no_nonzero_period
#print axioms Pulse64.pulse_exact
#print axioms Pulse64.encode_valid
#print axioms Pulse64.encode_injective
#print axioms Pulse64.encode_surjective
#print axioms Pulse64.sum_gate_exclusion
#print axioms Pulse64.positive_slope
#print axioms Pulse64.adjust_cyclic
#print axioms Pulse64.flat_tail
#print axioms Pulse64.last_height_weight
