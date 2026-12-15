import Std
namespace DaoSexticBase102

-- The denominator-cleared derivative comparison after blowing up the basepoint.
theorem derivative_equality (e c m : Int) (he : 0 ≤ e ∧ e ≤ 3)
    (hc : 1 ≤ c) (hm : 0 ≤ m ∧ m ≤ c)
    (h : 4*((18-e)*c-(3-e)*m) ≤ 3*((17+e)*c-(e+2)*m)) :
    e=3 ∧ m=0 := by
  have hcases : e=0 ∨ e=1 ∨ e=2 ∨ e=3 := by omega
  rcases hcases with hcases | hcases | hcases | hcases <;> subst e <;> omega

-- The weighted map cannot be composed with a pencil.
theorem weighted_pencil_impossible (e g : Int) (he : 0 ≤ e ∧ e ≤ 3)
    (hg : 0 ≤ g ∧ g ≤ 2*e) : ¬ (315+30*(e-g) ≤ 60*e) := by omega

theorem pair_common_intersection (a b : Int) (ha : 0 ≤ a ∧ a ≤ 1)
    (hb : 0 ≤ b ∧ b ≤ 1) : 0 < 35-5*(a+b) := by omega

theorem primitive_degree (e g : Int) (he : 0 ≤ e ∧ e ≤ 3)
    (hg : 0 ≤ g ∧ g ≤ 2*e) : 0 < 18+e-g ∧ 0 ≤ 3+e-g := by omega

-- a=d-m for a plane curve of degree d, multiplicity m at the basepoint.
theorem simple_fermat_component (h t a m B : Nat)
    (hh : h ≤ 2) (ht : t+2*h ≤ 4) (hd : 1 ≤ a+m)
    (hB : B ≤ t*a)
    (hAdj : (10-h)*a+7*m ≤ 2*B+2) :
    h=0 ∧ t=4 ∧ a=1 ∧ m=0 ∧ B=4 := by
  have hh' : h=0 ∨ h=1 ∨ h=2 := by omega
  rcases hh' with hh' | hh' | hh'
  · subst h
    have ht' : t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by omega
    rcases ht' with ht' | ht' | ht' | ht' | ht' <;> subst t <;> omega
  · subst h
    have ht' : t=0 ∨ t=1 ∨ t=2 := by omega
    rcases ht' with ht' | ht' | ht' <;> subst t <;> omega
  · subst h
    have ht' : t=0 := by omega
    subst t
    omega

theorem line_count_impossible (s M : Nat) (hs : 5 ≤ s) (hs' : s ≤ 7)
    (hM : M=0 ∨ (s=7 ∧ M≤25)) : ¬ (9*s≤3*(s-3)+M) := by omega

-- Saturation and Picard rank numerical frontiers.
theorem saturated_mass (M : Int) (h : 0 ≤ 18-3*M) : M ≤ 6 := by omega

theorem rank_mass (r M : Nat) (hr : 6 ≤ r) (hm : M ≤ 6)
    (hrm : r ≤ M) : r=6 ∧ M=6 := by omega

theorem nonsquare_degree : ¬ ∃ k : Nat, k*k=10^7 := by
  rintro ⟨k,h⟩
  have hlow : 3162*3162 < (10:Nat)^7 := by decide
  have hhigh : (10:Nat)^7 < 3163*3163 := by decide
  by_cases hk : k≤3162
  · have hh := Nat.mul_le_mul hk hk
    omega
  · have hk' : 3163≤k := by omega
    have hh := Nat.mul_le_mul hk' hk'
    omega

#print axioms derivative_equality
#print axioms weighted_pencil_impossible
#print axioms pair_common_intersection
#print axioms primitive_degree
#print axioms simple_fermat_component
#print axioms line_count_impossible
#print axioms saturated_mass
#print axioms rank_mass
#print axioms nonsquare_degree
end DaoSexticBase102
