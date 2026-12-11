import Lean

/-
The Desai kernel proof uses the basis binom(-j-1,d), which is
(-1)^d / d! times the rising factorial below. This file checks the
diagonal action of T(Q)(j) = (j+1)Q(j+1) + (n-j)Q(j).
It does not formalize the full separation-probability formula.
-/

def rising : Nat -> Rat -> Rat
  | 0, _ => 1
  | d + 1, x => rising d x * (x + (d : Rat) + 1)

theorem rising_shift (d : Nat) (x : Rat) :
    (x + 1) * rising d (x + 1) = (x + (d : Rat) + 1) * rising d x := by
  induction d with
  | zero => simp [rising, Rat.add_zero]
  | succ d ih =>
      simp only [rising]
      have hb : (x + 1) + (d : Rat) + 1 = x + ((d : Rat) + 1) + 1 := by
        calc
          (x + 1) + (d : Rat) + 1 = (x + (1 + (d : Rat))) + 1 := by
            rw [Rat.add_assoc x 1 (d : Rat)]
          _ = (x + ((d : Rat) + 1)) + 1 := by
            rw [Rat.add_comm 1 (d : Rat)]
      have hc : ((d + 1 : Nat) : Rat) = (d : Rat) + 1 := by
        calc
          ((d + 1 : Nat) : Rat) = (d : Rat) + (1 : Rat) := by
            exact Rat.natCast_add d 1
          _ = (d : Rat) + 1 := rfl
      rw [hb]
      calc
        (x + 1) * (rising d (x + 1) * (x + ((d : Rat) + 1) + 1))
            = ((x + 1) * rising d (x + 1)) * (x + ((d : Rat) + 1) + 1) := by
                exact (Rat.mul_assoc (x + 1) (rising d (x + 1)) (x + ((d : Rat) + 1) + 1)).symm
        _ = ((x + (d : Rat) + 1) * rising d x) * (x + ((d : Rat) + 1) + 1) := by rw [ih]
        _ = (x + ((d : Rat) + 1) + 1) * (rising d x * (x + (d : Rat) + 1)) := by
          calc
            ((x + (d : Rat) + 1) * rising d x) * (x + ((d : Rat) + 1) + 1)
                = (x + (d : Rat) + 1) * (rising d x * (x + ((d : Rat) + 1) + 1)) := by
                    exact Rat.mul_assoc _ _ _
            _ = (x + (d : Rat) + 1) * ((x + ((d : Rat) + 1) + 1) * rising d x) := by
                    rw [Rat.mul_comm (rising d x) (x + ((d : Rat) + 1) + 1)]
            _ = ((x + (d : Rat) + 1) * (x + ((d : Rat) + 1) + 1)) * rising d x := by
                    exact (Rat.mul_assoc _ _ _).symm
            _ = ((x + ((d : Rat) + 1) + 1) * (x + (d : Rat) + 1)) * rising d x := by
                    rw [Rat.mul_comm (x + (d : Rat) + 1) (x + ((d : Rat) + 1) + 1)]
            _ = (x + ((d : Rat) + 1) + 1) * ((x + (d : Rat) + 1) * rising d x) := by
                    exact Rat.mul_assoc _ _ _
            _ = (x + ((d : Rat) + 1) + 1) * (rising d x * (x + (d : Rat) + 1)) := by
                    rw [Rat.mul_comm (x + (d : Rat) + 1) (rising d x)]
        _ = (x + ((d + 1 : Nat) : Rat) + 1) * (rising d x * (x + (d : Rat) + 1)) := by
                    rw [← hc]

theorem desai_operator_eigenfunction (d : Nat) (n j : Rat) :
    (j + 1) * rising d (j + 1) + (n - j) * rising d j =
      (n + (d : Rat) + 1) * rising d j := by
  rw [rising_shift]
  have hj : j + (n - j) = n := by
    rw [Rat.add_comm j (n - j), Rat.sub_add_cancel]
  have hsum : (j + (d : Rat) + 1) + (n - j) = n + (d : Rat) + 1 := by
    calc
      (j + (d : Rat) + 1) + (n - j)
          = (j + (d : Rat)) + (1 + (n - j)) := by
              exact Rat.add_assoc (j + (d : Rat)) 1 (n - j)
      _ = (j + (d : Rat)) + ((n - j) + 1) := by
              exact congrArg (fun z : Rat => (j + (d : Rat)) + z) (Rat.add_comm 1 (n - j))
      _ = ((j + (d : Rat)) + (n - j)) + 1 := by
              exact (Rat.add_assoc (j + (d : Rat)) (n - j) 1).symm
      _ = (j + ((d : Rat) + (n - j))) + 1 := by
              exact congrArg (fun z : Rat => z + 1) (Rat.add_assoc j (d : Rat) (n - j))
      _ = (j + ((n - j) + (d : Rat))) + 1 := by
              exact congrArg (fun z : Rat => j + z + 1) (Rat.add_comm (d : Rat) (n - j))
      _ = ((j + (n - j)) + (d : Rat)) + 1 := by
              exact congrArg (fun z : Rat => z + 1) ((Rat.add_assoc j (n - j) (d : Rat)).symm)
      _ = n + (d : Rat) + 1 := by rw [hj]
  calc
    (j + (d : Rat) + 1) * rising d j + (n - j) * rising d j
        = ((j + (d : Rat) + 1) + (n - j)) * rising d j := by
            exact (Rat.add_mul _ _ _).symm
    _ = (n + (d : Rat) + 1) * rising d j := by rw [hsum]

#print axioms rising_shift
#print axioms desai_operator_eigenfunction
