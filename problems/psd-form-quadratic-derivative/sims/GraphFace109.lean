import Std

namespace GraphFace109

-- Elementary algebra used in the fourth-moment face and normal reductions.
theorem pair_weight (a b : Rat) : (a-b)^4 = a^4-4*a^3*b+6*a^2*b^2-4*a*b^3+b^4 := by grind

theorem nonedge_pairing_zero (a b : Rat) (h : a^2*b^2 = 0) : a = 0 ∨ b = 0 := by
  grind

theorem six_degree_transversal (u v t : Nat) (hu : u ≤ 2) (hv : v ≤ 2) (h : u+v+t=6) : 2 ≤ t := by omega

theorem rank_one_tangent_kernel (u1 u2 v1 v2 : Rat)
    (h11 : u1+v1=0) (h12 : u1+v2=0) (h21 : u2+v1=0) : u1=u2 ∧ v1=v2 := by grind

theorem rank_one_rows (p q : Nat) (hp : 0 < p) (hq : 0 < q) :
    p*q = p+q-1 ↔ p=1 ∨ q=1 := by
  cases p with
  | zero => omega
  | succ p =>
    cases q with
    | zero => omega
    | succ q =>
      simp only [Nat.succ_mul, Nat.mul_succ]
      have hh : p*q = 0 ↔ p=0 ∨ q=0 := Nat.mul_eq_zero
      grind

-- Exact scalar identity for the explicit double-zero cubic obstruction.
theorem square_double_zero (t a b : Rat) (ha : a=0) (_hb : b=0) : (t*a*b)^2=0 := by grind

#print axioms pair_weight
#print axioms nonedge_pairing_zero
#print axioms six_degree_transversal
#print axioms rank_one_tangent_kernel
#print axioms rank_one_rows
#print axioms square_double_zero
end GraphFace109
