import Lean
import Std

namespace Bicone37

-- Numerators after clearing the common denominator 120*(1+t).
def an (t : Rat) : Rat := 2*(t^4+4*t^3+10*t^2+24*t+21)
def bn (t : Rat) : Rat := (1-t)^2*(t^2+6*t+3)
def den (t : Rat) : Rat := 120*(1+t)
def g (u : Rat) : Rat := (1-u^3)/6
def rr (u : Rat) : Rat := u^2*(1-u)/2
def tt (u : Rat) : Rat := (1-u)^2*(1+2*u)/6
def w (u : Rat) : Rat := (1-u^2)/2
def delt (a b u : Rat) : Rat := b*u^2+a*w u-g u

theorem mass_decomposition (u : Rat) : g u = rr u + tt u := by
  unfold g rr tt; grind

theorem alpha_lower_num (t : Rat) :
  an t - den t/3 = 2*(t^4+4*t^3+10*t^2+4*t+1) := by
  unfold an den; grind

theorem alpha_upper_num (t : Rat) :
  den t/2 - an t = 2*(1-t)*(t^3+5*t^2+15*t+9) := by
  unfold an den; grind

theorem ratio_formula (u : Rat) :
  2*rr u*w u*(1+2*u) = 3*(1+u)*tt u*u^2 := by
  unfold rr w tt; grind

theorem prefix_mass (u s : Rat) :
  s*(s^2-u^2)/2-(s^3-u^3)/3 + u^2*(s-u)/2 = (s^3-u^3)/6 := by grind

-- The Hall polynomial factors after using its endpoint equality.
theorem hall_factor (a b u z : Rat) :
  let s := u+(1-u)*z
  b*u^2+a*(s^2-u^2)/2-(s^3-u^3)/6-delt a b u*z^2 =
  (1-z)*(b*u^2*(1+z)+u*(1-u)*(a-u/2)*z+(1-u)^3*z^2/6) := by
  dsimp; unfold delt w g; grind

-- Scaled Bernstein coefficient tables. The Python checker independently
-- verifies the exact polynomial expansion, not merely sampled signs.
def tableR : List (List Nat) := [[1,3,15,3],[8,48,72,12],[40,150,120,10],[60,120,60,0]]
def tableM : List (List Nat) := [[42,33,0,9],[165,135,15,45],[212,190,44,66],[90,90,30,30]]
def tableE : List (List Nat) := [[10,41,46,12,0,3],[51,177,180,48,9,15],[80,242,228,72,28,22],[40,110,100,40,20,10]]

theorem certificate_entries : (tableR.flatten.length, tableM.flatten.length, tableE.flatten.length) = (16,16,24) := by decide

#print axioms mass_decomposition
#print axioms alpha_lower_num
#print axioms alpha_upper_num
#print axioms ratio_formula
#print axioms prefix_mass
#print axioms hall_factor
#print axioms certificate_entries
end Bicone37
