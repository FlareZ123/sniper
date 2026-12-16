import Std

namespace BellChenUnion96

-- The polynomial Euler filter acts diagonally on monomials; the following
-- scalar identities certify the finite exceptional-coordinate annihilator.
def filter (bad : List Int) (m : Int) : Int :=
  (bad.map fun c => m-c).prod

theorem filter_cons (bad : List Int) (m c : Int) :
    filter (c :: bad) m = (m-c)*filter bad m := by
  simp [filter]

theorem filter_kills (bad : List Int) (m : Int) (h : m ∈ bad) :
    filter bad m = 0 := by
  induction bad with
  | nil => simp at h
  | cons c cs ih =>
    rw [filter_cons]
    rcases List.mem_cons.mp h with he | hm
    · subst c; simp
    · rw [ih hm]; simp

theorem filter_positive (bad : List Int) (m : Int)
    (h : ∀ c ∈ bad, c < m) : 0 < filter bad m := by
  induction bad with
  | nil => simp [filter]
  | cons c cs ih =>
    rw [filter_cons]
    exact Int.mul_pos (by have := h c (by simp); omega)
      (ih (by intro a ha; exact h a (by simp [ha])))

-- Polynomial log jets P_k=f0^k (D^k log F), for k=3,...,6.
-- The analytic identity is P6 P3 - P5 P4 + 12 P3^3 = 0.
def p3 (u a b c : Int) : Int := u^2*c-3*u*a*b+2*a^3
def p4 (u a b c d : Int) : Int :=
  u^3*d-4*u^2*a*c-3*u^2*b^2+12*u*a^2*b-6*a^4
def p5 (u a b c d e : Int) : Int :=
  u^4*e-5*u^3*a*d-10*u^3*b*c+20*u^2*a^2*c+
  30*u^2*a*b^2-60*u*a^3*b+24*a^5
def p6 (u a b c d e f : Int) : Int :=
  u^5*f-6*u^4*a*e-15*u^4*b*d-10*u^4*c^2+30*u^3*a^2*d+
  120*u^3*a*b*c+30*u^3*b^3-120*u^2*a^3*c-270*u^2*a^2*b^2+
  360*u*a^4*b-120*a^6

def relation (u a b c d e f : Int) : Int :=
  p6 u a b c d e f * p3 u a b c -
  p5 u a b c d e * p4 u a b c d + 12*(p3 u a b c)^3

theorem sixth_jet_linear (u a b c d e f : Int) :
    p6 u a b c d e f = u^5*f + p6 u a b c d e 0 := by
  simp [p6]; grind

theorem relation_linear (u a b c d e f : Int) :
    relation u a b c d e f = u^5*p3 u a b c*f + relation u a b c d e 0 := by
  unfold relation
  rw [sixth_jet_linear u a b c d e f]
  grind

theorem specialization (u f : Int) :
    relation u 0 0 1 0 0 f = u^6*(u*f+2) := by
  simp [relation, p3, p4, p5, p6]
  grind

theorem specialization_coefficient (u : Int) :
    u^5*p3 u 0 0 1 = u^7 := by
  simp [p3]; grind

theorem specialization_nontrivial (u v f : Int)
    (hu : u ≠ 0) (hv : v ≠ 0)
    (h1 : relation u 0 0 1 0 0 f = 0)
    (h2 : relation v 0 0 1 0 0 f = 0) : u = v := by
  rw [specialization] at h1 h2
  have hu' : u^6 ≠ 0 := by simp [Int.pow_succ, hu]
  have hv' : v^6 ≠ 0 := by simp [Int.pow_succ, hv]
  have a : u*f+2=0 := (Int.mul_eq_zero.mp h1).resolve_left hu'
  have b : v*f+2=0 := (Int.mul_eq_zero.mp h2).resolve_left hv'
  have hf : f ≠ 0 := by intro hf; simp [hf] at a
  exact Int.eq_of_mul_eq_mul_right hf (by omega)

#print axioms filter_cons
#print axioms filter_kills
#print axioms filter_positive
#print axioms sixth_jet_linear
#print axioms relation_linear
#print axioms specialization
#print axioms specialization_coefficient
#print axioms specialization_nontrivial

end BellChenUnion96
