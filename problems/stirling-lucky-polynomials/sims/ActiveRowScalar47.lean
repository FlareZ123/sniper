import Lean

/- Exact base case and rational constants for the m >= 47 factorial reserve. -/

def reserve47 : Nat := ((List.range 46).map (fun i => 189 + i)).prod

theorem reserve47_base : reserve47 ≥ 4^47 * 47^47 := by decide

theorem paired_ratio_constant (m i : Nat) (hm : 12 ≤ m)
    (hi : 1 ≤ i) (hi4 : i ≤ 4) :
    (5*m+i)*100 ≥ (4*m+i)*123 := by omega

theorem reserve_ratio_dominates (m : Nat) (hm : 27 ≤ m) :
    5*m*123^4 > 11*(m+1)*100^4 := by omega
