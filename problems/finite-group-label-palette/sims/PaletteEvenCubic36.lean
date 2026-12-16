import Std

namespace PaletteEvenCubic36

-- All bounds are doubled to avoid fractions. l counts weak negative pins.
theorem high_strong_cut (h n a c : Int)
    (hh : 12 ≤ h) (hn : n ≤ h) (ha : 2*a < n) (hc : 0 ≤ c ∧ c ≤ 1) :
    6 ≤ h-a-c := by omega

theorem close_center_many_strong (h n a l : Int)
    (hh : 12 ≤ h) (hn : n ≤ h) (ha : n=2*a) (hd : h-n ≤ 3)
    (hl : 0 ≤ l ∧ l ≤ 4) : 5 ≤ n-l ∧ 5 ≤ h-a-1 := by omega

theorem weak_no_center_one_free (l : Int) (hl : 0 ≤ l ∧ l ≤ 4) :
    0 ≤ 8-2*l := by omega

theorem weak_no_center_many_free (a l : Int) (ha : 2 ≤ a) (hl : 0 ≤ l ∧ l ≤ 4) :
    0 ≤ 8*a-3*l := by omega

theorem weak_center_many_free (a l : Int) (ha : 2 ≤ a) (hl : 0 ≤ l ∧ l ≤ 4) :
    -l ≤ 8*a-4*l-4 := by omega

theorem weak_center_one_free (h l z : Int) (hh : 12 ≤ h) (hl : 0 ≤ l ∧ l ≤ 4)
    (hz : 0 ≤ z) : 0 ≤ 4+h-4*l+z := by omega

theorem weak_center_no_free (h l z : Int) (hh : 12 ≤ h) (hl : 0 ≤ l ∧ l ≤ 4)
    (hz : 0 ≤ z) : -l ≤ h-3*l-4+z := by omega

theorem combine_weak (l₁ l₂ F₁ F₂ : Int)
    (hl : l₁+l₂ ≤ 4) (hx : -l₁ ≤ F₁) (hy : -l₂ ≤ F₂) :
    -4 ≤ F₁+F₂ := by omega

def eqbit (x y : Bool) : Nat := if x==y then 1 else 0

def bad (v p x y : Bool) : Bool := (v==p) && (eqbit v p+eqbit v x+eqbit v y==2)

-- Four nonport centers in K3,3 minus the edge between the ports.
theorem no_all_bad (a₁ a₂ pa b₁ b₂ pb : Bool) :
    ¬ (bad a₁ pb b₁ b₂ && bad a₂ pb b₁ b₂ && bad b₁ pa a₁ a₂ && bad b₂ pa a₁ a₂) = true := by
  cases a₁ <;> cases a₂ <;> cases pa <;> cases b₁ <;> cases b₂ <;> cases pb <;> decide

#print axioms high_strong_cut
#print axioms close_center_many_strong
#print axioms weak_no_center_one_free
#print axioms weak_no_center_many_free
#print axioms weak_center_many_free
#print axioms weak_center_one_free
#print axioms weak_center_no_free
#print axioms combine_weak
#print axioms no_all_bad
end PaletteEvenCubic36
