import Std

/-! Core averaging and incidence arithmetic for the order-79 companion.
The graph-theoretic interpretation and Python DP are external, not Lean theorems. -/

theorem int_sq_lower (d : Int) : 5*d - 6 ≤ d*d := by
  by_cases h : d ≤ 2
  · have H : 0 ≤ (2-d)*(3-d) := Int.mul_nonneg (by omega) (by omega)
    simp only [Int.sub_mul, Int.mul_sub] at H
    omega
  · have H : 0 ≤ (d-2)*(d-3) := Int.mul_nonneg (by omega) (by omega)
    simp only [Int.sub_mul, Int.mul_sub] at H
    omega

def total : List Int → Int
  | [] => 0
  | d :: ds => d + total ds

def squares : List Int → Int
  | [] => 0
  | d :: ds => d*d + squares ds

theorem square_sum (ds : List Int) : 5 * total ds - 6 * (ds.length : Int) ≤ squares ds := by
  induction ds with
  | nil => simp [total, squares]
  | cons d ds ih =>
    have hd := int_sq_lower d
    simp only [total, squares, List.length_cons]
    omega

theorem support_sum_strict (ds : List Int) (p q : Int)
    (hLen : (ds.length : Int) = q) (hSum : total ds = 5*p)
    (hD : q < 2*p) : 13*p < squares ds := by
  have h := square_sum ds
  rw [hLen,hSum] at h
  omega

theorem triangle_incidence_floor (v t l : Nat)
    (h : 3*t ≥ l*v) (hl : l ≥ 30) (ht : t ≤ 220) : v ≤ 22 := by
  have hm : 30*v ≤ l*v := Nat.mul_le_mul_right v hl
  omega

theorem inherited_incidence (v l loss : Nat)
    (hv : v ≥ 2) (h : l > v-2) (hloss : loss ≤ v-2) :
    l-loss ≥ l-(v-2) ∧ l-loss > 0 := by
  omega

theorem vertex_minimal_surplus (p q y x : Int)
    (h : 0 < 2*p-q) (hDel : 2*(p-y) - (q-x) ≤ 0) :
    2*y-x ≥ 2*p-q ∧ 2*y > x := by omega

theorem extension_bound (p q t p0 q0 t0 x y a : Nat)
    (hp : p=p0+y) (hq : q=q0+x) (ht : t=t0+a)
    (ht0 : t0≥201) (htmax : t≤220) :
    a≤19 ∧ p0≤p ∧ q0≤q := by omega

#print axioms int_sq_lower
#print axioms square_sum
#print axioms support_sum_strict
#print axioms triangle_incidence_floor
#print axioms inherited_incidence
#print axioms vertex_minimal_surplus
#print axioms extension_bound
