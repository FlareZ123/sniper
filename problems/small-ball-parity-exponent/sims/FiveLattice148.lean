import Init
import Std.Tactic

set_option maxHeartbeats 4000000
set_option maxRecDepth 10000

/-- Symmetric Gram determinant and quadratic adjugate numerator.
Actual Gram is one fourth the displayed integer-scaled matrix. -/
def detSym (a b c d e f : Int) : Int :=
  a*b*c+2*d*e*f-a*f^2-b*e^2-c*d^2

def radNum (a b c d e f : Int) : Int :=
  a^2*(b*c-f^2)+b^2*(a*c-e^2)+c^2*(a*b-d^2)+
  2*a*b*(e*f-c*d)+2*a*c*(d*f-b*e)+2*b*c*(d*e-a*f)

theorem radius_small_012 (A D : Int) :
    radNum 4 (4*A) 4 (2*A) (A-4*D) (2*A) * (4*(A+4*D-4)) =
    (16*detSym 4 (4*A) 4 (2*A) (A-4*D) (2*A)) *
      (-(A^2-4*A*D-4*A+8)) := by
  unfold radNum detSym
  grind

theorem radius_small_021 (A D : Int) :
    radNum 4 (-2*A-8*D+8) 4 (-A-4*D+4) (A-4*D) (-A-4*D+4) * (16*A) =
    (16*detSym 4 (-2*A-8*D+8) 4 (-A-4*D+4) (A-4*D) (-A-4*D+4)) *
      (-(A^2-8*A-16*D^2)) := by
  unfold radNum detSym
  grind

theorem radius_small_102 (A D : Int) :
    radNum 4 (4*A) 4 (2*A) (A+4*D) (2*A) * (4*(A-4*D-4)) =
    (16*detSym 4 (4*A) 4 (2*A) (A+4*D) (2*A)) *
      (-(A^2+4*A*D-4*A+8)) := by
  unfold radNum detSym
  grind

theorem radius_large_021 (A D : Int) :
    radNum (4*A) (2*A-8*D+8) 4 (4*A) (2*A) (A-4*D+4) * (A-4*D-4) =
    (16*detSym (4*A) (2*A-8*D+8) 4 (4*A) (2*A) (A-4*D+4)) * (-2) := by
  unfold radNum detSym
  grind

theorem radius_t_012 (t : Int) :
    radNum 4 4 4 2 (4*t) 2 * (2*(2*t+1)) =
    (16*detSym 4 4 4 2 (4*t) 2) * (t+1) := by
  unfold radNum detSym
  grind

theorem radius_t_021 (t : Int) :
    radNum 4 (8*t+4) 4 (4*t+2) (4*t) (4*t+2) * 2 =
    (16*detSym 4 (8*t+4) 4 (4*t+2) (4*t) (4*t+2)) *
      (2*t^2-t+1) := by
  unfold radNum detSym
  grind

theorem radius_t_102 (t : Int) :
    radNum 4 4 4 2 (2-4*t) 2 * (8*(t-1)) =
    (16*detSym 4 4 4 2 (2-4*t) 2) * (2*t-3) := by
  unfold radNum detSym
  grind

/-- Bounded reservoir counts allow removal of a given short word,
two anchors, and the bounded parity-correcting word. -/
theorem reservoir_capacity (N B w a c : Nat)
    (hN : 2*B+2 ≤ N) (hw : w≤B) (ha : a≤2) (hc : c≤B) :
    w+a+c ≤ N := by omega

#print axioms radius_small_012
#print axioms radius_small_021
#print axioms radius_small_102
#print axioms radius_large_021
#print axioms radius_t_012
#print axioms radius_t_021
#print axioms radius_t_102
#print axioms reservoir_capacity
