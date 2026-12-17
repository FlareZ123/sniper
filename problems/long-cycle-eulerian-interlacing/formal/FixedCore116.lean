import Std

namespace FixedCore116
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def g2 (s : Rat) : Rat := 1-s
def g3 (s : Rat) : Rat := 1-s^2
def g4 (s : Rat) : Rat := 1-s^2
def g5 (s : Rat) : Rat := 1-s^4
def g6 (s : Rat) : Rat := 1-s^3-s^4+s^5
def g7 (s : Rat) : Rat := 1-s^6
def g10 (s : Rat) : Rat := 1-s^5-s^8+s^9

def repeated (j m : Nat) (g s : Rat) : Rat :=
  (List.range m).foldl (fun u r => u*(g+(j*r : Nat)*s^j)) 1

def core18 (s : Rat) : Rat :=
  repeated 2 4 (g2 s) s * repeated 3 2 (g3 s) s * g4 s

def core40 (s : Rat) : Rat :=
  repeated 4 3 (g4 s) s * repeated 6 3 (g6 s) s * g10 s

def core48 (s : Rat) : Rat :=
  repeated 4 3 (g4 s) s * repeated 5 3 (g5 s) s * repeated 7 3 (g7 s) s

def h (u : Rat → Rat) (sig q : Rat) : Rat := q*u (sig/q)

def inc (u : Rat → Rat) (sig q : Rat) : Rat := h u sig (q+1) - h u sig q

theorem core18_forward2 : inc core18 1 2 = 459911/2519424 ∧ 0 < inc core18 1 2 := by decide +kernel
theorem core18_reverse2 : inc core18 (-1) 2 = 31015913/7558272 ∧ 0 < inc core18 (-1) 2 := by decide +kernel
theorem core18_reverse3 : inc core18 (-1) 3 = -59211333407/123834728448 ∧ inc core18 (-1) 3 < 0 := by decide +kernel
theorem core18_reverse4 : inc core18 (-1) 4 = -367106672697453/2560000000000000 ∧ inc core18 (-1) 4 < 0 := by decide +kernel
theorem core18_binary : (2^3-2)/3 = (2 : Nat) := by decide +kernel

theorem core40_reverse2 : inc core40 (-1) 2 = -355686174303512245375/20725679973818752303104 ∧ inc core40 (-1) 2 < 0 := by decide +kernel
theorem core48_forward2 : inc core48 1 2 = -201670739878574606461535853125/1409852939643675077467378286592 ∧ inc core48 1 2 < 0 := by decide +kernel

-- The exact universal quadratic in the asymptotic logarithmic derivative.
theorem plus_factor (y : Rat) : 1+y/2-y*y/2 = (2-y)*(1+y)/2 := by grind
theorem minus_factor (y : Rat) : 1-y/2-y*y/2 = (1-y)*(2+y)/2 := by grind

theorem plus_pos (y : Rat) (h0 : 0 ≤ y) (h2 : y < 2) : 0 < 1+y/2-y*y/2 := by
  rw [plus_factor]
  have h : 0 < (2-y)*(1+y) := Rat.mul_pos (by grind) (by grind)
  grind

theorem plus_neg (y : Rat) (h2 : 2 < y) : 1+y/2-y*y/2 < 0 := by
  rw [plus_factor]
  have h := Rat.mul_lt_mul_of_pos_right (show 2-y < (0 : Rat) by grind) (show 0 < 1+y by grind)
  grind

theorem minus_pos (y : Rat) (h0 : 0 ≤ y) (h1 : y < 1) : 0 < 1-y/2-y*y/2 := by
  rw [minus_factor]
  have h : 0 < (1-y)*(2+y) := Rat.mul_pos (by grind) (by grind)
  grind

theorem minus_neg (y : Rat) (h1 : 1 < y) : 1-y/2-y*y/2 < 0 := by
  rw [minus_factor]
  have h := Rat.mul_lt_mul_of_pos_right (show 1-y < (0 : Rat) by grind) (show 0 < 2+y by grind)
  grind

-- The two density directions at target alphabet q: choose c=1 or c=3.
theorem density_constants : (1 : Rat)^2/2-1 = -1/2 ∧ (3 : Rat)^2/2-3 = 3/2 := by decide +kernel

#print axioms core18_forward2
#print axioms core18_reverse2
#print axioms core18_reverse3
#print axioms core18_reverse4
#print axioms core18_binary
#print axioms core40_reverse2
#print axioms core48_forward2
#print axioms plus_factor
#print axioms minus_factor
#print axioms plus_pos
#print axioms plus_neg
#print axioms minus_pos
#print axioms minus_neg
#print axioms density_constants
end FixedCore116
