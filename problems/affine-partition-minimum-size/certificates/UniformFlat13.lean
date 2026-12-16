import Std

/-! Arithmetic and finite counting checks for the prime-field uniform-flat
mass theorem. Affine geometry, restriction maps and the finite-field
interpolation lemma are proved in the accompanying manuscript. -/
namespace UniformFlat13

theorem no_unit_below (p a M : Int)
    (hp : 2 ≤ p) (hM : M ≤ p*p-p)
    (hcount : p*p ≤ M+(p-1)*a) : 2 ≤ a := by
  by_cases h : 2 ≤ a
  · exact h
  · have ha : a ≤ 1 := by omega
    have h' := Int.mul_le_mul_of_nonneg_left ha (show 0 ≤ p-1 by omega)
    simp at h'
    omega

theorem high_only_impossible (p a M : Int)
    (hp : 2 ≤ p) (ha : a ≤ p-1) (hM : M ≤ p*p-p+1)
    (hcount : 2*p*p ≤ M+(p-1)*a) : False := by
  have h := Int.mul_le_mul_of_nonneg_left ha (show 0 ≤ p-1 by omega)
  have he : (p-1)*(p-1) = p*p-2*p+1 := by grind
  rw [he] at h
  have hh : 2*p*p = 2*(p*p) := by grind
  rw [hh] at hcount
  omega

theorem at_most_one_bad (p a M B C : Int)
    (hp : 2 ≤ p) (ha : 1 ≤ a) (hlo : 2*a ≤ p)
    (hM : M ≤ p*p-p+1) (hB : p*(p-a) ≤ B)
    (hC : p*(p-a) ≤ C) (hdisj : B+C ≤ M-a) : False := by
  have h := Int.mul_le_mul_of_nonneg_left hlo (show 0 ≤ p by omega)
  have he : 2*(p*(p-a)) = 2*(p*p)-p*(2*a) := by grind
  omega

theorem generic_slice_budget (p M N U : Int)
    (hp : 2 ≤ p) (hM : M ≤ p*p-p+1)
    (hN : 2*N ≤ M) (hU : p*p ≤ U) : N+p < U := by
  have h := Int.mul_pos (show 0 < p by omega) (show 0 < p-1 by omega)
  have he : p*(p-1) = p*p-p := by grind
  rw [he] at h
  have h2 : 2 ≤ p*p-p := by
    have hh := Int.mul_le_mul_of_nonneg_left (show 1 ≤ p-1 by omega) (show 0 ≤ p by omega)
    rw [he] at hh
    simp at hh
    omega
  omega

-- A73's projection descent also rules out all-zero quotients at equality.
theorem projection_equality_gap (p a t : Int)
    (ha : 1 ≤ a) (ht : 0 ≤ t) (hp : p = 2*a+t) :
    a*(p*p-p+1) < a*a+(p+1)*a*(p-a)+(p-a)*(p*a-p+a) := by
  have he : a*a+(p+1)*a*(p-a)+(p-a)*(p*a-p+a)-a*(p*p-p+1)
      = (a-1)*t*t+2*t*a*a+3*a*a-a := by subst p; grind
  have h1 := Int.mul_nonneg (Int.mul_nonneg (show 0 ≤ a-1 by omega) ht) ht
  have h2 := Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (show 0 ≤ (2:Int) by decide) ht) (show 0 ≤ a by omega)) (show 0 ≤ a by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left ha (show 0 ≤ a by omega)
  simp at h3
  have h4 : 3*a*a = 3*(a*a) := by grind
  rw [h4] at he
  omega

theorem unit_radial_contradiction (p : Int) (hp : 2 ≤ p)
    (h : (p+1)*(2*p) ≤ p*p+p*(p-1)) : False := by
  have he : (p+1)*(2*p)-(p*p+p*(p-1)) = 3*p := by grind
  omega

theorem group_mass_equality (p c : Int) (hp : 2 ≤ p)
    (hc : c ≤ p-1) (hm : p*p-p+1 ≤ p+(p-1)*c) : c = p-1 := by
  by_cases h : c = p-1
  · exact h
  · have h' := Int.mul_le_mul_of_nonneg_left (show c ≤ p-2 by omega) (show 0 ≤ p-1 by omega)
    have he : (p-1)*(p-2) = p*p-3*p+2 := by grind
    rw [he] at h'
    omega

theorem nonempty_slice_mass (p M R : Int)
    (hp : 2 ≤ p) (hM : M = p*p-p+1) (hR : p*p-p+1 ≤ R)
    (hcomp : R ≤ M) : R = M := by omega

-- For rank-one fibres, one weighted mass contribution per connected component.
theorem sum_component_mass (B : Nat) (masses : List Nat)
    (h : ∀ a ∈ masses, B ≤ a) : masses.length * B ≤ masses.sum := by
  induction masses with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp [Nat.succ_mul, Nat.add_comm] at *
    omega

theorem rank_one_mass (k B : Nat) (masses : List Nat)
    (hk : k ≤ masses.length) (h : ∀ a ∈ masses, B ≤ a) : k*B ≤ masses.sum :=
  Nat.le_trans (Nat.mul_le_mul_right B hk) (sum_component_mass B masses h)

theorem slope_comparison (p k : Int) (hp : 2 ≤ p) (hk : 1 ≤ k) :
    (p-1)*k+1 ≤ p*k := by
  have he : p*k-((p-1)*k+1)=k-1 := by grind
  omega

#print axioms no_unit_below
#print axioms high_only_impossible
#print axioms at_most_one_bad
#print axioms generic_slice_budget
#print axioms projection_equality_gap
#print axioms unit_radial_contradiction
#print axioms group_mass_equality
#print axioms nonempty_slice_mass
#print axioms sum_component_mass
#print axioms rank_one_mass
#print axioms slope_comparison
end UniformFlat13
