import Std

namespace PairCycleBudget60

/-- Arithmetic of a positive forcing block. z counts earlier isolated
    discounted-seed slots, p earlier positive-block slots, s spare slots.
    t counts triple rows; the other b-t rows are pairs. -/
theorem blockBudget (f b t z p s : Nat)
    (hf : 1 <= f)
    (hslots : s + 2*b + t = 3*(f+1))
    (hext : z+p+t <= b)
    (h1 : f = 1 -> b <= 1)
    (h2 : f = 2 -> b <= 2)
    (h3 : f = 3 -> b <= 4)
    (h4 : f = 4 -> b <= 6)
    (hcycle : 0 < z -> b <= t+p+f+3)
    (hk33 : f = 5 -> b = 9 -> 0 < z -> b <= t+p+f+1) :
    53*b+8+4*z+8*s <= 97*f+8*p := by
  by_cases hlarge : 8 <= f
  · omega
  · have hc : f=1 ∨ f=2 ∨ f=3 ∨ f=4 ∨ f=5 ∨ f=6 ∨ f=7 := by omega
    rcases hc with h | h | h | h | h | h | h
    · have h' := h1 h; omega
    · have h' := h2 h; omega
    · have h' := h3 h; omega
    · have h' := h4 h; omega
    · by_cases hb : b=9
      · by_cases hz : 0<z
        · have h' := hk33 h hb hz; omega
        · omega
      · omega
    · by_cases hb : b=10
      · by_cases hz : 0<z
        · have h' := hcycle hz; omega
        · omega
      · omega
    · by_cases hb : b=12
      · by_cases hz : 0<z
        · have h' := hcycle hz; omega
        · omega
      · omega

/-- Aggregate bound. Hitting steps on the peeled residual core ensure each
    isolated discounted seed supplies at least two later pair slots. -/
theorem aggregate (a h F N Z P S q0 p0 : Nat)
    (hlocal : 53*h + 8*N + 4*Z + 8*S <= 97*F + 8*P)
    (hspare : P <= S)
    (hleaf : 2*q0 <= Z)
    (hcount : a+h = F+N+q0+p0)
    (hordinary : p0 <= a) :
    105*(h-F) <= 44*h := by
  omega

/-- Hit exponent 1/2 bound, with exact integer scaling. -/
theorem scalarMargin (h F a p q : Nat)
    (hF : 105*(h-F) <= 44*h)
    (hFle : F <= h)
    (hseeds : p+q+F=a+h)
    (hp : p<=a) :
    105*(2*p+q) <= 210*a+44*h := by
  omega

#print axioms blockBudget
#print axioms aggregate
#print axioms scalarMargin
end PairCycleBudget60
