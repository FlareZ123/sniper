import Std

namespace DeficitThree103

-- The scaled future tail is bounded by u2 + 2*u1 + 4.
-- These integer consequences are exact; no sign assumption on u1,u2.
theorem lower_first_bad (hprev hcur v3 u1 u2 stock tail : Int)
    (bad : hcur - hprev + v3 ≤ -1)
    (rec : u2 = hcur - 3*hprev + v3)
    (future : tail ≤ u2 + 2*u1 + 4)
    (kraft : 0 ≤ hcur - hprev - stock + tail) :
    2*hprev + v3 + stock ≤ 2*u1 + 2 := by omega

theorem top_first_bad (hprev hcur v3 u1 u2 stock tail : Int)
    (bad : hcur ≤ -1)
    (rec : u2 = hcur - 3*hprev + v3)
    (future : tail ≤ u2 + 2*u1 + 4)
    (kraft : 0 ≤ hcur - hprev - stock + tail) :
    4*hprev + stock ≤ v3 + 2*u1 + 2 := by omega

-- First-deficit-three stock: h3≥h, h4≥2h, h5≥h.
theorem stock_three (h h3 h4 h5 w : Nat)
    (a : h ≤ h3) (b : 2*h ≤ h4) (c : h ≤ h5) :
    9*w*h ≤ 4*w*h3 + 2*w*h4 + w*h5 := by
  have h0 := Nat.mul_le_mul_left (4*w) a
  have h1 := Nat.mul_le_mul_left (2*w) b
  have h2 := Nat.mul_le_mul_left w c
  have h0' : 4*(w*h) ≤ 4*(w*h3) := by simpa [Nat.mul_assoc] using h0
  have h1' : 4*(w*h) ≤ 2*(w*h4) := by
    calc
      4*(w*h) = (2*w)*(2*h) := by simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      _ ≤ (2*w)*h4 := h1
      _ = 2*(w*h4) := by simp [Nat.mul_assoc]
  calc
    9*w*h = 9*(w*h) := by simp [Nat.mul_assoc]
    _ ≤ 4*(w*h3) + 2*(w*h4) + w*h5 := by omega
    _ = 4*w*h3 + 2*w*h4 + w*h5 := by simp [Nat.mul_assoc]

def poly (n : Nat) : Nat := n*n + 17*n + 74

theorem poly_doubling (n : Nat) : poly (n+1) ≤ 2*poly n := by
  simp [poly, Nat.add_mul, Nat.mul_add]
  omega

theorem top_cutoff (n : Nat) (hn : 3 ≤ n) : poly n < 18*2^n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : 3 ≤ n
    · have a := ih h
      have b := poly_doubling n
      rw [Nat.pow_succ]
      omega
    · have hn' : n=2 := by omega
      subst n
      decide

theorem lower_cutoff (n : Nat) (hn : 1 ≤ n) : 2*(n+6)+2 < 9*2^n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : 1 ≤ n
    · have a := ih h
      rw [Nat.pow_succ]
      omega
    · have hn' : n=0 := by omega
      subst n
      decide

-- Shift the objective by an integer multiple of the number of B=3 words.
theorem shifted_stock (base contrib k n h q : Int)
    (deficit : h = k-n)
    (cert : contrib - q*n ≤ base - q*k) :
    q*h ≤ base-contrib := by
  rw [deficit, Int.mul_sub]
  omega

#print axioms lower_first_bad
#print axioms top_first_bad
#print axioms stock_three
#print axioms poly_doubling
#print axioms top_cutoff
#print axioms lower_cutoff
#print axioms shifted_stock
end DeficitThree103
