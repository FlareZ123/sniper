import Std

namespace DualServerQuantitative2

-- All certificates use exact integer cross-multiplication, not Float.
def num (D k c s j : Nat) : Nat :=
  2*c*2^s*k^(D-1) + c*k^D + 2*c*2^s*(k-1)^D + j*2^s*k^D
def den (D k c s : Nat) : Nat := c*2^s*k^D

def slopeOK (b D k c s j : Nat) : Prop := b * num D k c s j <= 3 * den D k c s

def atN (b D k c s j C n : Nat) : Prop :=
  b * ((c*D*D+C)*den D k c s + n*num D k c s j) <=
    3*(n-1)*den D k c s

instance (b D k c s j : Nat) : Decidable (slopeOK b D k c s j) := by unfold slopeOK; infer_instance
instance (b D k c s j C n : Nat) : Decidable (atN b D k c s j C n) := by unfold atN; infer_instance

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem noCore5 : slopeOK 5 234 43 88 1 2 ∧ atN 5 234 43 88 1 2 5 213000000 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem noCore6 : slopeOK 6 76 18 89 2 5 ∧ atN 6 76 18 89 2 5 8 213000000 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem noCore7 : slopeOK 7 113 24 51 2 2 ∧ atN 7 113 24 51 2 2 5 213000000 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem noCore8 : slopeOK 8 180 35 70 2 2 ∧ atN 8 180 35 70 2 2 5 213000000 := by decide

-- Core case at b=5: 1/2 + 1/k + (1/2)k^(-(D-1)) + ((k-1)/k)^D.
def core5Num (D k : Nat) : Nat := k^D + 2*k^(D-1) + k + 2*(k-1)^D
def core5Den (D k : Nat) : Nat := 2*k^D
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem core5 : 5 * core5Num 234 43 <= 3*core5Den 234 43 ∧
  5*(4*core5Den 234 43 + 213000000*core5Num 234 43) <= 3*(213000000-1)*core5Den 234 43 := by decide

-- Core case at b=6: 2/k + 2*((k-1)/k)^(D-2).
def core6Num (D k : Nat) : Nat := 2*k^(D-3)+2*(k-1)^(D-2)
def core6Den (D k : Nat) : Nat := k^(D-2)
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem core6 : 6 * core6Num 76 18 <= 3*core6Den 76 18 ∧
  6*(4*core6Den 76 18 + 213000000*core6Num 76 18) <= 3*(213000000-1)*core6Den 76 18 := by decide

-- Once a linear rational bound is below 3(n-1) at N>0 and its slope
-- is at most 3, it remains below for all larger orders.
theorem extendLinear (b C p q N n : Nat) (hN : 1 <= N) (hn : N <= n)
    (hs : b*p <= 3*q) (h : b*(C*q+N*p) <= 3*(N-1)*q) :
    b*(C*q+n*p) <= 3*(n-1)*q := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hn
  have he : N+d-1 = N-1+d := by omega
  rw [he]
  calc
    b*(C*q+(N+d)*p) = b*(C*q+N*p) + (b*p)*d := by
      rw [Nat.add_mul N d p, ← Nat.add_assoc, Nat.mul_add, Nat.mul_left_comm b d p, ← Nat.mul_assoc, Nat.mul_assoc d b p, Nat.mul_comm d (b*p)]
    _ <= 3*(N-1)*q + (3*q)*d := Nat.add_le_add h (Nat.mul_le_mul_right d hs)
    _ = 3*(N-1+d)*q := by
      rw [Nat.mul_add, Nat.add_mul, Nat.mul_right_comm 3 d q]

-- Small-side-four final scalar envelopes, in twice-scaled integer form.
theorem noLoopBound (s h m0 ell m : Nat) (hs : s <= 2)
    (hl : (m0=0 ∧ ell=0) ∨ (m0>=1 ∧ ell=1))
    (hm : m+5*h+19*m0 <= 13*s+24*ell) : m <= 31 := by omega

theorem loopFreeBound (m m0 : Nat) (hm0 : m0<=1) (hm : m <=17+5*m0) : m <=22 := by omega

theorem b4OrderBound (n m s : Nat) (hm : m<=31) (hs : s<=2) (hn : n<=4*m+3*s) : n<=130 := by omega

#print axioms noCore5
#print axioms noCore6
#print axioms noCore7
#print axioms noCore8
#print axioms core5
#print axioms core6
#print axioms extendLinear
#print axioms noLoopBound
#print axioms loopFreeBound
#print axioms b4OrderBound

end DualServerQuantitative2
