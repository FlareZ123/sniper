import Std

set_option warningAsError true

namespace AuxiliaryHighRank39

/-- The filtration argument applies to arbitrary operators, not only matrices. -/
theorem paired_filtration {V : Type} (F : Nat → V → Prop)
    (ops : List (V → V)) (n : Nat)
    (hlen : ops.length = 2*n)
    (hpair : ∀ a ∈ ops, ∀ b ∈ ops, ∀ j v, F j v → F (j+1) (a (b v))) :
    ∀ j v, F j v → F (j+n) (ops.foldr (fun a z => a z) v) := by
  induction n generalizing ops with
  | zero =>
    have he : ops = [] := List.length_eq_zero_iff.mp (by omega)
    subst ops
    intro j v hv
    simpa using hv
  | succ n ih =>
    cases ops with
    | nil => simp at hlen
    | cons a rest =>
      cases rest with
      | nil => simp at hlen; omega
      | cons b tail =>
        have ht : tail.length = 2*n := by simp at hlen; omega
        have hp : ∀ a' ∈ tail, ∀ b' ∈ tail, ∀ j v, F j v → F (j+1) (a' (b' v)) := by
          intro a' ha b' hb j v hv
          exact hpair a' (by simp [ha]) b' (by simp [hb]) j v hv
        intro j v hv
        have hmid := ih tail ht hp j v hv
        have hend := hpair a (by simp) b (by simp) (j+n) _ hmid
        simpa [Nat.add_assoc] using hend

/-- An elementary combinatorial budget for digit polynomials: each nonzero
    summand uses at most K variables and positive indices spend at least one unit. -/
theorem positive_index_budget (K : Nat) (xs : List (Nat × Nat))
    (h : ∀ x ∈ xs, x.2 ≤ K*x.1) :
    (xs.map Prod.snd).sum ≤ K*(xs.map Prod.fst).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, y.2 ≤ K*y.1 := by
      intro y hy
      exact h y (by simp [hy])
    have htail := ih ht
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    omega

/-- If the sum of degrees is strictly less than the number of variables,
    after taking (p-1)-st powers at least one variable has low exponent. -/
theorem low_exponent_exists (q : Nat) (exps : List Nat)
    (h : exps.sum < q * exps.length) : ∃ a ∈ exps, a < q := by
  induction exps with
  | nil => simp at h
  | cons a xs ih =>
    by_cases ha : a < q
    · exact ⟨a, by simp, ha⟩
    · have htail : xs.sum < q * xs.length := by
        simp only [List.sum_cons, List.length_cons, Nat.mul_succ] at h
        omega
      obtain ⟨b, hb, hq⟩ := ih htail
      exact ⟨b, by simp [hb], hq⟩

/-- Arithmetic of the two digit bounds for coordinates of exponent at most p^2. -/
theorem digit_bound (p K : Nat) (hp : 1 ≤ p) :
    K*(p-1) + K*(p-1)*p = K*(p*p-1) := by
  have h1 : p-1+1=p := by omega
  have h2 : (p-1)*p+p = p*p := by
    calc
      (p-1)*p+p = ((p-1)+1)*p := by simp [Nat.add_mul]
      _ = p*p := by rw [h1]
  calc
    K*(p-1) + K*(p-1)*p = K*((p-1)+(p-1)*p) := by
      rw [Nat.mul_add, Nat.mul_assoc]
    _ = K*(p*p-1) := by
      congr 1
      omega

/-- Final rank loss, written without truncated subtraction. -/
theorem rank_budget (R k h h0 z r C : Nat)
    (hindex : h ≤ h0+2*k) (hzeros : h0 ≤ z+C*k)
    (hrank : R+k+z ≤ r) :
    R+h ≤ r+(C+1)*k := by
  rw [Nat.add_mul, Nat.one_mul]
  omega

#print axioms paired_filtration
#print axioms positive_index_budget
#print axioms low_exponent_exists
#print axioms digit_bound
#print axioms rank_budget
end AuxiliaryHighRank39
