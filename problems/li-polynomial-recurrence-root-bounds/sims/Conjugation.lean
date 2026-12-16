import Std

/-- The rescaled recurrence, indexing row n+1 and exponent j+1. -/
def C : Nat → Nat → Nat
  | 0, j => if j == 0 then 1 else 0
  | n+1, 0 => 6 * C n 0
  | n+1, j+1 => (j+3)*(j+4)*(C n (j+1) + C n j)

/-- Exactly 24 times the coefficients of the original recurrence. -/
def A24 (n j : Nat) : Nat := (j+2)*(j+3)*(j+4)*C n j

theorem base_first : A24 0 0 = 24 := by decide

theorem base_other (j : Nat) : A24 0 (j+1) = 0 := by simp [A24,C]

theorem first_step (n : Nat) : A24 (n+1) 0 = 6 * A24 n 0 := by
  simp only [A24,C]
  ac_rfl

theorem general_conjugation (k u v w a b : Nat) :
    k*(u*v*w)*(u*v)*(a+b) = k*(u*v)*(u*v*w)*a + (u*v*w)*(k*u*v)*b := by
  rw [Nat.mul_add]
  congr 1 <;> ac_rfl

theorem next_step (n j : Nat) :
    (j+2)*A24 (n+1) (j+1) =
      (j+2)*(j+3)*(j+4)*A24 n (j+1) +
      (j+3)*(j+4)*(j+5)*A24 n j := by
  simp only [A24,C,Nat.add_assoc,show 1+2=3 by decide,show 1+3=4 by decide,show 1+4=5 by decide]
  calc
    _ = (j+2)*((j+3)*(j+4)*(j+5))*((j+3)*(j+4))*(C n (j+1)+C n j) := by ac_rfl
    _ = (j+2)*((j+3)*(j+4))*((j+3)*(j+4)*(j+5))*C n (j+1) +
      ((j+3)*(j+4)*(j+5))*((j+2)*(j+3)*(j+4))*C n j :=
        general_conjugation (j+2) (j+3) (j+4) (j+5) (C n (j+1)) (C n j)
    _ = _ := by ac_rfl

def row (n : Nat) : List Nat := (List.range (n+1)).map (fun j => A24 n j / 24)

theorem source_rows : [row 0,row 1,row 2,row 3] =
  [[1],[6,30],[36,540,1200],[216,7560,45600,63000]] := by decide

#print axioms base_first
#print axioms base_other
#print axioms first_step
#print axioms general_conjugation
#print axioms next_step
#print axioms source_rows
