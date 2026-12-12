import Std

/- Two-row generalized Laguerre Wronskian companion.
   All identities are over arbitrary rationals, using actual formal
   coefficientwise derivatives of the classical monic polynomials.
   Nonzero common-root locus for degrees (2,4) and explicit triple root. -/
namespace LaguerreTwoRow70

abbrev Poly := List Rat

def ev : Poly → Rat → Rat
  | [], _ => 0
  | a :: as, x => a + x * ev as x

def diffFrom : Nat → Poly → Poly
  | _, [] => []
  | k, a :: as => (k * a) :: diffFrom (k+1) as

def diff (p : Poly) : Poly := diffFrom 1 p.tail

def p2 (a : Rat) : Poly :=
  [(a+1)*(a+2), -2*(a+2), 1]

def p4 (a : Rat) : Poly :=
  [(a+1)*(a+2)*(a+3)*(a+4),
   -4*(a+2)*(a+3)*(a+4),
   6*(a+3)*(a+4),
   -4*(a+4), 1]

def w (a z : Rat) : Rat :=
  (ev (p2 a) z * ev (diff (p4 a)) z -
   ev (diff (p2 a)) z * ev (p4 a) z) / 2

def wprime (a z : Rat) : Rat :=
  (ev (p2 a) z * ev (diff (diff (p4 a))) z -
   ev (diff (diff (p2 a))) z * ev (p4 a) z) / 2

theorem ode2 (a z : Rat) :
    z * ev (diff (diff (p2 a))) z +
      (a+1-z) * ev (diff (p2 a)) z + 2 * ev (p2 a) z = 0 := by
  simp [p2,diff,diffFrom,ev]
  grind

theorem ode4 (a z : Rat) :
    z * ev (diff (diff (p4 a))) z +
      (a+1-z) * ev (diff (p4 a)) z + 4 * ev (p4 a) z = 0 := by
  simp [p4,diff,diffFrom,ev]
  grind

theorem wronskian_ode (a z : Rat) :
    z * wprime a z = (z-a-1) * w a z - ev (p2 a) z * ev (p4 a) z := by
  simp [w,wprime,p2,p4,diff,diffFrom,ev]
  grind

theorem euclidean_remainder (a z : Rat) :
    ev (p4 a) z =
      (a^2+7*a+z^2-(2*a+12)*z+22) * ev (p2 a) z +
      2*(a+2)*(4*z-5*a-5) := by
  simp [p2,p4,ev]
  grind

theorem p2_at_linear_root (a : Rat) :
    ev (p2 a) ((5*a+5)/4) = (a-23)*(a+1)/16 := by
  simp [p2,ev]
  grind

theorem nonzero_common_root_iff (a z : Rat) (hz : z ≠ 0) :
    (ev (p2 a) z = 0 ∧ ev (p4 a) z = 0) ↔ (a = 23 ∧ z = 30) := by
  constructor
  · intro h
    obtain ⟨h2,h4⟩ := h
    have hm : a ≠ -2 := by
      intro ha
      rw [ha] at h2
      simp [p2,ev] at h2
      grind
    have hh := euclidean_remainder a z
    rw [h2,h4] at hh
    have hlin : 4*z-5*a-5 = 0 := by grind
    have hz' : z = (5*a+5)/4 := by grind
    have hprod := p2_at_linear_root a
    rw [← hz', h2] at hprod
    have ha : a = 23 ∨ a = -1 := by grind
    rcases ha with ha | ha
    · constructor
      · exact ha
      · grind
    · grind
  · rintro ⟨rfl,rfl⟩
    simp [p2,p4,ev]
    grind

theorem positive_exception_triple (z : Rat) :
    w 23 z = (z-30)^3 * (z^2-39*z+390) := by
  simp [w,p2,p4,diff,diffFrom,ev]
  grind

theorem exact_triple_cofactor :
    (30:Rat)^2-39*30+390 = 120 ∧ (120:Rat) ≠ 0 := by
  grind

#print axioms ode2
#print axioms ode4
#print axioms wronskian_ode
#print axioms euclidean_remainder
#print axioms p2_at_linear_root
#print axioms nonzero_common_root_iff
#print axioms positive_exception_triple
#print axioms exact_triple_cofactor

end LaguerreTwoRow70
