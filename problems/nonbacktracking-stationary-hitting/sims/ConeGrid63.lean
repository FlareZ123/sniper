import Lean

-- Denominator-cleared residue checks for the lifted prime-37 pole.
example : (12909 : Nat) % 37 = (25*16786)%37 := by decide
example : (6480 : Nat) % 37 = (16*4371881)%37 := by decide
example : (16786 : Nat) % 37 != 0 := by decide
example : (4371881 : Nat) % 37 != 0 := by decide
example : (List.range 45).filter (fun n => (16*n)%37 == (25*4)%37) = [34] := by decide

-- Grid balance implies a multiple of four.  The integer identity behind
-- this lemma is sum (row_i-col_j)^2 = 6*S - 2*k^2, S=sum row_i^2=sum col_j^2.
example (S k : Nat) (h : S % 2 = k % 2) : (6*S + 2*k*k) % 4 = 0 := by
  have hk : k*k % 2 = k % 2 := by
    rw [Nat.mul_mod]
    have hb : k % 2 < 2 := Nat.mod_lt _ (by decide)
    have h01 : k % 2 = 0 ∨ k % 2 = 1 := by omega
    rcases h01 with h0 | h1
    · simp [h0]
    · simp [h1]
  have he : 2*k*k = 2*(k*k) := Nat.mul_assoc 2 k k
  rw [he]
  omega
example : (9*34 : Nat) % 4 = 2 := by decide
