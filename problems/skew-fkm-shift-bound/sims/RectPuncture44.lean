import Std

set_option warningAsError true

namespace RectPuncture44

-- The elementary residue-deficit identity used in the hook valuation.
theorem residue_deficit (q r s : Int) :
    r*s - q*(r+s-q) = (q-r)*(q-s) := by
  grind

theorem residual_nonneg (q r s : Int) (hr : 0 <= r) (hs : 0 <= s)
    (hrq : r <= q) (hsq : s <= q) :
    0 <= r*s - q*max 0 (r+s-q) := by
  by_cases h : r+s-q <= 0
  · rw [Int.max_eq_left h]
    simpa using Int.mul_nonneg hr hs
  · rw [Int.max_eq_right (by omega : 0 <= r+s-q), residue_deficit]
    exact Int.mul_nonneg (by omega) (by omega)

theorem residual_positive (q r s : Int) (hr : 0 < r) (hs : 0 < s)
    (hrq : r < q) (hsq : s < q) :
    0 < r*s - q*max 0 (r+s-q) := by
  by_cases h : r+s-q <= 0
  · rw [Int.max_eq_left h]
    simpa using Int.mul_pos hr hs
  · rw [Int.max_eq_right (by omega : 0 <= r+s-q), residue_deficit]
    exact Int.mul_pos (by omega) (by omega)

theorem forced_levels (x y : Nat) : x+y-max x y = min x y := by omega

theorem coin_cutoff (a b v u : Int) (hb : 0 < b)
    (hv : v < a) (hN : (a-1)*(b-1) <= u)
    (hdiv : a ∣ (u-v*b)) : v*b <= u := by
  by_cases h : v*b <= u
  · exact h
  · have hh : a ∣ (v*b-u) := by
      have hh := Int.dvd_neg.mpr hdiv
      have eq : -(u-v*b) = v*b-u := by omega
      rwa [eq] at hh
    have hl := Int.le_of_dvd (by omega : 0 < v*b-u) hh
    have hu := Int.mul_le_mul_of_nonneg_right (by omega : v <= a-1) (by omega : 0 <= b)
    have he : (a-1)*b - (a-1)*(b-1) = a-1 := by grind
    omega

def prod : List Int -> Int
  | [] => 1
  | x :: xs => x * prod xs

def telesc : List (Int × Int) -> Int
  | [] => 0
  | (h,_) :: xs => prod (xs.map Prod.snd) + h * telesc xs

-- Every pair differs by d, so the product difference is d times the
-- telescoping sum. This is the a-word expansion used for rectangles.
theorem telescoping (xs : List (Int × Int)) (d : Int)
    (h : ∀ p ∈ xs, p.1-p.2=d) :
    prod (xs.map Prod.fst) - prod (xs.map Prod.snd) = d * telesc xs := by
  induction xs with
  | nil => simp [prod,telesc]
  | cons p xs ih =>
    obtain ⟨a,b⟩ := p
    have hab := h (a,b) (by simp)
    have ht := ih (fun p hp => h p (by simp [hp]))
    simp [prod,telesc] at hab ⊢
    grind

def rise (x : Int) : Nat -> Int
  | 0 => 1
  | n+1 => x * rise (x+1) n

theorem rise_right (x : Int) (n : Nat) :
    rise x (n+1) = (x+(n:Int)) * rise x n := by
  induction n generalizing x with
  | zero => simp [rise]
  | succ n ih =>
    change x * rise (x+1) (n+1) = (x+((n+1:Nat):Int)) * (x * rise (x+1) n)
    rw [ih (x+1)]
    grind

-- Standard rising-factorial forward difference; iterating b times
-- gives the alternative b-word expansion.
theorem rise_difference (x : Int) (n : Nat) :
    rise (x+1) (n+1) - rise x (n+1) = (n+1:Int) * rise (x+1) n := by
  rw [rise_right (x+1) n]
  change (x+1+(n:Int))*rise (x+1) n - x*rise (x+1) n = (n+1:Int)*rise (x+1) n
  grind

end RectPuncture44

#print axioms RectPuncture44.residue_deficit
#print axioms RectPuncture44.residual_nonneg
#print axioms RectPuncture44.residual_positive
#print axioms RectPuncture44.forced_levels
#print axioms RectPuncture44.coin_cutoff
#print axioms RectPuncture44.telescoping
#print axioms RectPuncture44.rise_right
#print axioms RectPuncture44.rise_difference
