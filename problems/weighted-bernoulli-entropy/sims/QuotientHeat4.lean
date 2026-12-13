import Std.Tactic
set_option warningAsError true
set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- All numbers are rational; no analytic theorem is formalized here.
theorem factor_small : (1:Rat) - (15/16)*(3/16) < (91/100)^2 := by decide +kernel
theorem factor_mid : (1:Rat) - (15/16)*(3/5) < (2/3)^2 := by decide +kernel
theorem factor_large : (1:Rat) - (15/16)*(19/20) < (1/3)^2 := by decide +kernel
theorem second_mode : (91:Rat)/100*(2/3) < (39/50)^2 := by decide +kernel
theorem kanto : (129:Rat)^2 / (4*128) < 36 := by decide +kernel
theorem low_endpoint : ((93:Rat)/32)^6 / 720 * ((31:Rat)/32)^192 > 2*((1:Rat)/63)^2 := by decide +kernel
theorem low_length : (4096:Rat)/576 > 3 + 2/64 := by decide +kernel

def delta (n : Nat) : Rat := 6*((91:Rat)/100)^n
def r (n : Nat) : Rat := ((39:Rat)/50)^n
def cgate (n : Nat) : Rat := (3*(n:Rat)/2)*(130*r n + 1536*(24*(n:Rat)+6)*(r n)^2)
def egate (n : Nat) : Rat := 2*((n:Rat)-1)*(delta n)^2/(1-delta n)

theorem high_delta : delta 45 < 1 := by decide +kernel
theorem high_margin : cgate 45 + egate 45 < 1 := by decide +kernel
theorem decrease_first : (46:Rat)/45*(39/50) < 1 := by decide +kernel
theorem decrease_second : (46:Rat)/45*(24*46+6)/(24*45+6)*(39/50)^2 < 1 := by decide +kernel
theorem decrease_rem : (45:Rat)/44*(91/100)^2 < 1 := by decide +kernel
#print axioms factor_small
#print axioms factor_mid
#print axioms factor_large
#print axioms second_mode
#print axioms kanto
#print axioms low_endpoint
#print axioms low_length
#print axioms high_delta
#print axioms high_margin
#print axioms decrease_first
#print axioms decrease_second
#print axioms decrease_rem
