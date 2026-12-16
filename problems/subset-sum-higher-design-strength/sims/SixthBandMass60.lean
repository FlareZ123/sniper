import Std.Tactic

theorem squareLin (a b p : Nat) :
    (a*p+b)^2 = (a*a)*(p*p) + (2*(a*b))*p + b*b := by
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul, Nat.add_mul, Nat.mul_add, Nat.two_mul]
  ac_rfl

theorem massFiveSeven (p : Nat) (hp : 7 ≤ p) :
    (14*p+15)^2 < 280*p^2 := by
  have h := Nat.mul_le_mul_right p hp
  rw [squareLin]
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
  omega

theorem massThreeEleven (p : Nat) (hp : 7 ≤ p) :
    (14*p+15)^2 < 264*p^2 := by
  have h := Nat.mul_le_mul_right p hp
  rw [squareLin]
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
  omega

theorem supportSevenLower (p : Nat) (hp : 11 ≤ p) :
    (12*p+19)^2 + 360*p < 240*p^2 := by
  have h := Nat.mul_le_mul_right p hp
  rw [squareLin]
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
  omega

theorem supportSevenUpper (p : Nat) (hp : 11 ≤ p) :
    (14*p+17)^2 + 400*p < 280*p^2 := by
  have h := Nat.mul_le_mul_right p hp
  rw [squareLin]
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
  omega

def raw47 (T X : Nat) : Nat :=
  ((List.range 47).map fun i0 =>
    let i := i0+1
    if i%7=0 then 0 else
      ((List.range (48-i)).filter fun j =>
        (i*X+j)%7=T ∧ (2*i+j)%3=1).length).sum

theorem sevenExceptional :
    raw47 0 0 = 54 ∧ raw47 1 0 = 51 ∧ raw47 2 1 = 47 ∧
    raw47 3 0 = 47 ∧ raw47 4 0 = 44 ∧ raw47 5 1 = 54 ∧
    raw47 6 2 = 48 := by decide

def liftWeights (D l : Nat) : List Nat :=
  (List.range 7).flatMap fun a =>
    (List.range (7-a)).map fun b => (a*l+b)%D

theorem cyclicSlopes :
    (liftWeights 37 11).Nodup ∧ (liftWeights 39 17).Nodup ∧
    (liftWeights 41 12).Nodup := by decide

def multiplicity3 (v : Nat) : Nat :=
  ((liftWeights 3 2).filter fun x => x=v).length

theorem threeMultiplicity :
    multiplicity3 0 = 10 ∧ multiplicity3 1 = 9 ∧ multiplicity3 2 = 9 := by decide

#print axioms massFiveSeven
#print axioms massThreeEleven
#print axioms supportSevenLower
#print axioms supportSevenUpper
#print axioms sevenExceptional
#print axioms cyclicSlopes
#print axioms threeMultiplicity
