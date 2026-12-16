import Lean

namespace NecklacePartialRounding106

/-- After degree-two suppression in a noncycle connected component,
    q chains and b branch vertices have q+1=b+d and degree sum at least 3b.
    Here d is its cycle rank. -/
theorem compressed_component (q b d : Nat) (hr : q+1=b+d)
    (hdeg : 3*b ≤ 2*q) : q+3 ≤ 3*d := by omega

def chains : List (Nat × Nat) → Nat
  | [] => 0
  | (q,_)::xs => q+chains xs

def rank : List (Nat × Nat) → Nat
  | [] => 0
  | (_,d)::xs => d+rank xs

theorem compression_sum (xs : List (Nat × Nat))
    (h : ∀ a ∈ xs, a.1 ≤ 3*a.2) : chains xs ≤ 3*rank xs := by
  induction xs with
  | nil => simp [chains, rank]
  | cons a xs ih =>
    rcases a with ⟨q,d⟩
    have hq := h (q,d) (by simp)
    have hx := ih (fun a ha => h a (by simp [ha]))
    simp [chains, rank] at *
    omega

/-- A chain meets a colour-recipient node at most twice. Centered weights
    in [-D/2,D/2] therefore contribute at most D in absolute value. -/
theorem two_coefficients (x y D : Rat)
    (hx : -(D/2) ≤ x ∧ x ≤ D/2) (hy : -(D/2) ≤ y ∧ y ≤ D/2) :
    -D ≤ x+y ∧ x+y ≤ D := by grind

/-- Freeze coordinate functionals by rank, not by their cardinality.
    At most f protected valuation rows can consume f further dimensions. -/
theorem remaining_dimension (d frozenRank f freeDim : Nat)
    (h : d ≤ frozenRank+f+freeDim)
    (hr : 2*frozenRank < d) (hf : 4*f ≤ d) : 4*freeDim > d := by omega

/-- Exact averaging over all independent sign vectors, in one scalar
    coordinate. No probabilistic or transcendental axioms are used. -/
def signedAverage (e : Rat) : List Rat → Rat
  | [] => e
  | a::xs => (signedAverage (e+a) xs + signedAverage (e-a) xs)/2

def signedEnergy (e : Rat) : List Rat → Rat
  | [] => e^2
  | a::xs => (signedEnergy (e+a) xs + signedEnergy (e-a) xs)/2

def squareSum : List Rat → Rat
  | [] => 0
  | a::xs => a^2+squareSum xs

theorem sign_mean (e : Rat) (xs : List Rat) : signedAverage e xs = e := by
  induction xs generalizing e with
  | nil => rfl
  | cons a xs ih => simp [signedAverage, ih]; grind

theorem sign_second_moment (e : Rat) (xs : List Rat) :
    signedEnergy e xs = e^2 + squareSum xs := by
  induction xs generalizing e with
  | nil => simp [signedEnergy, squareSum]; grind
  | cons a xs ih => simp [signedEnergy, squareSum, ih]; grind

/-- Scalar cancellation used in the dimension-drop probability bound. -/
theorem energy_failure (d n prob : Rat) (hd : 0 < d)
    (hn : n ≤ 3*d) (h : 24*d*prob ≤ 4*n) : prob ≤ 1/2 := by
  by_cases hp : prob ≤ 1/2
  · exact hp
  · have hh := Rat.mul_lt_mul_of_pos_left (show 1/2 < prob by grind) (show 0 < 24*d by grind)
    grind

theorem protected_failure (d mean prob : Rat) (hd : 0 < d)
    (hm : 16*mean ≤ d) (h : d*prob ≤ 4*mean) : prob ≤ 1/4 := by
  by_cases hp : prob ≤ 1/4
  · exact hp
  · have hh := Rat.mul_lt_mul_of_pos_left (show 1/4 < prob by grind) hd
    grind

theorem success_probability (p q : Rat) (hp : p ≤ 1/2) (hq : q ≤ 1/4) :
    1-p-q ≥ 1/4 := by grind

/-- Rational estimates for the final geometric-series constant. -/
theorem series_constant :
    (48:Rat) * (100/29 + (71/100)/(10*(29/100)^2)) * (15/8) < 400 := by grind

#print axioms compressed_component
#print axioms compression_sum
#print axioms two_coefficients
#print axioms remaining_dimension
#print axioms sign_mean
#print axioms sign_second_moment
#print axioms energy_failure
#print axioms protected_failure
#print axioms success_probability
#print axioms series_constant
end NecklacePartialRounding106
