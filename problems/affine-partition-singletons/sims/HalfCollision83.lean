import Std

/-! Integer core for the q-1 collision extension. Projective and field
arguments are given separately in the analytic manuscript. -/
namespace HalfCollision83

theorem excess_m_plus_two_cap (m J e D : Int) (hm : 5 ≤ m)
    (hJ : J ≤ 2*m-2) (hD : 0 ≤ D)
    (heq : D = m*(m-1)+J-(m-1)*e) : e ≤ m+2 := by
  apply Decidable.byContradiction; intro h
  have hmul := Int.mul_le_mul_of_nonneg_left (show m+3 ≤ e by omega) (show 0≤m-1 by omega)
  grind

theorem excess_m_plus_two_defect (m J D : Int) (hJ : J≤2*m-2)
    (hD : 0≤D) (heq : D=m*(m-1)+J-(m-1)*(m+2)) : D=0 := by
  grind

theorem plus_two_not_divisible (m : Int) (hm : 5≤m) :
    ¬ m ∣ (2*m*m+(2*m-1)*(m+2)) := by
  intro h
  obtain ⟨k,hk⟩ := h
  have he : 2 = m*(4*m+3-k) := by grind
  have hpos : 1 ≤ 4*m+3-k := by
    apply Decidable.byContradiction; intro hn
    have hl := Int.mul_nonpos_of_nonneg_of_nonpos (show 0≤m by omega) (show 4*m+3-k≤0 by omega)
    grind
  have hl := Int.mul_le_mul_of_nonneg_left hpos (show 0≤m by omega)
  grind

theorem deficit_count (m I : Int) (hm : 5≤m)
    (h : I*(m-1)≤(2*m-1)*(m-1)) : I≤2*m-1 := by
  apply Decidable.byContradiction; intro hn
  have hh := Int.mul_le_mul_of_nonneg_right (show 2*m≤I by omega) (show 0≤m-1 by omega)
  grind

theorem large_deficit_near_equality (m d c ell D F : Int)
    (hm : 5≤m) (hell : 0≤ell) (hd : d≤m-2)
    (hF : F≤4*m) (hc : 2*d*c≤F)
    (hD : D≤(2*m-1)*(m-1))
    (hLower : (m-1)*(2*m+1)-d*c+ell*m*(m-1-d)≤D) :
    ell=0 ∧ 4*m-4≤F := by
  have hp := Int.mul_nonneg (Int.mul_nonneg hell (show 0≤m by omega)) (show 0≤m-1-d by omega)
  have he : ell=0 := by
    apply Decidable.byContradiction; intro hn
    have hl := Int.mul_le_mul_of_nonneg_right (show 1≤ell by omega) (show 0≤m by omega)
    have hl2 := Int.mul_le_mul_of_nonneg_left (show 1≤m-1-d by omega) (Int.mul_nonneg hell (show 0≤m by omega))
    grind
  constructor
  · exact he
  · grind

theorem small_sum_clean_cap (m c F d : Int) (hm : 5≤m)
    (hc : m≤c) (hF : F=2*m+1+c) (hclean : 2*d*c≤F) : d≤1 := by
  apply Decidable.byContradiction; intro hn
  have hmul := Int.mul_le_mul_of_nonneg_right (show 4≤2*d by omega) (show 0≤c by omega)
  grind

theorem large_sum_clean_cap (m c F d : Int) (hm : 6≤m)
    (hc : 2*m-6≤c) (hF : F=2*m+2+c) (hclean : 2*d*c≤F) : d≤1 := by
  apply Decidable.byContradiction; intro hn
  have hmul := Int.mul_le_mul_of_nonneg_right (show 4≤2*d by omega) (show 0≤c by omega)
  grind

theorem nine_grid_profile (I c F d : Int) (hI : 1≤I ∧ I≤7)
    (hc : c=11-I) (hF : F=23-I) (hd : 2≤d)
    (hclean : 2*d*c≤F) : I=7 ∧ c=4 ∧ F=16 ∧ d=2 := by
  have hmul := Int.mul_le_mul_of_nonneg_right (show 4≤2*d by omega) (show 0≤c by omega)
  have hi : I=7 := by omega
  have hc' : c=4 := by omega
  rw [hc'] at hclean
  omega

theorem max_deficit_clean_cap (m c F : Int) (hm : 5≤m)
    (hc : 2≤c) (hF : F≤4*m) (hclean : 2*(m-1)*c≤F) : c=2 := by
  apply Decidable.byContradiction; intro hn
  have hmul := Int.mul_le_mul_of_nonneg_left (show 3≤c by omega) (show 0≤2*(m-1) by omega)
  grind

theorem two_pencil_overlap (m F : Int) (hm : 5≤m) (hF : F≤4*m) :
    2*(4*m-4)-F>4 := by omega

theorem deficit_small_mod_obstruction (m : Int) (hm : 5≤m) :
    ¬ (2*m-1) ∣ (m*m-1) := by
  intro h
  obtain ⟨k,hk⟩ := h
  have he : 3=(2*m-1)*(2*m+1-4*k) := by grind
  have hpos : 1≤2*m+1-4*k := by
    apply Decidable.byContradiction; intro hn
    have hl := Int.mul_nonpos_of_nonneg_of_nonpos (show 0≤2*m-1 by omega) (show 2*m+1-4*k≤0 by omega)
    grind
  have hl := Int.mul_le_mul_of_nonneg_left hpos (show 0≤2*m-1 by omega)
  grind

theorem t_surplus_lower (m J S V : Int) (hm : 5≤m)
    (hJ : J≤2*m-2) (hS : 0≤S) (hLower : m*(m-1)-J≤V)
    (hUpper : V≤S*(S+1)) : m-2≤S := by
  apply Decidable.byContradiction; intro hn
  have h1 := Int.mul_le_mul_of_nonneg_right (show S≤m-3 by omega) (show 0≤S+1 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left (show S+1≤m-2 by omega) (show 0≤m-3 by omega)
  grind

theorem t_surplus_strict (m J S V : Int) (hm : 5≤m)
    (hJ : J<2*m-2) (hS : 0≤S) (hLower : m*(m-1)-J≤V)
    (hUpper : V≤S*(S+1)) : m-1≤S := by
  apply Decidable.byContradiction; intro hn
  have h1 := Int.mul_le_mul_of_nonneg_right (show S≤m-2 by omega) (show 0≤S+1 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left (show S+1≤m-1 by omega) (show 0≤m-2 by omega)
  grind

theorem unit_tangent_budget (m S loss : Int) (h : m-1≤S+loss) :
    (m+2*m*m-S)+(m*(2*m-1)-loss-m)-1 < (2*m-1)^2+(2*m-1)+1 := by grind

theorem small_partner_strict (m a J e : Int) (hm : 5≤m)
    (ha : 2≤a) (h3 : 3*a≤m) (hJ : J≤2*m-2) (he : 0≤e) :
    0 < (m-3*a)*m+a*a+m-J+(a-1)*e+a := by
  have hpos := Int.mul_nonneg (show 0≤m-3*a by omega) (show 0≤m-1 by omega)
  have hsq := Int.mul_nonneg (show 0≤a by omega) (show 0≤a-2 by omega)
  have hnon := Int.mul_nonneg (show 0≤a-1 by omega) he
  grind

theorem two_partner_strict (m a b J e : Int) (hm : 5≤m)
    (ha : 2≤a) (hb : 2≤b) (hs : a+b=m) (hJ : J≤2*m-2) (he : e≤m) :
    0 < a*a+b*b+m-J-e := by
  have h1 := Int.mul_nonneg (show 0≤a by omega) (show 0≤a-2 by omega)
  have h2 := Int.mul_nonneg (show 0≤b by omega) (show 0≤b-2 by omega)
  grind

theorem equal_partner_strict (a J : Int) (ha : 3≤a) (hJ : J≤4*a-2) :
    2*a*(2*a-1)+J < (4*a-1)*a+a*a := by
  have h := Int.mul_nonneg (show 0≤a-1 by omega) (show 0≤a-3 by omega)
  grind

theorem dirty_transversal_mass (h : Int) (hh : 4≤h) :
    h+2 < 2*h+1 := by omega

theorem dirty_transversal_constant (h : Int) (hh : 4≤h) :
    ¬ (2*h+1) ∣ (h*h+h+1) := by
  intro hd
  obtain ⟨k,hk⟩ := hd
  have he : 3=(2*h+1)*(4*k-(2*h+1)) := by grind
  have hp : 1≤4*k-(2*h+1) := by
    apply Decidable.byContradiction; intro hn
    have hl := Int.mul_nonpos_of_nonneg_of_nonpos (show 0≤2*h+1 by omega) (show 4*k-(2*h+1)≤0 by omega)
    grind
  have hl := Int.mul_le_mul_of_nonneg_left hp (show 0≤2*h+1 by omega)
  grind

#print axioms excess_m_plus_two_cap
#print axioms excess_m_plus_two_defect
#print axioms plus_two_not_divisible
#print axioms deficit_count
#print axioms large_deficit_near_equality
#print axioms small_sum_clean_cap
#print axioms large_sum_clean_cap
#print axioms nine_grid_profile
#print axioms max_deficit_clean_cap
#print axioms two_pencil_overlap
#print axioms deficit_small_mod_obstruction
#print axioms t_surplus_lower
#print axioms t_surplus_strict
#print axioms unit_tangent_budget
#print axioms small_partner_strict
#print axioms two_partner_strict
#print axioms equal_partner_strict
#print axioms dirty_transversal_mass
#print axioms dirty_transversal_constant
end HalfCollision83
