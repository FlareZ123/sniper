import Std

/-! Uniform integer and exponent lemmas for the half-plus-one C+M theorem.
All declarations are general, checked by the Lean kernel. Affine geometry and
finite-field moment arguments remain analytic in the accompanying manuscript. -/
namespace HalfPlusOne30

def q (m : Int) := 2*m-1
def N (m : Int) := q m*m
def A2 (m : Int) := 12*m^3-20*m^2+15*m+4

-- Twice the lower bound on the number of admissible 4-to-3 kernel directions.
-- We clear the positive denominator q-1, so this is an integer identity.
theorem projection_denominator_identity (m : Int) :
    2*(q m-1)*(q m^3+q m^2+q m+1-(N m-1))-
      2*(N m-1)*(N m-2) = (q m-1)*A2 m := by
  simp only [q,N,A2]
  grind

theorem projection_collision_bound (m J : Int) (hm : 5 ≤ m)
    (hJ : 0 ≤ J) (heven : J%2=0)
    (hcol : J*A2 m ≤ 2*N m*(N m-1)) : 3*J ≤ 2*m := by
  have hA : 0 < A2 m := by
    have h1 := Int.mul_nonneg (show 0 ≤ 12*m-20 by omega)
      (Int.mul_nonneg (show 0 ≤ m by omega) (show 0 ≤ m by omega))
    have heq : A2 m = (12*m-20)*(m*m)+15*m+4 := by unfold A2; grind
    rw [heq]
    omega
  apply Decidable.byContradiction
  intro h
  have hbig : 2*m+2 ≤ 3*J := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hbig (Int.le_of_lt hA)
  have h1 : (2*m+2)*A2 m ≤ 6*N m*(N m-1) := by grind
  have hd : (2*m+2)*A2 m - 6*N m*(N m-1) =
      4*((2*m-1)*(m*m)+8*m+2) := by
    simp only [A2,N,q]
    grind
  have hn := Int.mul_nonneg (show 0 ≤ 2*m-1 by omega)
    (Int.mul_nonneg (show 0 ≤ m by omega) (show 0 ≤ m by omega))
  omega

theorem collision_less (m J : Int) (hm : 5≤m) (heven:J%2=0)
    (hJ:3*J≤2*m) : J≤m-2 := by omega

theorem maximal_excess_bound (m e J : Int) (hm:5≤m) (hJ:J≤m-2)
    (hD:(m-1)*e≤m*(m-1)+J) : e≤m := by
  apply Decidable.byContradiction
  intro h
  have hb : m+1≤e := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left hb (show 0≤m-1 by omega)
  grind

theorem maximal_intermediate_count (m I J : Int) (hm:5≤m)
    (hJ:3*J≤2*m) (hD:I*(m-1)≤q m*J) : 2*I≤3*m := by
  have hmul := Int.mul_le_mul_of_nonneg_left hJ (show 0≤q m by unfold q; omega)
  have hn := Int.mul_nonneg (show 0≤m by omega) (show 0≤m-5 by omega)
  have h : (2*I)*(m-1) ≤ (3*m)*(m-1) := by
    unfold q at hmul hD
    grind
  exact Int.le_of_mul_le_mul_right h (by omega)

theorem maximal_deficit_cap (m I d F : Int) (hm:5≤m) (hI:2*I≤3*m)
    (hF:F≤4*m-1) (hclean: (2*m+1-I)*(2*d)≤F) : d≤3 := by
  apply Decidable.byContradiction
  intro h
  have hd : 8≤2*d := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left hd (show 0≤2*m+1-I by omega)
  grind

-- The two small odd m values use the exact even collision bound.
theorem maximal_small_deficit_cap (m I d F J : Int)
    (hm:m=5∨m=7) (hJ:3*J≤2*m) (heven:J%2=0)
    (hI:I*(m-1)≤q m*J) (hF:F≤4*m-1)
    (hclean:(2*m+1-I)*(2*d)≤F) : d≤1 := by
  rcases hm with hm|hm <;> subst m
  · have hb : I≤4 := by unfold q at hI; omega
    apply Decidable.byContradiction
    intro h
    have hm := Int.mul_le_mul_of_nonneg_left (show 4≤2*d by omega)
      (show 0≤11-I by omega)
    grind
  · have hb : I≤8 := by unfold q at hI; omega
    apply Decidable.byContradiction
    intro h
    have hm := Int.mul_le_mul_of_nonneg_left (show 4≤2*d by omega)
      (show 0≤15-I by omega)
    grind

-- The positive sum of deficits is a multiple of m and cannot reach 2m.
theorem maximal_deficit_mass_large (m S K J : Int) (hm:9≤m)
    (hK:1≤K) (hS:S=m*K) (hJ:3*J≤2*m)
    (hD:(m-3)*S≤q m*J) : S=m := by
  apply Decidable.byContradiction
  intro h
  have hK2 : 2≤K := by
    apply Decidable.byContradiction
    intro h'
    have he : K=1 := by omega
    subst K
    simp at hS
    exact h hS
  have hS2 := Int.mul_le_mul_of_nonneg_left hK2 (show 0≤m by omega)
  have hD2 := Int.mul_le_mul_of_nonneg_left (show 2*m≤S by grind)
    (show 0≤m-3 by omega)
  have hJ2 := Int.mul_le_mul_of_nonneg_left hJ (show 0≤q m by unfold q; omega)
  have hn := Int.mul_pos (show 0<m by omega) (show 0<m-8 by omega)
  unfold q at hD hJ2
  grind

theorem maximal_deficit_mass_small (m S K J : Int) (hm:m=5∨m=7)
    (hK:1≤K) (hS:S=m*K) (hJ:3*J≤2*m) (heven:J%2=0)
    (hD:(m-1)*S≤q m*J) : S=m := by
  rcases hm with h|h <;> subst m <;> unfold q at hD <;> omega

-- If S=m and some d>=2, the number I of intermediate normals is <=m-1.
-- The single-intermediate pencils would use more full normals than available.
theorem maximal_all_deficits_one (m I d F : Int) (hm:5≤m)
    (hI:I≤m-1) (hF:F≤4*m-1) (hclean:(2*m+1-I)*(2*d)≤F) : d≤1 := by
  apply Decidable.byContradiction
  intro h
  have hmul := Int.mul_le_mul_of_nonneg_left (show 4≤2*d by omega)
    (show 0≤2*m+1-I by omega)
  grind

-- At e=m the all-one deficit profile contributes m(m-1), not divisible by q.
theorem maximal_defect_not_divisible (m k : Int) (hm:5≤m) (hodd:m%2=1) :
    m*(m-1) ≠ q m*k := by
  let t := (m-1)/2
  have hmt : m=2*t+1 := by dsimp [t]; omega
  have ht : 0<t := by omega
  have hq : q m=4*t+1 := by unfold q; omega
  have he : m*(m-1)=q m*t+t := by rw [hq, hmt]; grind
  intro h
  have htq : t<q m := by omega
  have hd : q m ∣ t := ⟨k-t, by grind⟩
  have hm0 := Int.emod_eq_zero_of_dvd hd
  have hm1 := Int.emod_eq_of_lt (Int.le_of_lt ht) htq
  omega

-- Tangent directions: T+N is strictly below q^2+q+1.
theorem tangent_budget (m e : Int) (hm:5≤m) (he:e≤m-1) :
    m+(q m+1)*e+q m*m < q m^2+q m+1 := by
  have hmul := Int.mul_le_mul_of_nonneg_left he (show 0≤q m+1 by unfold q; omega)
  unfold q at hmul ⊢
  grind

theorem residual_excess_bound (m e J : Int) (hm:5≤m) (hJ:J≤m-2)
    (hD:m*e≤(m-1)*(m-2)+J) : e≤m-2 := by
  apply Decidable.byContradiction
  intro h
  have hmul := Int.mul_le_mul_of_nonneg_left (show m-1≤e by omega) (show 0≤m by omega)
  grind

theorem residual_tangent_budget (m e : Int) (hm:5≤m) (he:e≤m-2) :
    (m-1)+(q m+1)*e+q m*(m-1) < q m^2+q m+1 := by
  have hmul := Int.mul_le_mul_of_nonneg_left he (show 0≤q m+1 by unfold q; omega)
  unfold q at hmul ⊢
  grind

-- A nonaffine punctured transversal graph of degree r<h has a detecting
-- mixed moment s^i z^k of degree <=h, by Euclidean division of 2h by r.
theorem transversal_degree_budget (h r k i : Int) (hr:2≤r) (hk:2≤k)
    (hi:0≤i ∧ i<r) (hdiv:k*r+i=2*h) : i+k≤h := by
  by_cases he:r=2
  · subst r
    omega
  · have hr3:3≤r := by omega
    have hmul := Int.mul_le_mul_of_nonneg_right hk (show 0≤r-2 by omega)
    grind

-- The negative highest exponent K is detected by j=ceil(h/K), a=jK-h.
-- Except for K=1 or the split K=h-1, its detecting moment is in budget.
theorem wing_moment_budget (h K j a : Int) (hh:4≤h)
    (hK:2≤K ∧ K≤h-2) (hjlo:(j-1)*K<h) (hjhi:h≤j*K)
    (ha:a=j*K-h) : 0≤a ∧ a<K ∧ a+j≤h-1 := by
  have hn := Int.mul_nonneg (show 0≤K-2 by omega) (show 0≤h-K-2 by omega)
  have hprod : h≤(h-K)*K := by grind
  have hj : j≤h-K := by
    apply Decidable.byContradiction
    intro hbad
    have hmul := Int.mul_le_mul_of_nonneg_right (show h-K≤j-1 by omega) (show 0≤K by omega)
    omega
  have haK : a<K := by grind
  omega

theorem wing_split_cross_budget (h L : Int) (hh:4≤h)
    (hL:1≤L ∧ L≤h-2) :
    h≤h-1+L ∧ (h-1+L)-h+2≤h-1 ∧
    -2*h < L-(h-1) ∧ h-1+L+2<2*h := by omega

-- If m is odd then multiplication by m permutes nonzero exponents
-- modulo 2m-2. The direct divisibility proof uses m=2t+1 and m=(2t)+1.
theorem odd_split_exponent (m k : Int) (hm:5≤m) (hodd:m%2=1)
    (hk:0<k ∧ k<2*m-2) : ¬ (2*m-2) ∣ m*k := by
  intro hd
  have hd2 : (2*m-2) ∣ 2*m*k := by
    have z := Int.dvd_mul_of_dvd_right (b:=2) hd
    have he : 2*(m*k)=2*m*k := by grind
    rwa [he] at z
  have hd3 : (2*m-2) ∣ (2*m-2)*k := ⟨k,rfl⟩
  have hd4 := Int.dvd_sub hd2 hd3
  have he : 2*m*k-(2*m-2)*k=2*k := by grind
  rw [he] at hd4
  obtain ⟨l,hl⟩ := hd4
  have hkl : k=(m-1)*l := by grind
  have hlpos : 0<l := by
    apply Decidable.byContradiction
    intro h
    have hmul := Int.mul_le_mul_of_nonneg_left (show l≤0 by omega) (show 0≤m-1 by omega)
    grind
  have hlsmall : l<2 := by
    apply Decidable.byContradiction
    intro h
    have hmul := Int.mul_le_mul_of_nonneg_left (show 2≤l by omega) (show 0≤m-1 by omega)
    grind
  have hlone : l=1 := by omega
  have hk1 : k=m-1 := by rw [hlone] at hkl; simpa using hkl
  obtain ⟨z,hz⟩ := hd
  rw [hk1] at hz
  have hcancel : (m-1)*m=(m-1)*(2*z) := by grind
  have h1 := Int.le_of_mul_le_mul_left (Int.le_of_eq hcancel) (show 0<m-1 by omega)
  have h2 := Int.le_of_mul_le_mul_left (Int.le_of_eq hcancel.symm) (show 0<m-1 by omega)
  omega

-- The final duality budget needs no field-specific Radon range enumeration.
-- A minimal intermediate a<=m/3 has too many distinct positive partners.
theorem small_partner_defect (m e J a : Int) (hm:5≤m)
    (he:0≤e) (hJ:J≤m-2) (ha:2≤a) (ha3:3*a≤m) :
    m*(m-1)+J-(m-1)*e < (2*m-e-a)*(m-a) := by
  have hn1 := Int.mul_nonneg (show 0≤m-3*a by omega) (show 0≤m by omega)
  have hn2 := Int.mul_nonneg (show 0≤a by omega) (show 0≤a by omega)
  have hn3 := Int.mul_nonneg (show 0≤a-1 by omega) he
  have heq : (2*m-e-a)*(m-a)-(m*(m-1)+J-(m-1)*e) =
      (m-3*a)*m+a*a+m-J+(a-1)*e := by grind
  omega

-- For a>m/3, a and b=m-a are distinct when m is odd. The two partner
-- classes are disjoint, and the total rich-plane mass gives this bound.
theorem large_partner_defect (m e J a b : Int) (hm:5≤m)
    (he:e≤m-1) (hJ:J≤m-2) (ha:1≤a) (hb:1≤b) (hab:a+b=m) :
    m*(m-1)+J-(m-1)*e < a*(2*m-e-b)+b*(2*m-e-a) := by
  have hn1 := Int.mul_nonneg (show 0≤a by omega) (show 0≤a-1 by omega)
  have hn2 := Int.mul_nonneg (show 0≤b by omega) (show 0≤b-1 by omega)
  have heq : a*(2*m-e-b)+b*(2*m-e-a)-(m*(m-1)+J-(m-1)*e) =
      a*a+b*b+m-J-e := by grind
  grind

-- If all normal weights are 0 or m then the mass identity implies e=0.
theorem extreme_excess_zero (m e : Int) (hm:5≤m) (he:0≤e∧e≤m-1)
    (hd:m ∣ q m*e) : e=0 := by
  obtain ⟨k,hk⟩ := hd
  have hdiv : m ∣ e := ⟨2*e-k, by unfold q at hk; grind⟩
  have h0 := Int.emod_eq_zero_of_dvd hdiv
  have h1 := Int.emod_eq_of_lt he.1 (show e<m by omega)
  omega

#print axioms projection_denominator_identity
#print axioms projection_collision_bound
#print axioms collision_less
#print axioms maximal_excess_bound
#print axioms maximal_intermediate_count
#print axioms maximal_deficit_cap
#print axioms maximal_small_deficit_cap
#print axioms maximal_deficit_mass_large
#print axioms maximal_deficit_mass_small
#print axioms maximal_all_deficits_one
#print axioms maximal_defect_not_divisible
#print axioms tangent_budget
#print axioms residual_excess_bound
#print axioms residual_tangent_budget
#print axioms transversal_degree_budget
#print axioms wing_moment_budget
#print axioms wing_split_cross_budget
#print axioms odd_split_exponent
#print axioms small_partner_defect
#print axioms large_partner_defect
#print axioms extreme_excess_zero
end HalfPlusOne30
