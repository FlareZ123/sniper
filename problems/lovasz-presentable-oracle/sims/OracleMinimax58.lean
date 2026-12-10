import Std
namespace OracleMinimax58

def area (x : Rat) : Rat := if x ≤ 1 then x*x else 2*x-1
def slope (x : Rat) : Rat := if x ≤ 1 then 2*x else 2

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -x := by grind
    have hn := Rat.mul_nonneg h' h'
    grind

theorem support (x s : Rat) : area s + slope s * (x-s) ≤ area x := by
  by_cases hs : s ≤ 1
  · by_cases hx : x ≤ 1
    · have h := sq_nonneg (x-s)
      simp [area, slope, hs, hx]
      grind
    · have h1 := sq_nonneg (1-s)
      have h2 : 0 ≤ 1-s := by grind
      have h3 : 0 ≤ x-1 := by grind
      have h4 := Rat.mul_nonneg h2 h3
      simp [area, slope, hs, hx]
      grind
  · by_cases hx : x ≤ 1
    · have h := sq_nonneg (x-1)
      simp [area, slope, hs, hx]
      grind
    · simp [area, slope, hs, hx]
      grind

def weights (xs : List (Rat × Rat)) : Rat := (xs.map Prod.fst).sum
def mass (xs : List (Rat × Rat)) : Rat := (xs.map fun p => p.1*p.2).sum
def areas (xs : List (Rat × Rat)) : Rat := (xs.map fun p => p.1*area p.2).sum

theorem weighted_support (xs : List (Rat × Rat)) (s : Rat)
    (hn : ∀ p ∈ xs, 0 ≤ p.1) :
    weights xs * area s + slope s * (mass xs - s*weights xs) ≤ areas xs := by
  induction xs with
  | nil => simp [weights, mass, areas]; grind
  | cons p ps ih =>
    have hp : 0 ≤ p.1 := hn p (by simp)
    have h := Rat.mul_le_mul_of_nonneg_left (support p.2 s) hp
    have ht := ih (fun q hq => hn q (by simp [hq]))
    simp [weights, mass, areas] at ht ⊢
    grind

theorem weighted_jensen (xs : List (Rat × Rat)) (s : Rat)
    (hn : ∀ p ∈ xs, 0 ≤ p.1) (hm : mass xs = s*weights xs) :
    weights xs * area s ≤ areas xs := by
  have h := weighted_support xs s hn
  rw [hm] at h
  grind

theorem pair_regret (p n v : Rat) (h : p+n ≥ 2*v) (r : Rat) :
    v ≤ r+n ∨ v ≤ -r+p := by
  grind

#print axioms support
#print axioms weighted_support
#print axioms weighted_jensen
#print axioms pair_regret
end OracleMinimax58
