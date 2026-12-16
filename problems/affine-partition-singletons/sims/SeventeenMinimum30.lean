import Std

/-! Core certificates for the order-17 half-plus-one moment theorem.
Geometry and polynomial interpolation are analytic; all finite field operations
below are the actual arithmetic of the prime field (Fin 17). No native_decide. -/
namespace SeventeenMinimum30

abbrev F := Fin 17

-- Exact field-range obstruction needed in the prime-field Radon inversion.
-- Horizontal translations reduce a nonconstant quadratic/cubic to these forms.
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem quadratic_range : ∀ a c : F, a ≠ 0 → ∃ x : F, 9 < (a*x*x+c).val := by
  decide

-- Every normalized cubic has at least eleven values. Multiplication by a
-- nonzero leading coefficient and translation preserve this cardinality.
theorem depressed_cubic_range : ∀ t : F,
    ((List.finRange 17).map (fun x => x*x*x+t*x)).eraseDups.length ≥ 11 := by
  decide

-- Projection and weighted defect arithmetic.
theorem projection_budget :
    152 + 152*151/16 = 1586 ∧
    17^3+17^2+17+1-1586 = 3634 ∧
    4*3634 > 153*152/2 ∧
    17^4+17^3+17^2+17+1-1586 > 153*152/2 := by decide

theorem excess_bound (e J : Nat) (hJ : J ≤ 6) (h : 8*e ≤ 72+J) : e ≤ 9 := by omega

theorem tangent_budget (e : Nat) (h : e ≤ 8) : 9+18*e+153 < 307 := by omega

theorem residual_budget (e J : Nat) (hJ : J ≤ 6) (h : 9*e ≤ 56+J) :
    e ≤ 6 ∧ 8+18*e+136 < 307 ∧ 7+8 ≤ 15 := by omega

-- At maximal excess the at most twelve intermediate normals leave at least
-- seven single-intermediate lines; each such line has 2*d full normals.
theorem maximal_deficit_cap (I d F0 : Nat) (_hI : I ≤ 12) (hF : F0 ≤ 35)
    (h : 7*(2*d) ≤ F0) : d ≤ 2 := by omega

-- d=1 contributes 8 to defect and d=2 contributes 14. Total deficits are a
-- positive multiple of nine. With D ≤ 102 the total is exactly nine.
theorem maximal_deficit_mass (a b : Nat) (hpos : 0 < a+b)
    (hD : 8*a+14*b ≤ 102) (hmod : (a+2*b)%9 = 0) : a+2*b=9 := by omega

-- A d=2 intermediate would force four full normals on each of at least
-- 19-I lines having no other intermediate. Otherwise all nine d=1 terms
-- cost 72, not a multiple of 17. These contradict D=17J.
theorem maximal_profile_impossible (a b F0 J extra : Nat)
    (h : a+2*b=9) (hF : F0 ≤ 35)
    (hLines : b>0 → 4*(19-(a+b)) ≤ F0)
    (hDefect : 8*a+14*b+17*extra=17*J) : False := by
  by_cases hb : b=0
  · omega
  · have hh := hLines (by omega)
    omega

-- Every intermediate has at least one zero line and all rich weights in
-- that normal are ≥2. The least intermediate must be 2,3 or 4.
theorem zero_line_budget (e a : Nat) (he : e≤8) (ha : a≤8) : 18-e-a≥2 := by omega

theorem least_intermediate (a b : Nat) (ha : 2≤a) (hab : a≤b) (h : a+b≤9) :
    a=2 ∨ a=3 ∨ a=4 := by omega

theorem partner_defect_contradiction (e J a D : Nat) (he : e≤8) (hJ : J≤6)
    (hD : D+136*e=1224+17*J)
    (hcase : (a=2 ∧ D≥48+184*(16-e)) ∨
             (a=3 ∧ D≥120+120*(15-e)) ∨
             (a=4 ∧ D≥88+156*(14-e))) : False := by omega

-- The high-degree wing calculation uses these field laws, independently
-- decided in the literal prime field.
theorem cancel_two (a b : F) (ha : a ≠ 0) (h : 2*a*b=0) : b=0 := by
  revert a b
  decide

theorem square_zero (a : F) (h : a*a=0) : a=0 := by
  revert a
  decide

theorem cube_zero (a : F) (h : a*a*a=0) : a=0 := by
  revert a
  decide

theorem fourth_zero (a : F) (h : a*a*a*a=0) : a=0 := by
  revert a
  decide

@[simp] theorem zero_mul_F (a : F) : 0*a=0 := by
  revert a
  decide

-- High square coefficients for a+bs+c9*s^9+...+c15*s^15 in F[s]/(s^16-1).
-- These are exactly the coefficients of degrees 3..8. If c9!=0 they force
-- all the higher coefficients zero. If c9=0 they first kill c10,c11,c12;
-- the degree-9 cubic and degree-8 fourth-power moments then kill c13,c14.
theorem wing_high_coefficients (c9 c10 c11 c12 c13 c14 c15 : F)
    (h3 : 2*c9*c10=0)
    (h4 : 2*c9*c11+c10*c10=0)
    (h5 : 2*c9*c12+2*c10*c11=0)
    (h6 : 2*c9*c13+2*c10*c12+c11*c11=0)
    (h7 : 2*c9*c14+2*c10*c13+2*c11*c12=0)
    (h8 : 2*c9*c15+2*c10*c14+2*c11*c13+c12*c12=0)
    (hcube : c9=0 → c10=0 → c11=0 → c12=0 → c13*c13*c13=0)
    (hfourth : c9=0 → c10=0 → c11=0 → c12=0 → c13=0 → c14*c14*c14*c14=0) :
    (c10=0 ∧ c11=0 ∧ c12=0 ∧ c13=0 ∧ c14=0 ∧ c15=0) ∨
    (c9=0 ∧ c10=0 ∧ c11=0 ∧ c12=0 ∧ c13=0 ∧ c14=0) := by
  by_cases h : c9=0
  · have h10 : c10=0 := square_zero c10 (by simpa [h] using h4)
    have h11 : c11=0 := square_zero c11 (by simpa [h,h10] using h6)
    have h12 : c12=0 := square_zero c12 (by simpa [h,h10,h11] using h8)
    have h13 := cube_zero c13 (hcube h h10 h11 h12)
    have h14 := fourth_zero c14 (hfourth h h10 h11 h12 h13)
    exact Or.inr ⟨h,h10,h11,h12,h13,h14⟩
  · have h10 := cancel_two c9 c10 h h3
    have h11 := cancel_two c9 c11 h (by simpa [h10] using h4)
    have h12 := cancel_two c9 c12 h (by simpa [h10,h11] using h5)
    have h13 := cancel_two c9 c13 h (by simpa [h10,h11,h12] using h6)
    have h14 := cancel_two c9 c14 h (by simpa [h10,h11,h12,h13] using h7)
    have h15 := cancel_two c9 c15 h (by simpa [h10,h11,h12,h13,h14] using h8)
    exact Or.inl ⟨h10,h11,h12,h13,h14,h15⟩

-- Exponent arithmetic in the concurrent and transversal cases.
theorem wing_exponent_budgets :
    9+3 ≤ 15 ∧ 8+4 ≤ 15 ∧
    (∀ k : Fin 16, k.val>0 → (9*k.val)%16 ≠ 0) ∧
    (∀ r : Fin 8, r.val≥2 →
       16/r.val + 16%r.val ≤ 8 ∧ (16/r.val)*r.val+16%r.val=16) := by decide

-- The transformed top-degree transversal central fibre is impossible.
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem transversal_top_degree_impossible : ∀ a b c : F,
    a+b=c → a*a+b*b=c*c+1 → a*a*a+b*b*b=c*c*c →
    a*a*a*a+b*b*b*b=c*c*c*c+1 → False := by decide

#print axioms quadratic_range
#print axioms depressed_cubic_range
#print axioms projection_budget
#print axioms excess_bound
#print axioms tangent_budget
#print axioms residual_budget
#print axioms maximal_deficit_cap
#print axioms maximal_deficit_mass
#print axioms maximal_profile_impossible
#print axioms zero_line_budget
#print axioms least_intermediate
#print axioms partner_defect_contradiction
#print axioms wing_high_coefficients
#print axioms wing_exponent_budgets
#print axioms transversal_top_degree_impossible
end SeventeenMinimum30
