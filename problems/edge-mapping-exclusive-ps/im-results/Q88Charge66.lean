import Std

namespace Q88Charge66

-- Only the abstract local implications and scalar deductions are formalized.
-- The intrinsic-host-to-premises bridge is given in the accompanying proof.
theorem paired_light_partners {V : Type} (v w x y : V)
    (hv : w = x -> v = y) (hw : v = y -> w = x)
    (hclique : w = x ∨ v = y) : w = x ∧ v = y := by
  rcases hclique with h | h
  · exact ⟨h, hv h⟩
  · exact ⟨hw h, h⟩

theorem light_independent_triple {V : Type} (R : V → Prop)
    (F : V → V → Prop) (v w z : V)
    (hvw : v ≠ w) (hvz : v ≠ z) (hwz : w ≠ z)
    (hrv : R v) (hrw : R w) (hrz : R z)
    (hzeroV : ∀ t, R t → ¬ F t v)
    (hzeroW : ∀ t, R t → ¬ F t w)
    (houtV : ¬ F v z) (houtW : ¬ F w z)
    (halpha : ∀ a b c, a ≠ b → a ≠ c → b ≠ c → R a → R b → R c →
      F a b ∨ F b a ∨ F a c ∨ F c a ∨ F b c ∨ F c b) : False := by
  rcases halpha v w z hvw hvz hwz hrv hrw hrz with h | h | h | h | h | h
  · exact hzeroW v hrv h
  · exact hzeroV w hrw h
  · exact houtV h
  · exact hzeroV z hrz h
  · exact houtW h
  · exact hzeroW z hrz h

theorem unit_repeat (p z o c : Nat) (hp : 1 ≤ p) (ho : o ≤ 1)
    (heq : p + z = 1 + o + c) : z - 1 ≤ c := by omega

theorem sat_repeat (p z o c : Nat) (hp : 1 ≤ p) (ho : o ≤ 1)
    (heq : p + z = 1 + 2 * o + c) :
    z - 1 ≤ c + (if o = 1 ∧ p = 1 then 1 else 0) := by
  split <;> omega

theorem special_repeat (z : Nat) : z - 1 + (if z = 0 then 0 else 1) = z := by
  split <;> omega

theorem charged_specials (n S Du p E B C Z T L : Nat)
    (hL : L ≤ 1) (hT : T ≤ 2 * B) (hE : E ≤ C)
    (hRep : Z + E ≤ T + C + L)
    (hExact : 24 + Z = 2 * B + n + 2 * S + 2 + Du + p + C)
    (hFull : T = 2 * B → Z ≤ 2 * B) :
    n + 2 * S + 2 + Du + p + E ≤ 24 := by
  by_cases h : T = 2 * B
  · have hh := hFull h
    omega
  · omega

theorem odd_clean_pathless_impossible (m rem : Nat)
    (hres : 5 * m + rem = 8) (hodd : m % 2 = 1)
    (hcycle : rem = 0 ∨ 5 ≤ rem) : False := by omega

theorem support_ten (n S Du o2 o3 p E : Nat)
    (hS : 4 ≤ S) (hO : 8 ≤ S + Du + o2 + o3)
    (hPE : o2 + o3 ≤ p + E)
    (hCharge : n + 2 * S + 2 + Du + p + E ≤ 24) : n ≤ 10 := by omega

theorem support_nineteen (n S H B L : Nat)
    (hS : 4 ≤ S) (hH : 2 ≤ H) (hL : L ≤ 1)
    (hBudget : n + S + H + 2 * B ≤ 24 + L) : n + 2 * B ≤ 19 := by omega

theorem final_support_range (n B : Nat) (hn : 5 ≤ n) (hN : n ≤ 10)
    (hB : B ≤ 6) (hCharge : n + 2 * B ≤ 19) :
    (B ≤ 4 ∧ 5 ≤ n ∧ n ≤ 10) ∨ (B = 5 ∧ 5 ≤ n ∧ n ≤ 9) ∨
    (B = 6 ∧ 5 ≤ n ∧ n ≤ 7) := by omega

theorem boundary_ten (n S Du o2 o3 p E : Nat)
    (hn : n = 10) (hS : 4 ≤ S) (hDu : Du ≤ 2) (h2 : o2 ≤ 1) (h3 : o3 ≤ 1)
    (hO : 8 ≤ S + Du + o2 + o3) (hPE : o2 + o3 ≤ p + E)
    (hCharge : n + 2 * S + 2 + Du + p + E ≤ 24) :
    S = 4 ∧ Du = 2 ∧ o2 = 1 ∧ o3 = 1 ∧ p + E = 2 := by omega

#print axioms paired_light_partners
#print axioms light_independent_triple
#print axioms unit_repeat
#print axioms sat_repeat
#print axioms special_repeat
#print axioms charged_specials
#print axioms odd_clean_pathless_impossible
#print axioms support_ten
#print axioms support_nineteen
#print axioms final_support_range
#print axioms boundary_ten
end Q88Charge66
