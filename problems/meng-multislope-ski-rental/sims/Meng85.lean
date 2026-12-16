import Std
namespace Meng85

def total : List Rat → Rat
  | [] => 0
  | x::xs => x + total xs

def sqTotal : List Rat → Rat
  | [] => 0
  | x::xs => x*x + sqTotal xs

-- Left and right Stieltjes sums for a level path, including any starting level.
def left : Rat → List Rat → Rat
  | _, [] => 0
  | a, g::gs => a*g + left (a+g) gs

def right : Rat → List Rat → Rat
  | _, [] => 0
  | a, g::gs => (a+g)*g + right (a+g) gs

theorem left_telescopes (a : Rat) (gs : List Rat) :
    2 * left a gs = (a+total gs)*(a+total gs)-a*a-sqTotal gs := by
  induction gs generalizing a with
  | nil => simp [left,total,sqTotal]; grind
  | cons g gs ih =>
    simp only [left,total,sqTotal]
    have h := ih (a+g)
    grind

theorem right_telescopes (a : Rat) (gs : List Rat) :
    2 * right a gs = (a+total gs)*(a+total gs)-a*a+sqTotal gs := by
  induction gs generalizing a with
  | nil => simp [right,total,sqTotal]; grind
  | cons g gs ih =>
    simp only [right,total,sqTotal]
    have h := ih (a+g)
    grind

theorem rat_square_nonnegative (x : Rat) : 0 ≤ x*x := by
  rcases Rat.le_total (a:=0) (b:=x) with h|h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hn hn
    grind

theorem nonnegative_sqTotal (gs : List Rat) : 0 ≤ sqTotal gs := by
  induction gs with
  | nil => simp [sqTotal]
  | cons g gs ih =>
    simp only [sqTotal]
    have hg := rat_square_nonnegative g
    grind

-- Sum of squared deviations from any fixed center.
def deviations (a : Rat) : List Rat → Rat
  | [] => 0
  | g::gs => (g-a)*(g-a)+deviations a gs

theorem deviations_nonnegative (a : Rat) (gs : List Rat) : 0 ≤ deviations a gs := by
  induction gs with
  | nil => simp [deviations]
  | cons g gs ih =>
    simp only [deviations]
    have h := rat_square_nonnegative (g-a)
    grind

theorem deviations_identity (a : Rat) (gs : List Rat) :
    deviations a gs = sqTotal gs - 2*a*total gs + (gs.length : Rat)*a*a := by
  induction gs with
  | nil => simp [deviations,sqTotal,total]; grind
  | cons g gs ih =>
    simp only [deviations,sqTotal,total,List.length_cons]
    have hc : ((gs.length+1 : Nat) : Rat) = (gs.length : Rat)+1 := by simp
    rw [hc,ih]
    grind

theorem mean_energy (gs : List Rat) (a : Rat) (hmean : total gs = (gs.length : Rat)*a) :
    total gs * total gs ≤ (gs.length : Rat)*sqTotal gs := by
  have hn := deviations_nonnegative a gs
  rw [deviations_identity,hmean] at hn
  have h1 : (gs.length : Rat)*a*a ≤ sqTotal gs := by grind
  have h2 : (0 : Rat) ≤ (gs.length : Rat) := Rat.natCast_nonneg
  have h3 := Rat.mul_le_mul_of_nonneg_left h1 h2
  rw [hmean]
  grind

-- Clears the normalized exact identity and isolates the scalar energy envelope.
theorem normalized_envelope (d z e r s w : Rat)
    (hr : r = 2-d+e)
    (h : r*r*w = (4-d)*z+e*e-d*(1-d/2+e)+s) :
    r*r*(z-w)+s+(1-z)*e*e-((4-2*d)*z+d)*e =
      d*(1-d/2)-(3*d-d*d)*z := by grind

#print axioms left_telescopes
#print axioms right_telescopes
#print axioms nonnegative_sqTotal
#print axioms deviations_nonnegative
#print axioms deviations_identity
#print axioms mean_energy
#print axioms normalized_envelope
end Meng85
