import Std

/-! Supporting scalar identities for the odd-extension cyclic obstruction.
The manuscript supplies the geometric duality, period-fiber argument, and
Fourier/degree/root count steps. -/
namespace ModelIICyclicOdd30
open Lean.Grind

def P {F : Type} [Field F] (u a : F) : F :=
  u^4+(1+a)*u^2+u+a

def Q {F : Type} [Field F] (u b : F) : F :=
  (u+u^4+b)*(1+u^2+u^4)+u^5

def R {F : Type} [Field F] (u a b : F) : F :=
  (a^3+a*b+a)*u^2+(a^2+a+b)*u+(a^3+a*b+a+b)

theorem quadratic_remainder {F : Type} [Field F] (char2 : ∀ x : F, x+x=0)
    (u a b : F) :
    Q u b = (a^2+a*u^2+b+u^4+u+1)*P u a+R u a b := by
  unfold P Q R
  have h := char2 (1:F)
  grind

theorem remainder_coefficients {F : Type} [Field F] (char2 : ∀ x : F, x+x=0)
    (a b : F) (h1 : a^3+a*b+a=0) (h2 : a^2+a+b=0)
    (h3 : a^3+a*b+a+b=0) : b=0 ∧ (a=0 ∨ a=1) := by
  have hb : b=0 := by grind
  have ha : a*(a+1)=0 := by grind
  have hh := char2 (1:F)
  grind

theorem no_degree_five_root {F : Type} [Field F] (char2 : ∀ x : F, x+x=0)
    (u : F) (hfield : u^32=u) (hp : u^4+u+1=0) : False := by
  have h := char2 (1:F)
  have h4 : u^4=u+1 := by grind
  have h16 : u^16=u := by
    calc
      u^16 = (u^4)^4 := by grind
      _ = (u+1)^4 := by rw [h4]
      _ = u^4+1 := by grind
      _ = u := by grind
  have h2 : u^2=u := by
    calc
      u^2 = (u^16)^2 := by rw [h16]
      _ = u^32 := by grind
      _ = u := hfield
  have h4' : u^4=u := by
    calc
      u^4 = (u^2)^2 := by grind
      _ = u^2 := congrArg (fun z : F => z^2) h2
      _ = u := h2
  rw [h4'] at hp
  have hu := char2 u
  grind

/-- The order-M even polynomial cannot have 2M-2 distinct double roots. -/
theorem double_root_overflow (m degree roots : Nat) (hm : m>1)
    (hd : degree≤2*m-2) (hr : roots≥2*m-2) (hcount : 2*roots≤degree) : False := by omega

#print axioms quadratic_remainder
#print axioms remainder_coefficients
#print axioms no_degree_five_root
#print axioms double_root_overflow
end ModelIICyclicOdd30
