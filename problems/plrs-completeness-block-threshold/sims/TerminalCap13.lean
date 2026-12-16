import Std
set_option linter.unusedVariables false
namespace TerminalCap13

theorem window_arithmetic (e t : Int) (he : 2 ≤ e) (ht : 1 ≤ t)
    (h : e-3 < t) :
    0 < 2*t-e+4 ∧ e-2 < 2*t-e+4 ∧
    2*t+e < 3*(2*t-e+4) ∧
    2*t+e < 2*(2*t-e+4)+(t+1) := by omega

theorem charge_one (e t u : Int) (he : 2 ≤ e) (ht : 1 ≤ t)
    (h : e-3 < t) (hu : 0 ≤ u) (hlarge : 2 ≤ u)
    (hcharge : 2*t-e+4 + 2*(t+1) ≤ 2*t+e) : False := by omega

theorem charge_two (e t : Int) (he : 2 ≤ e) (ht : 1 ≤ t)
    (h : e-3 < t)
    (hcharge : 2*(2*t-e+4)+(t+1) ≤ 2*t+e) : False := by omega

theorem charge_three (e t : Int) (he : 2 ≤ e) (ht : 1 ≤ t)
    (h : e-3 < t) (hcharge : 3*(2*t-e+4) ≤ 2*t+e) : False := by omega

theorem charge_two_large (e t : Int) (h : 3*e-8 < 2*t)
    (hcharge : 2*(2*t-e+4) ≤ 2*t+e) : False := by omega

theorem reflection_bound (e t v u b eta D : Int)
    (h1 : v+D ≤ e+u+eta) (h2 : v ≤ b+D)
    (h3 : t ≤ 1+2*v) (h4 : u+b+eta ≤ 4) :
    t ≤ 1+2*((e+4)/2) ∧ t ≤ e+5 := by omega

theorem reflection_bound_strong (e t v u b eta D : Int)
    (h1 : v+D ≤ e+u+eta) (h2 : v ≤ b+D)
    (h3 : t ≤ 1+2*v) (h4 : u+b+eta ≤ 3) :
    t ≤ 1+2*((e+3)/2) := by omega

theorem final_cap (e t : Int) (he : 2 ≤ e) (ht : 0 ≤ t)
    (hWeak : e-3 < t → t ≤ 1+2*((e+4)/2))
    (hStrong : e-3 < t → 3*e-8 < 2*t → t ≤ 1+2*((e+3)/2)) :
    t ≤ min (1+2*((e+4)/2)) (max ((3*e-8)/2) (1+2*((e+3)/2))) ∧
    t ≤ e+5 := by
  have hw : t ≤ 1+2*((e+4)/2) := by
    by_cases h : e-3 < t
    · exact hWeak h
    · omega
  have hs : t ≤ max ((3*e-8)/2) (1+2*((e+3)/2)) := by
    by_cases h : e-3 < t
    · by_cases h' : 3*e-8 < 2*t
      · have h2 := hStrong h h'
        omega
      · omega
    · omega
  omega

def cap (e : Int) : Int := min (1+2*((e+4)/2))
  (max ((3*e-8)/2) (1+2*((e+3)/2)))
example : cap 2 = 5 := by decide
example : cap 3 = 7 := by decide
example : cap 9 = 13 := by decide
example : cap 10 = 13 := by decide
end TerminalCap13

#print axioms TerminalCap13.window_arithmetic
#print axioms TerminalCap13.charge_one
#print axioms TerminalCap13.charge_two
#print axioms TerminalCap13.charge_three
#print axioms TerminalCap13.charge_two_large
#print axioms TerminalCap13.reflection_bound
#print axioms TerminalCap13.reflection_bound_strong
#print axioms TerminalCap13.final_cap
