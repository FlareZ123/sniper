import Std

namespace PaletteEvenTerminal36

-- h is the center's degree, n the number of negative pins, a the number
-- of free center-shore vertices, c the center indicator.
theorem high_pin_slack (h n a c : Int)
    (hh : 8 ≤ h) (hn : n ≤ h) (hc : 0 ≤ c ∧ c ≤ 1)
    (ha : 2*a < n) : 4 ≤ h-a-c := by omega

theorem equality_many_pins (h n a l : Int)
    (hh : 8 ≤ h) (hn : n ≤ h) (ha : n = 2*a)
    (hd : h-n ≤ 3) (hl : 0 ≤ l ∧ l ≤ 2) :
    3 ≤ n-l ∧ 3 ≤ h-a-1 := by omega

-- In the sparse-center-shore case each negative nonport pin gives
-- nonnegative net correction; the center/free terms pay the port losses.
theorem nonzero_free_budget (l₁ l₂ a₁ a₂ c₁ c₂ : Int)
    (hl : l₁+l₂ ≤ 2) (ha : 1 ≤ a₁+a₂) (hc : c₁+c₂ ≤ 1) :
    -2 ≤ (-2*l₁+4*a₁-2*c₁)+(-2*l₂+4*a₂-2*c₂) := by omega

-- When a=0, a port losing b incidences has doubled loss at most 1+b.
theorem port_budget (l b : Int) (hl : 0 ≤ l ∧ l ≤ 2)
    (hb : 0 ≤ b ∧ b ≤ 2) : -(4 : Int) ≤ -(l+b) := by omega

theorem center_port_compensation (h l : Int)
    (hh : 8 ≤ h) (hl : 0 ≤ l ∧ l ≤ 2) : 0 ≤ h-2*l-4 := by omega

-- Defective even edges have spin difference 4 if the degrees agree mod4,
-- or 0 if the degrees differ by 2 mod4.  W=2d+s modulo 8.
theorem equal_residue_repair (d e s t : Int)
    (hd : (d-e)%4=0) (hs : (s-t)%8=4) :
    (2*d+s-(2*e+t))%8=4 := by omega

theorem mixed_residue_repair (d e s t : Int)
    (hd : (d-e)%4=2) (hs : (s-t)%8=0) :
    (2*d+s-(2*e+t))%8=4 := by omega

-- Every Lovasz deficit is even when the prescribed total parity is even.
theorem strict_four_eta (eta : Int) (he : eta%2=0) (hb : -8 < 4*eta) : 0 ≤ eta := by omega

theorem weak_two_eta (eta : Int) (he : eta%2=0) (hb : -2 ≤ 2*eta) : 0 ≤ eta := by omega

#print axioms high_pin_slack
#print axioms equality_many_pins
#print axioms nonzero_free_budget
#print axioms port_budget
#print axioms center_port_compensation
#print axioms equal_residue_repair
#print axioms mixed_residue_repair
#print axioms strict_four_eta
#print axioms weak_two_eta
end PaletteEvenTerminal36
