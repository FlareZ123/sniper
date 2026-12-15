import Std

namespace Q88Pathless66

-- The actual-host cycle classification is prose. These are its numeric consequences.
theorem no_small_regular_orbit (bad orbit : Nat)
    (hcap : bad + orbit = 5) (hmin : 3 ≤ orbit) (hshort : orbit < 5)
    (hfour : orbit = 4 → False) : bad = 2 ∧ orbit = 3 := by
  have h : orbit ≠ 4 := fun he => hfour he
  omega

theorem clean_cycle_cover (m pure mixed : Nat)
    (hm : m ≤ 3) (hp : pure = 0 ∨ pure = 6)
    (hres : m + pure + 5 * mixed = 8) :
    (m = 2 ∧ pure = 6 ∧ mixed = 0) ∨ (m = 3 ∧ pure = 0 ∧ mixed = 1) := by
  rcases hp with h | h <;> omega

theorem short_cover (pure fullMixed : Nat)
    (hp : pure = 0 ∨ 6 ≤ pure) (hres : 3 + pure + 5*fullMixed = 8) :
    pure = 0 ∧ fullMixed = 1 := by
  rcases hp with h | h <;> omega

theorem no_short_pathless (n S Du p E otherOdd : Nat)
    (hn : 9 ≤ n) (hOdd : 8 ≤ S + Du + otherOdd)
    (hDu : Du ≤ 2) (hOther : otherOdd ≤ 1)
    (hPE : otherOdd + 1 ≤ p + E)
    (hCharge : n + 2*S + 2 + Du + p + E ≤ 24) : False := by omega

theorem even_pathless_support (n S Du p E otherOdd : Nat)
    (hOdd : 8 ≤ S + Du + otherOdd)
    (hDu : Du ≤ 2) (hOther : otherOdd ≤ 1)
    (hPE : otherOdd + 1 ≤ p + E)
    (hCharge : n + 2*S + 2 + Du + p + E ≤ 24) : n ≤ 8 := by omega

theorem universal_pathless_mutual (a b c : Nat)
    (h1 : 1 ≤ a+b) (h2 : 1 ≤ a+c) (h3 : 1 ≤ b+c) : 2 ≤ a+b+c := by omega

theorem no_pathless_at_ten (n B : Nat)
    (hn : n = 10) (hB : 5 ≤ B) (hCharge : n + 2*B ≤ 19) : False := by omega

theorem zero_incoming_ten (p2 p3 E2 E3 : Nat)
    (hp2 : 1 ≤ p2) (hp3 : 1 ≤ p3)
    (h : p2+p3+E2+E3=2) : p2=1 ∧ p3=1 ∧ E2=0 ∧ E3=0 := by omega

#print axioms no_small_regular_orbit
#print axioms clean_cycle_cover
#print axioms short_cover
#print axioms no_short_pathless
#print axioms even_pathless_support
#print axioms universal_pathless_mutual
#print axioms no_pathless_at_ten
#print axioms zero_incoming_ten
end Q88Pathless66
