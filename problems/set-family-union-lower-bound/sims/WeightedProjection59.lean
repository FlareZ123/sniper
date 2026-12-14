import Std

/-! Integer-scaled resource and exponent inequalities for weighted projection.
    No analytic or asymptotic claims are encoded in this file. -/
namespace WeightedProjection59

-- Multiplying weights by d*(d+1) clears the denominators.
theorem cross_monotone (d k : Int) (hd : 2 ≤ d) (hk : 0 ≤ k) :
    (d-1)*(d+k)*(d+k+1) ≤ (d+1)*(d+k)*(d+k-1) := by
  have h : 0 ≤ 2*(d+k)*k := by
    apply Int.mul_nonneg
    · grind
    · exact hk
  grind

theorem consecutive_nonnegative (k : Int) (hk : 0 ≤ k) : 0 ≤ k*(k-1) := by
  by_cases h : k = 0
  · simp [h]
  · apply Int.mul_nonneg hk
    omega

theorem cross_resource (d k : Int) (hk : 0 ≤ k) :
    d*(d+k)*(d+k+1) ≤ d*(d+1)+(d+1)*(d+k)*(d+k-1) := by
  have h := consecutive_nonnegative k hk
  grind

theorem upper_same (r s a : Int) (hr : 2 ≤ r) (hs : 1 ≤ s)
    (_hsr : s ≤ r) (ha : 0 ≤ a) :
    r*(s-a)+2*r*(r-s+1) ≤ 2*r*(r+1)-r := by
  have h : 0 ≤ r*(s+a-1) := Int.mul_nonneg (by omega) (by omega)
  grind

-- The all-anchor bilinear corner bound (after clearing 2(r+1)).
theorem upper_both_anchors (r s t : Int) (hr : 2 ≤ r)
    (hs : 1 ≤ s) (hst : s ≤ r) (ht : 1 ≤ t) (htr : t ≤ r) :
    2*((r-s+1)*t+(r-t+1)*s) ≤ 2*r*(r+1)-r := by
  by_cases h : 0 ≤ r+1-2*t
  · have h1 := Int.mul_nonneg (show 0 ≤ r-s by omega) h
    have h2 := Int.mul_nonneg (show 0 ≤ r-1 by omega) (show 0 ≤ t-1 by omega)
    grind
  · have h1 := Int.mul_nonneg (show 0 ≤ s-1 by omega) (show 0 ≤ 2*t-r-1 by omega)
    have h2 := Int.mul_nonneg (show 0 ≤ r-1 by omega) (show 0 ≤ r-t by omega)
    grind

theorem upper_cross (r s t a b : Int) (hr : 2 ≤ r)
    (hs : 1 ≤ s) (hsr : s ≤ r) (ht : 1 ≤ t) (htr : t ≤ r)
    (ha : 0 ≤ a) (has : a ≤ s) (hb : 0 ≤ b) (hbt : b ≤ t) :
    r*(s+t-a-b)+2*((r-s+1)*b+(r-t+1)*a) ≤ 2*r*(r+1)-r := by
  have H (x y : Int) : 0 ≤ x → 0 ≤ y → 0 ≤ x*y := Int.mul_nonneg
  by_cases hA : 0 ≤ r-2*t+2
  · have H1 := H (s-a) (r-2*t+2) (by omega) hA
    by_cases hB : 0 ≤ r-2*s+2
    · have H2 := H (t-b) (r-2*s+2) (by omega) hB
      have H3 := upper_both_anchors r s t hr hs hsr ht htr
      grind
    · have H2 := H b (2*s-r-2) hb (by omega)
      have H3 := H (r-s) (r-t+1) (by omega) (by omega)
      have H4 := H r (t-1) (by omega) (by omega)
      grind
  · have H1 := H a (2*t-r-2) ha (by omega)
    by_cases hB : 0 ≤ r-2*s+2
    · have H2 := H (t-b) (r-2*s+2) (by omega) hB
      have H3 := H (r-t) (r-s+1) (by omega) (by omega)
      have H4 := H r (s-1) (by omega) (by omega)
      grind
    · have H2 := H b (2*s-r-2) hb (by omega)
      have H3 := H r (2*r-s-t) (by omega) (by omega)
      grind

-- Coverage of finite lists of points (repetition is harmless).
def S (A : Type) := A → Prop

def Covers {A : Type} (D : S A) (edge : List (S A)) (r : Nat) : Prop :=
  ∀ xs : List A, xs.length ≤ r → (∀ x ∈ xs, D x) →
    ∃ M ∈ edge, ∀ x ∈ xs, M x

-- A proper covering edge has strictly more maxima than its level.
theorem coverage_size {A : Type} (D : S A) (edge : List (S A)) (r : Nat)
    (proper : ∀ M ∈ edge, ∃ x, D x ∧ ¬ M x) (hc : Covers D edge r) :
    r < edge.length := by
  classical
  apply Nat.lt_of_not_ge
  intro h
  let f : { M // M ∈ edge } → A := fun m => Classical.choose (proper m.val m.property)
  let xs := edge.attach.map f
  have hxs : xs.length = edge.length := by simp [xs]
  have hd : ∀ x ∈ xs, D x := by
    intro x hx
    obtain ⟨m, _, hm⟩ := List.mem_map.mp hx
    rw [← hm]
    exact (Classical.choose_spec (proper m.val m.property)).1
  obtain ⟨M, hM, hall⟩ := hc xs (by omega) hd
  let m : { M // M ∈ edge } := ⟨M,hM⟩
  have hm : f m ∈ xs := List.mem_map.mpr ⟨m, List.mem_attach _ _, rfl⟩
  exact (Classical.choose_spec (proper M hM)).2 (hall _ hm)

-- Restriction to maxima containing a point decreases the available coverage by one.
theorem coverage_project {A : Type} (D : S A) (edge : List (S A)) (r : Nat)
    (x : A) (hx : D x) (hc : Covers D edge (r+1)) :
    Covers D (edge.filter (fun M => @decide (M x) (Classical.propDecidable _))) r := by
  classical
  intro xs hlen hD
  obtain ⟨M, hM, hall⟩ := hc (x::xs) (by simp; omega) (by
    intro y hy
    rcases List.mem_cons.mp hy with h | h
    · simpa [h] using hx
    · exact hD y h)
  have hMx := hall x (List.mem_cons_self)
  exact ⟨M, List.mem_filter.mpr ⟨hM, by simpa using hMx⟩,
    fun y hy => hall y (List.mem_cons_of_mem _ hy)⟩

-- Integer mass of the levels on either side of a projected cut.
def mass (rs : List Int) : Int := (rs.map fun r => r*(r+1)).sum

def projectedMass (rs : List Int) : Int := (rs.map fun r => r*(r-1)).sum

theorem mass_monotone (d : Int) (rs : List Int) (hd : 2 ≤ d)
    (levels : ∀ r ∈ rs, d ≤ r) : (d-1)*mass rs ≤ (d+1)*projectedMass rs := by
  induction rs with
  | nil => simp [mass,projectedMass]
  | cons r rs ih =>
    have hr := levels r (List.mem_cons_self)
    have h := cross_monotone d (r-d) hd (by omega)
    have ht := ih (fun s hs => levels s (List.mem_cons_of_mem _ hs))
    simp [mass,projectedMass] at ht ⊢
    grind

theorem mass_resource (d : Int) (rs : List Int) (levels : ∀ r ∈ rs, d ≤ r) :
    d*mass rs ≤ (rs.length : Int)*d*(d+1)+(d+1)*projectedMass rs := by
  induction rs with
  | nil => simp [mass,projectedMass]
  | cons r rs ih =>
    have hr := levels r (List.mem_cons_self)
    have h := cross_resource d (r-d) (by omega)
    have ht := ih (fun s hs => levels s (List.mem_cons_of_mem _ hs))
    simp [mass,projectedMass] at ht ⊢
    grind

theorem shared_resource (d b : Int) (ins cross : List Int) (hd : 2 ≤ d)
    (hc : ∀ r ∈ cross, d ≤ r) (hb : (cross.length : Int) ≤ b) :
    (d+1)*mass ins+d*mass cross ≤
      b*d*(d+1)+(d+1)*(mass ins+projectedMass cross) := by
  have h := mass_resource d cross hc
  have h' := Int.mul_nonneg (show 0 ≤ b-(cross.length : Int) by omega)
    (show 0 ≤ d*(d+1) by exact Int.mul_nonneg (by omega) (by omega))
  grind

#print axioms cross_monotone
#print axioms consecutive_nonnegative
#print axioms cross_resource
#print axioms upper_same
#print axioms upper_both_anchors
#print axioms upper_cross
#print axioms coverage_size
#print axioms coverage_project
#print axioms mass_monotone
#print axioms mass_resource
#print axioms shared_resource
end WeightedProjection59
