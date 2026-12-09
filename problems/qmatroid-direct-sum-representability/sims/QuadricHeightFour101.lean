import Std

namespace QuadricHeightFour101

-- Exact arithmetic support for the analytic elliptic-quadric theorem.
-- No claim of formalization of Riemann--Roch, Weil, or finite covers.

theorem semigroup (q d : Nat) (hq : 0 < q)
    (hd : q * (q - 1) <= d) :
    ∃ a b : Nat, d = a*q + b*(q+1) := by
  let k := d / q
  let b := d % q
  have hb : b < q := Nat.mod_lt d hq
  have hk : q - 1 <= k := by
    apply (Nat.le_div_iff_mul_le hq).2
    simpa [Nat.mul_comm] using hd
  have hbk : b <= k := by omega
  refine ⟨k-b, b, ?_⟩
  calc
    d = b + q*k := (Nat.mod_add_div d q).symm
    _ = b + (k-b+b)*q := by rw [Nat.sub_add_cancel hbk, Nat.mul_comm q k]
    _ = (k-b)*q + b*(q+1) := by
      rw [Nat.add_mul, Nat.mul_add, Nat.mul_one]
      omega

theorem ceiling_tail (q n : Nat) (_hq : 1 <= q)
    (hn : 2*q*(q-1)-1 <= n) : q*(q-1) <= (n+1)/2 := by
  have h : 2*q*(q-1) = 2*(q*(q-1)) := by rw [Nat.mul_assoc]
  rw [h] at hn
  omega

theorem place_growth (r : Nat) : 6*r*r+3 < 5^(2*r+1) := by
  induction r with
  | zero => decide
  | succ r ih =>
    have hr : r <= r*r := by
      by_cases h : r = 0
      · simp [h]
      · exact Nat.le_mul_of_pos_right r (by omega)
    have hr6 : 6*r <= 6*r*r := by
      rw [Nat.mul_assoc]
      exact Nat.mul_le_mul_left 6 hr
    have h : 6*(r+1)*(r+1)+3 <= 25*(6*r*r+3) := by
      simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one]
      omega
    calc
      6*(r+1)*(r+1)+3 <= 25*(6*r*r+3) := h
      _ < 25*5^(2*r+1) := Nat.mul_lt_mul_of_pos_left ih (by decide)
      _ = 5^(2*(r+1)+1) := by
        have he : 2*(r+1)+1 = (2*r+1)+2 := by omega
        rw [he, Nat.pow_add 5 (2*r+1) 2]
        exact Nat.mul_comm _ _

def tails : List Nat := [5,7,8,9,11,13].map (fun q => 2*q*(q-1)-1)

theorem tail_table : tails = [39,83,111,143,219,311] := by decide

-- The q=5 critical-value coset has two elements: c0 ≠ 0,1,-1,
-- c0^e = -1 forces e mod 4 = 2. Verify on all residue classes.
def quinaryPowers : Bool :=
  (List.range 5).all fun c => (List.range 4).all fun e =>
    if c != 0 && c != 4 && c^e % 5 == 4 then e == 2 else true

theorem quinary_coset : quinaryPowers = true := by decide

#print axioms semigroup
#print axioms ceiling_tail
#print axioms place_growth
#print axioms tail_table
#print axioms quinary_coset

end QuadricHeightFour101
