import Lean

namespace QuarticSingleBase36

theorem branch_gap (d mu c m : Int) (hd : d ≤ 15)
    (hmu : d - 4 ≤ mu) (hc : 0 < c) (hm : 0 ≤ m) (hm' : m ≤ c) :
    4*c ≤ (34-2*d)*c+(2*mu-9)*m := by
  by_cases h : 0 ≤ 2*mu-9
  · have h1 : 0 ≤ (30-2*d)*c := Int.mul_nonneg (by omega) (by omega)
    have h2 := Int.mul_nonneg h hm
    grind
  · have h1 : 0 ≤ (2*d-8-9)*(m-c) := by
      apply Int.mul_nonneg_of_nonpos_of_nonpos <;> omega
    have h2 : 0 ≤ 2*(mu-d+4)*m := Int.mul_nonneg (by omega) hm
    have h3 : 0 ≤ (13:Int)*c := Int.mul_nonneg (by decide) (by omega)
    grind

theorem maximal_branch (d mu c m q e : Int) (hd : d ≤ 16)
    (hmu : d - 4 ≤ mu) (hc : 0 < c) (hm : 0 ≤ m) (hm' : m ≤ c)
    (hq : 0 ≤ q) (he : e=1 ∨ e=3)
    (hbound : e*((34-2*d)*c+(2*mu-9)*m+4*q) ≤ 6)
    (hdiv : e=1 → q=0 → c%3=0) : d=16 := by
  by_cases hn : d = 16
  · exact hn
  · have hd' : d ≤ 15 := by omega
    have h := branch_gap d mu c m hd' hmu hc hm hm'
    rcases he with he | he <;> subst e
    · have hq' : q=0 := by omega
      have := hdiv rfl hq'
      omega
    · omega

theorem simple_types (c m q e : Int) (hc : 0 < c) (hm : 0 ≤ m)
    (hq : 0 ≤ q) (he : e=1 ∨ e=3)
    (hb : e*(2*c+15*m+4*q)≤6)
    (hdiv : e=1 → q=0 → c%3=0) :
    m=0 ∧ ((e=3 ∧ c=1 ∧ q=0) ∨ (e=1 ∧ c=3 ∧ q=0) ∨ (e=1 ∧ c=1 ∧ q=1)) := by
  rcases he with he | he <;> subst e
  · by_cases hq' : q=0
    · have := hdiv rfl hq'
      omega
    · omega
  · omega

-- All numbers are cover-degree-27 units, except euler characteristics.
theorem reference_square : 27*((23:Int)^2 - 9*7^2) = 9*264 := by decide

theorem reference_euler : (27:Int)*4-18*8+12*42=468 := by decide

theorem quad_boundary_euler : (27:Int)*(2-4)+9*4 = -18 := by decide

theorem quad_boundary_square : 75-63 = (12:Int) := by decide

theorem global_budget (t q : Int) :
    3*(468-9*t-27*q)-(264-3*t-12*q) = 1140-24*t-69*q := by omega

theorem curve_cost (c e q : Int) (htypes :
    (e=3 ∧ c=1 ∧ q=0) ∨ (e=1 ∧ c=3 ∧ q=0) ∨ (e=1 ∧ c=1 ∧ q=1)) :
    25*c+6/e-3*q ≥ 27*c := by
  rcases htypes with h | h | h <;> rcases h with ⟨rfl,rfl,rfl⟩ <;> decide

theorem net_multibase_cost (t q : Int) :
    24*t+69*q-6*(t+q)=18*t+63*q := by omega

theorem finite_nonexceptional (c m n : Int) (hc : 0<c) (_hm : 0≤m)
    (hm' : m≤c) (hn : 3*n≤16*c-12*m) : 0<25*c-6*m-n := by omega

theorem finite_component (c m n : Int) (hc : 0<c) (_hm : 0≤m)
    (hm' : m≤c) (hn : 2*n≤12*c-9*m) : 0<25*c-6*m-n := by omega

theorem finite_exceptional (n : Int) (hn : 2*n≤9) : 0<6-n := by omega

theorem terminal (a b c t q extras : Int) (_ha : 0≤a) (hab : a≤b) (hbc : b≤c)
    (hs : 43≤a+b+c) (ht : 0≤t) (hq : 0≤q) (hx : 0≤extras) :
    1140 < 81*(b+c)+18*t+63*q+extras := by omega

#print axioms branch_gap
#print axioms maximal_branch
#print axioms simple_types
#print axioms reference_square
#print axioms reference_euler
#print axioms quad_boundary_euler
#print axioms quad_boundary_square
#print axioms global_budget
#print axioms curve_cost
#print axioms net_multibase_cost
#print axioms finite_nonexceptional
#print axioms finite_component
#print axioms finite_exceptional
#print axioms terminal
end QuarticSingleBase36
